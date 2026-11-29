const $ = (id) => document.getElementById(id);
const state = {
  report: null,
  configuration: "tile8",
  case: 4,
  diagnostic: 0,
  request: 0,
};
const make = (tag, value, className) => {
  const node = document.createElement(tag);
  node.textContent = value;
  if (className) node.className = className;
  return node;
};
const format = (value) =>
  new Intl.NumberFormat("en-CA", { maximumFractionDigits: 2 }).format(value);
const escape = (value) =>
  value
    .replaceAll("&", "&amp;")
    .replaceAll("<", "&lt;")
    .replaceAll(">", "&gt;");
const get = async (path, json = false) => {
  const response = await fetch(path);
  if (!response.ok)
    throw new Error(`Evidence unavailable (${response.status})`);
  return json ? response.json() : response.text();
};
const fail = (error) => {
  $("error").hidden = false;
  $("error").textContent = error.message;
};

function view(name) {
  document
    .querySelectorAll(".view")
    .forEach((n) => n.classList.toggle("active", n.id === name));
  document
    .querySelectorAll("nav button")
    .forEach((n) => n.classList.toggle("active", n.dataset.view === name));
  if (name === "execution") renderTrials();
}
document
  .querySelectorAll("nav button")
  .forEach((n) => n.addEventListener("click", () => view(n.dataset.view)));
$("contract-open").addEventListener("click", () => {
  $("contract").open = !$("contract").open;
  if ($("contract").open) $("contract").scrollIntoView({ block: "nearest" });
});

function renderCode(target, value) {
  const fragment = document.createDocumentFragment();
  value
    .replace(/\n$/, "")
    .split("\n")
    .forEach((line) => {
      const node = make(
        "span",
        "",
        "code-line" +
          (line.trim().startsWith("//") || line.trim().startsWith(";")
            ? " comment"
            : ""),
      );
      if (node.classList.contains("comment")) node.textContent = line;
      else
        node.innerHTML = escape(line)
          .replace(
            /\b(?:linalg\.matmul|scf\.for|scf\.yield|vector\.[a-z_]+|arith\.[a-z_]+|memref\.[a-z_]+|func\.func|fadd|fmul|mulps|addps|movups|shufps)\b/g,
            '<span class="token-op">$&</span>',
          )
          .replace(
            /\b(?:f32|f64|index|float|i64|i32|i1)\b/g,
            '<span class="token-type">$&</span>',
          );
      fragment.append(node);
    });
  $(target).replaceChildren(fragment);
  $(target).scrollTop = 0;
  $(target).scrollLeft = 0;
}

async function renderArtifacts() {
  const token = ++state.request;
  const configuration = state.configuration,
    left = $("left-stage").value,
    right = $("right-stage").value;
  const [leftText, rightText] = await Promise.all([
    get(`/api/artifacts/${configuration}/${left}`),
    get(`/api/artifacts/${configuration}/${right}`),
  ]);
  if (token !== state.request) return;
  renderCode("left-code", leftText);
  renderCode("right-code", rightText);
  const record = state.report.compilations[configuration];
  $("left-meta").textContent =
    `${format(record.artifacts[left].bytes / 1024)} KiB`;
  $("right-meta").textContent =
    `${format(record.artifacts[right].bytes / 1024)} KiB`;
  $("artifact-hash").textContent =
    `${configuration} / ${right}\nSHA-256 ${record.artifacts[right].sha256}\n\nCompiler binary SHA-256\n${record.compiler_sha256}\n\nActual command\n${record.commands[right === "kernel.s" ? 3 : right === "kernel.ll" ? 2 : right === "tiled.mlir" ? 0 : 1].join(" ")}`;
  $("configuration-note").textContent =
    configuration === "scalar"
      ? "Untiled i / j / k loops"
      : "Precompiled variant · masked vector lanes";
}

function selectedCases() {
  return state.report.benchmark.cases.filter(
    (r) => r.configuration === state.configuration,
  );
}
function scalarCases() {
  return state.report.benchmark.cases.filter(
    (r) => r.configuration === "scalar",
  );
}
function renderBenchmarks() {
  const cases = selectedCases();
  const maximum = Math.max(1, ...cases.map((r) => r.scalar_over_variant_ratio));
  $("benchmark-cases").replaceChildren(
    ...cases.map((row, index) => {
      const button = make(
        "button",
        "",
        "benchmark-row" + (index === state.case ? " active" : ""),
      );
      button.setAttribute("aria-pressed", String(index === state.case));
      const bar = make("span", "", "ratio-bar"),
        fill = make(
          "i",
          "",
          row.descriptive_outcome === "slower" ? "slower" : "",
        );
      fill.style.width = `${(row.scalar_over_variant_ratio / maximum) * 65}%`;
      bar.append(
        make("strong", `${row.scalar_over_variant_ratio.toFixed(2)}×`),
        fill,
      );
      button.append(
        make("span", row.shape.join(" × ")),
        bar,
        make("span", format(row.warm_median_ns / 1000), "median"),
      );
      button.title = row.descriptive_outcome;
      button.addEventListener("click", () => {
        state.case = index;
        renderBenchmarks();
      });
      return button;
    }),
  );
  renderTrials();
}

