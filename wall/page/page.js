const $ = (id) => document.getElementById(id),
  still = matchMedia("(prefers-reduced-motion:reduce)").matches,
  say = (n) => n.toLocaleString("en-US"),
  TILES = [2, 4, 8],
  ROOMS = [8, 16, 32, 64],
  INK = { finish: "#e85c1a", swap: "#1746b0", tiles: "#ffc929" };
let way = "finish",
  tile = 4,
  room = 16,
  bench,
  walk,
  done,
  last,
  playing = false,
  count,
  fresh = [];

function reset() {
  bench = new Bench(room);
  walk = steps(way, tile);
  done = new Uint8Array(SIZE * SIZE);
  last = null;
  count = 0;
  fresh = [];
}
function advance(many) {
  for (let i = 0; i < many; i++) {
    const next = walk.next();
    if (next.done) return false;
    last = next.value;
    count++;
    for (const box of boxes(last)) if (bench.use(box)) fresh.push(box);
    done[last[0] * SIZE + last[1]]++;
  }
  if (fresh.length > 14) fresh = fresh.slice(-14);
  return count < SIZE ** 3;
}

/* Left wall bottom left, right wall top right, answer bottom right: rows and columns line up. */
function draw() {
  const canvas = $("wall"),
    dpr = Math.min(2, devicePixelRatio || 1),
    w = canvas.clientWidth;
  if (canvas.width !== Math.round(w * dpr)) canvas.width = canvas.height = Math.round(w * dpr);
  const pen = canvas.getContext("2d"),
    gap = w * 0.035,
    side = (w - gap) / 2,
    cell = side / SIZE,
    wide = SIZE / BOX,
    each = SIZE * wide,
    using = last ? boxes(last) : [];
  pen.setTransform(dpr, 0, 0, dpr, 0, 0);
  pen.clearRect(0, 0, w, w);
  const wallAt = [[0, side + gap], [side + gap, 0], [side + gap, side + gap]];
  for (let which = 0; which < 3; which++) {
    const [ox, oy] = wallAt[which];
    for (let box = 0; box < each; box++) {
      const id = which * each + box,
        r = Math.floor(box / wide),
        b = box % wide,
        held = bench.held.has(id);
      for (let k = 0; k < BOX; k++) {
        const c = b * BOX + k,
          x = ox + c * cell,
          y = oy + r * cell;
        if (which === 2) answer(pen, x, y, cell, r, c, done[r * SIZE + c] / SIZE);
        else {
          pen.fillStyle = "#dbe7ff";
          pen.fillRect(x + 0.8, y + 0.8, cell - 1.6, cell - 1.6);
          pen.fillStyle = "#9db8ee";
          pen.beginPath();
          pen.moveTo(x + cell / 2, y + cell * 0.24);
          pen.lineTo(x + cell * 0.76, y + cell / 2);
          pen.lineTo(x + cell / 2, y + cell * 0.76);
          pen.lineTo(x + cell * 0.24, y + cell / 2);
          pen.fill();
        }
      }
      const x = ox + b * BOX * cell,
        y = oy + r * cell;
      if (held) {
        pen.fillStyle = which === 2 ? "#ffc92966" : "#ffc929cc";
        pen.fillRect(x + 0.8, y + 0.8, cell * BOX - 1.6, cell - 1.6);
      }
      if (using.includes(id)) {
        pen.strokeStyle = "#e85c1a";
        pen.lineWidth = Math.max(2.5, cell * 0.14);
        pen.strokeRect(x + 1, y + 1, cell * BOX - 2, cell - 2);
      }
    }
  }
  if (last) {
    const [r, c, m] = last;
    pen.fillStyle = "#e85c1a";
    for (const [x, y] of [[m * cell, side + gap + r * cell], [side + gap + c * cell, m * cell], [side + gap + c * cell, side + gap + r * cell]]) pen.beginPath(), pen.arc(x + cell / 2, y + cell / 2, cell * 0.3, 0, 7), pen.fill();
  }
  shelf(pen, side, w);
}
/* A finished answer is a painted tile. Four of them make a flower. */
function answer(pen, x, y, s, r, c, part) {
  pen.fillStyle = "#f2f6ff";
  pen.fillRect(x + 0.8, y + 0.8, s - 1.6, s - 1.6);
  if (!part) return;
  pen.save();
  pen.beginPath();
  pen.rect(x + 0.8, y + 0.8 + (s - 1.6) * (1 - part), s - 1.6, (s - 1.6) * part);
  pen.clip();
  pen.fillStyle = "#1746b0";
  pen.fillRect(x, y, s, s);
  const cx = c % 2 ? x : x + s,
    cy = r % 2 ? y : y + s;
  pen.fillStyle = "#fff";
  pen.beginPath();
  pen.arc(cx, cy, s * 0.84, 0, 7);
  pen.fill();
  pen.fillStyle = "#1746b0";
  pen.beginPath();
  pen.arc(cx, cy, s * 0.58, 0, 7);
  pen.fill();
  pen.fillStyle = (r >> 1) % 2 === (c >> 1) % 2 ? "#ffc929" : "#fff";
  pen.beginPath();
  pen.arc(cx, cy, s * 0.32, 0, 7);
  pen.fill();
  pen.restore();
}
function shelf(pen, side, w) {
  const pad = side * 0.02,
    small = w < 520;
  pen.fillStyle = "#0c2461";
  pen.fillRect(0, 0, side, side);
  pen.fillStyle = "#fff";
  pen.font = `400 ${small ? 17 : 25}px Show`;
  pen.textBaseline = "top";
  pen.fillText("The workbench", side * 0.06, side * 0.055);
  const cols = room <= 16 ? 2 : 4,
    rows = Math.ceil(room / cols),
    top = side * 0.2,
    boxWide = (side * 0.88) / cols,
    boxHigh = Math.min((side * 0.75) / rows, side * 0.11),
    held = [...bench.held.keys()].reverse(),
    each = (SIZE * SIZE) / BOX;
  for (let i = 0; i < room; i++) {
    const x = side * 0.06 + (i % cols) * boxWide,
      y = top + Math.floor(i / cols) * boxHigh,
      id = held[i];
    pen.fillStyle = id === undefined ? "#24407f" : i < 3 ? "#e85c1a" : "#ffc929";
    pen.fillRect(x + pad / 2, y + pad / 2, boxWide - pad, boxHigh - pad);
    if (id === undefined) continue;
    pen.fillStyle = i < 3 ? "#fff" : "#0c2461";
    if (cols === 2 || !small) {
      pen.font = `700 ${Math.min(small ? 12 : 16, boxHigh * 0.55)}px Text`;
      pen.textBaseline = "middle";
      pen.fillText(cols === 2 ? ["Left wall", "Top wall", "Answer"][Math.floor(id / each)] : ["Left", "Top", "Answer"][Math.floor(id / each)], x + pad + boxWide * 0.05, y + boxHigh / 2 + 1);
    }
  }
}

