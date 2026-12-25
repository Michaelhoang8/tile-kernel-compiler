# Same sums, different order

Three tiled walls, 4,096 sums, one answer. Do them in the order you’d use on paper and you make 5,184 trips to the storeroom. Work in tiles and it’s 576.

![The same wall being filled in two ways, with a counter of trips to the storeroom, then a chart of real times](docs/images/wall.webp)

**Try it:** download [`wall/index.html`](wall/index.html) and open it. It’s one file and works offline.

Pick an order, a tile size and how much fits on the workbench, and watch it go. Below that are real times from a real computer, with a surprise in them: making the wall 1,024 wide instead of 1,000 is only 7% more work, but the paper order took 13 times as long.

## The compiler

The other half is a compiler that does this for you. You write the sums the simple way, and it cuts them into tiles and turns them into machine code that adds up to 16 numbers at once.

![The code you write on the left, and the tiled code the compiler wrote on the right](docs/images/compiler.webp)

It’s a C++ pass for MLIR, the toolkit under a lot of modern compilers.

- **It never changes the answer.** Speeding up sums usually changes the last digit. Here, 416 answers match the simple version bit for bit, including minus zero and infinity.
- **It never reads past the edge.** Some runs sit right beside memory that crashes the program if touched.
- **It says no when it should.** 14 kinds of code it can’t safely speed up are refused, with a reason.
- **It shows where it loses.** Tiles are up to 2.79 times as fast on big walls, and slower on tiny ones. Both are on the page.

You only need Python 3.12 to look at the results:

```sh
python -m tilelab.serve --port 8871
```

Open http://127.0.0.1:8871. To build the compiler and run everything yourself, you need Docker on a 64-bit Intel or AMD machine:

```sh
python run.py dependencies
python run.py verify
python run.py report
```

The first step downloads LLVM 19.1.1. Everything after that runs with no network. The [runbook](docs/RUNBOOK.md) has the details.

<details>
<summary><b>Good to know</b></summary>

- This is matrix multiplication, a lot of the work in 3D games, weather forecasts and AI.
- The trip counter is a simple model: boxes of four numbers, and the one used longest ago goes back. Real chips also guess what you’ll need next, which is why plain rows do so well in the real times.
- Times come from one computer each. Yours will be different. `python -m wall.record` times it again.
- The compiler only does this one job, on ordinary processors. It isn’t a new language and it doesn’t use a graphics card.
- More: [how it’s built](docs/ARCHITECTURE.md), [the rules it keeps](docs/NUMERICAL_CONTRACT.md), [how it was tested](docs/VALIDATION.md), [where the example code comes from](docs/PROVENANCE.md).

</details>

## Checking it

```sh
python -m unittest discover -s tests
node --test wall/walk.test.js
python scripts/audit_report.py
```

The trips are counted twice, by the page and by a Python program that works a different way. The C program that does the timing refuses to start its clock if the three orders disagree by a single bit.

Code: [MIT](LICENSE). Parts that come from LLVM keep [their own licence](THIRD_PARTY_NOTICES.md). Fonts: Rozha One and Albert Sans, under the SIL Open Font License.