function renderTrials() {
  if (!state.report) return;
  const row = selectedCases()[state.case],
    base = scalarCases()[state.case];
  $("trial-title").textContent = row.shape.join(" × ");
  $("ratio-value").textContent = row.descriptive_outcome;
  const host = $("trial-chart"),
    width = Math.max(300, host.clientWidth),
    height = host.clientHeight || 270;
  const left = 56,
    right = width - 14,
    top = 14,
    bottom = height - 34;
  const maximum =
    Math.max(...row.warm_samples_ns, ...base.warm_samples_ns) * 1.12;
  const ns = "http://www.w3.org/2000/svg";
  const element = (tag, attrs, value) => {
    const node = document.createElementNS(ns, tag);
    Object.entries(attrs).forEach(([key, v]) =>
      node.setAttribute(key, String(v)),
    );
    if (value !== undefined) node.textContent = value;
    return node;
  };
  const svg = element("svg", { viewBox: `0 0 ${width} ${height}` });
  const x = (index) => left + (index / 20) * (right - left),
    y = (value) => bottom - (value / maximum) * (bottom - top);
  for (let tick = 0; tick <= 4; tick++) {
    const value = (maximum * tick) / 4;
    svg.append(
      element("line", {
        x1: left,
        x2: right,
        y1: y(value),
        y2: y(value),
        stroke: "#33434d",
      }),
      element(
        "text",
        { x: left - 9, y: y(value) + 4, "text-anchor": "end" },
        format(value / 1000),
      ),
    );
  }
  [
    [base.warm_samples_ns, "#e7b97b"],
    [row.warm_samples_ns, "#87d6bc"],
  ].forEach(([samples, color]) =>
    samples.forEach((value, index) =>
      svg.append(
        element("circle", {
          cx: x(index),
          cy: y(value),
          r: 3.3,
          fill: color,
          opacity: 0.9,
        }),
      ),
    ),
  );
  [0, 4, 9, 14, 20].forEach((tick) =>
    svg.append(
      element(
        "text",
        { x: x(tick), y: height - 9, "text-anchor": "middle" },
        String(tick + 1),
      ),
    ),
  );
  svg.append(element("text", { x: left, y: 9 }, "µs"));
  host.replaceChildren(svg);
  const interval = row.paired_ratio_bootstrap_interval_95
    .map((v) => v.toFixed(2))
    .join(" – ");
  $("trial-stats").replaceChildren(
    ...[
      [format(row.warm_median_ns / 1000) + " µs", "Warm median"],
      [
        format(row.pressure_median_ns / 1000) + " µs",
        "64 MiB cache-pressure median",
      ],
      [interval + "×", "Paired ratio interval, descriptive"],
      [
        format(row.first_invocation_ns / 1000) + " µs",
        "First invocation for this allocation",
      ],
    ].map(([value, label]) => {
      const node = make("div", "");
      node.append(make("span", label), make("strong", value));
      return node;
    }),
  );
}

function renderDiagnostic(index) {
  state.diagnostic = index;
  const row = state.report.diagnostics[index];
  $("diagnostic-title").textContent = row.name;
  $("diagnostic-status").textContent =
    `Exit ${row.return_code} · no output artifact`;
  $("diagnostic-output").textContent = row.stderr;
  $("diagnostic-source").textContent =
    row.source || "Invalid command-line tile option: " + row.name;
  document
    .querySelectorAll(".diagnostic-button")
    .forEach((node, i) => node.classList.toggle("active", i === index));
}

function renderReport() {
  const report = state.report;
  $("configuration").replaceChildren(
    ...report.configurations.map((c) => {
      const option = make("option", c.label);
      option.value = c.id;
      return option;
    }),
  );
  $("configuration").value = state.configuration;
  $("verified").textContent =
    `${report.differential.length} differential checks passed`;
  $("run-date").textContent =
    `Retained run ${report.completed_at_utc.slice(0, 10)}`;
  $("execution-checks").replaceChildren(
    ...[
      [report.differential.length, "differential cases"],
      [report.guard_pages.length, "protected-page checks"],
      [report.abi_checks.length, "ABI rejection checks"],
      [report.filecheck_passes, "FileCheck configurations"],
    ].map(([value, label]) => {
      const node = make("div", "");
      node.append(make("strong", String(value)), make("span", label));
      return node;
    }),
  );
  $("timing-scope").replaceChildren(
    ...["timing_scope", "cache_scope", "first_scope", "interval_scope"].map(
      (key) => make("p", report.benchmark[key]),
    ),
  );
  $("diagnostic-list").replaceChildren(
    ...report.diagnostics.map((row, index) => {
      const button = make("button", row.name, "diagnostic-button");
      button.addEventListener("click", () => renderDiagnostic(index));
      return button;
    }),
  );
  renderDiagnostic(0);
  $("fault-witness").textContent = report.fault_reduction.witness;
  $("reduction-trace").replaceChildren(
    ...report.fault_reduction.reduction_trace.map((step) => {
      const node = make(
        "div",
        "",
        "reduction-step" + (step.segmentation_fault ? "" : " pass"),
      );
      node.append(
        make("span", step.shape.join(" × ")),
        make("b", step.segmentation_fault ? "SIGSEGV retained" : "No crash"),
      );
      return node;
    }),
  );
  renderBenchmarks();
  renderArtifacts().catch(fail);
}

$("configuration").addEventListener("change", () => {
  state.configuration = $("configuration").value;
  renderArtifacts().catch(fail);
  renderBenchmarks();
});
["left-stage", "right-stage"].forEach((id) =>
  $(id).addEventListener("change", () => renderArtifacts().catch(fail)),
);
let resize;
window.addEventListener("resize", () => {
  clearTimeout(resize);
  resize = setTimeout(renderTrials, 120);
});
get("/api/results.json", true)
  .then((report) => {
    state.report = report;
    renderReport();
  })
  .catch(fail);