function panel() {
  $("ways").innerHTML = WAYS.map(([id, name, does]) => `<button data-w="${id}" aria-pressed="${id === way}"><b>${name}</b>${does}</button>`).join("");
  $("tile").innerHTML = TILES.map((n) => `<button data-t="${n}" aria-pressed="${n === tile}">${n} by ${n}</button>`).join("");
  $("room").innerHTML = ROOMS.map((n) => `<button data-m="${n}" aria-pressed="${n === room}">${n}</button>`).join("");
  $("tileset").hidden = way !== "tiles";
  const change = (box, set) => {
    for (const b of $(box).querySelectorAll("button"))
      b.onclick = () => {
        const mark = [...$(box).children].indexOf(b);
        set(b.dataset);
        panel();
        $(box).children[mark].focus({ preventScroll: true });
        start(true);
      };
  };
  change("ways", (d) => (way = d.w));
  change("tile", (d) => (tile = +d.t));
  change("room", (d) => (room = +d.m));
  const rows = [["finish", WAYS[0][1]], ["swap", WAYS[1][1]], ...TILES.map((n) => ["tiles", `Tiles, ${n} by ${n}`, n])].map(([w, name, n]) => [w, name, n, trips(w, room, n)]),
    most = Math.max(...rows.map((r) => r[3]));
  $("race").innerHTML = rows.map(([w, name, n, v]) => `<div class="${w === way && (!n || n === tile) ? "on" : ""}">${name}<span><i style="width:${(v / most) * 78}%"></i>${say(v)}</span></div>`).join("");
}
function tell() {
  $("trips").textContent = say(bench.trips);
  $("tell").textContent = count >= SIZE ** 3 ? "trips to the storeroom, and the wall is finished." : count ? `trips to the storeroom, after ${say(count)} of 4,096 sums` : "trips to the storeroom so far";
  $("go").textContent = playing ? "Pause" : count >= SIZE ** 3 ? "Do it again" : count ? "Carry on" : "Start";
  $("wall").setAttribute("aria-label", `Three walls. ${say(count)} of 4,096 sums done with ${say(bench.trips)} trips.`);
}
function start(play) {
  reset();
  playing = play && !still;
  if (play && still) advance(SIZE ** 3);
  draw();
  tell();
  if (playing) requestAnimationFrame(tick);
}
let ticket = 0;
function tick() {
  const mine = ++ticket;
  let pace = 0;
  (function frame() {
    if (!playing || mine !== ticket) return;
    // Slow enough to follow at first, then faster.
    pace += count < 40 ? 0.25 : count < 256 ? 1.5 : 7;
    const many = Math.floor(pace);
    pace -= many;
    if (many && !advance(many)) playing = false;
    draw();
    tell();
    if (playing) requestAnimationFrame(frame);
  })();
}
$("go").onclick = () => {
  if (count >= SIZE ** 3) return start(true);
  playing = !playing;
  tell();
  if (playing) tick();
};
$("end").onclick = () => {
  playing = false;
  advance(SIZE ** 3);
  draw();
  tell();
};

