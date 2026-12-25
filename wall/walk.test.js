import assert from "node:assert/strict";
import test from "node:test";
import { Bench, SIZE, boxes, steps, trips } from "./walk.js";

const ways = [["finish"], ["swap"], ["tiles", 2], ["tiles", 4], ["tiles", 8], ["tiles", 16]];

test("every order does every sum exactly once", () => {
  for (const [way, tile] of ways) assert.equal(new Set([...steps(way, tile)].map(String)).size, SIZE ** 3, `${way} ${tile}`);
});

test("every order gives the same answer", () => {
  const left = Array.from({ length: SIZE ** 2 }, (_, i) => (i * 7) % 11),
    right = Array.from({ length: SIZE ** 2 }, (_, i) => (i * 5) % 13);
  const answers = ways.map(([way, tile]) => {
    const out = Array(SIZE ** 2).fill(0);
    for (const [r, c, m] of steps(way, tile)) out[r * SIZE + c] += left[r * SIZE + m] * right[m * SIZE + c];
    return out;
  });
  for (const other of answers) assert.deepEqual(other, answers[0]);
});

test("with room for everything, each box is fetched once", () => {
  for (const [way, tile] of ways) assert.equal(trips(way, 192, tile), 192);
});

test("the workbench forgets the box used longest ago", () => {
  const bench = new Bench(2);
  assert.deepEqual([1, 2, 1, 3, 1, 2].map((box) => bench.use(box)), [true, true, false, true, false, true]);
  assert.equal(bench.trips, 4);
});

test("boxes hold four numbers in a row, and the walls don't share", () => {
  assert.deepEqual(boxes([0, 0, 0]), [0, 64, 128]);
  assert.deepEqual(boxes([0, 3, 3]), [0, 76, 128]);
  assert.deepEqual(boxes([15, 15, 15]), [63, 127, 191]);
});

test("the numbers people see first", () => {
  assert.deepEqual([trips("finish", 16), trips("swap", 16), trips("tiles", 16, 2), trips("tiles", 16, 4), trips("tiles", 16, 8)], [5184, 1152, 1088, 576, 1280]);
  assert.ok(trips("tiles", 32, 8) < trips("tiles", 32, 4), "a bigger bench wants a bigger tile");
});
