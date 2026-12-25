// The same sums in three different orders, and how often each one has to go back to the storeroom.
//
// Two walls of 16 by 16 numbers get multiplied. Numbers come from the storeroom in boxes of four, side by side.
// The workbench only holds so many boxes. When it's full, the box nobody has touched for longest goes back.

export const SIZE = 16;
export const BOX = 4;
export const WAYS = [
  ["finish", "Finish one square at a time", "Add up a whole row times a whole column, then move on. It’s how you’d do it on paper."],
  ["swap", "Go along the rows", "Use one number from the left wall on a whole row of the right wall, then the next."],
  ["tiles", "Work in tiles", "Cut everything into small squares, and finish one square’s work before touching the next."],
];

/** Every step in order: [row, column, middle]. Each one does answer[row][column] += left[row][middle] * right[middle][column]. */
export function* steps(way, tile = 4, size = SIZE) {
  if (way === "finish") for (let r = 0; r < size; r++) for (let c = 0; c < size; c++) for (let m = 0; m < size; m++) yield [r, c, m];
  if (way === "swap") for (let r = 0; r < size; r++) for (let m = 0; m < size; m++) for (let c = 0; c < size; c++) yield [r, c, m];
  if (way === "tiles")
    for (let R = 0; R < size; R += tile)
      for (let M = 0; M < size; M += tile)
        for (let C = 0; C < size; C += tile)
          for (let r = R; r < Math.min(size, R + tile); r++) for (let m = M; m < Math.min(size, M + tile); m++) for (let c = C; c < Math.min(size, C + tile); c++) yield [r, c, m];
}

/** The three boxes a step needs, as numbers: left wall first, then right, then the answer. */
export function boxes([r, c, m], size = SIZE) {
  const wide = Math.ceil(size / BOX),
    each = size * wide;
  return [r * wide + Math.floor(m / BOX), each + m * wide + Math.floor(c / BOX), 2 * each + r * wide + Math.floor(c / BOX)];
}

/** A workbench that holds so many boxes and forgets the one used longest ago. */
export class Bench {
  constructor(room) {
    this.room = room;
    this.held = new Map();
    this.trips = 0;
  }
  /** True if it had to go to the storeroom. */
  use(box) {
    const have = this.held.delete(box);
    if (!have) {
      this.trips++;
      if (this.held.size >= this.room) this.held.delete(this.held.keys().next().value);
    }
    this.held.set(box, true);
    return !have;
  }
}
export function trips(way, room, tile, size = SIZE) {
  const bench = new Bench(room);
  for (const step of steps(way, tile, size)) for (const box of boxes(step, size)) bench.use(box);
  return bench.trips;
}