function times() {
  const canvas = $("times"),
    dpr = Math.min(2, devicePixelRatio || 1),
    w = canvas.clientWidth,
    h = canvas.clientHeight,
    rows = REAL.rows.filter((r) => r.size >= 256),
    most = Math.max(...rows.map((r) => r.finish)),
    group = (w - 56) / rows.length,
    bar = Math.min(34, group * 0.25),
    y = (v) => h - 42 - (v / most) * (h - 84);
  if (canvas.width !== Math.round(w * dpr)) (canvas.width = Math.round(w * dpr)), (canvas.height = Math.round(h * dpr));
  const pen = canvas.getContext("2d");
  pen.setTransform(dpr, 0, 0, dpr, 0, 0);
  pen.clearRect(0, 0, w, h);
  pen.font = "650 15px Text";
  for (let s = 0; s * 1000 <= most; s += 2) {
    pen.fillStyle = "#a9c0f0";
    pen.fillRect(48, y(s * 1000), w - 48, 1.5);
    pen.fillStyle = "#0c2461";
    pen.fillText(`${s} s`, 4, y(s * 1000) + 5);
  }
  rows.forEach((r, i) => {
    const x = 56 + i * group + (group - bar * 3) / 2;
    ["finish", "swap", "tiles"].forEach((name, k) => {
      pen.fillStyle = INK[name];
      pen.fillRect(x + k * bar, y(r[name]), bar - 3, Math.max(2, h - 42 - y(r[name])));
    });
    pen.fillStyle = "#0c2461";
    pen.textAlign = "center";
    pen.fillText(w < 560 && i % 2 && r.size < 1000 ? "" : r.size, x + bar * 1.5 - 1, h - 20);
    if (r.finish > most * 0.5) pen.fillText(`${(r.finish / 1000).toFixed(1)} s`, x + bar * 0.5 - 1, y(r.finish) - 9);
    pen.textAlign = "left";
  });
  canvas.setAttribute("aria-label", REAL.rows.map((r) => `${r.size}: ${Math.round(r.finish)}, ${Math.round(r.swap)} and ${Math.round(r.tiles)} milliseconds`).join("; "));
}
{
  const by = Object.fromEntries(REAL.rows.map((r) => [r.size, r])),
    jump = by[1024].finish / by[1000].finish;
  $("key").innerHTML = WAYS.map(([id, name]) => `<span><i style="background:${INK[id]}"></i>${name}</span>`).join("");
  $("shock").textContent = `Going from 1,000 to 1,024 is only 7% more work. One square at a time, it took ${Math.round(jump)} times as long.`;
  $("why").textContent = "On this chip, each number has only a few spots on the workbench where it’s allowed to go. When the wall is exactly 1,024 wide, every number in a column wants the same few spots, so they keep knocking each other off. The other two orders hardly notice.";
  $("who").textContent = `The real times are from one computer (${REAL.machine.trim()}), using ${REAL.compiler.replace(/ \(.*\)/, " ")}. Yours will be different, but the shape should look familiar.`;
}
addEventListener("resize", () => (draw(), times()));
document.fonts.ready.then(() => {
  panel();
  reset();
  if (still) advance(700);
  draw();
  tell();
  times();
  document.body.dataset.ready = "yes";
});
