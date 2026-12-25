"""The tile wall: trips counted by different code, and the real program run again."""

import itertools
import json
import shutil
import subprocess
import unittest

from wall.build import HERE, page
from wall.record import run


def trips(order, room, tile, size=16, box=4):
    """Look back through everything touched: a box is still there if fewer than `room` others came after it."""
    middle = {"finish": lambda s: (s[0], s[1], s[2]), "swap": lambda s: (s[0], s[2], s[1])}
    blocks = tile if order == "tiles" else size
    walk = []
    for corner in itertools.product(range(0, size, blocks), repeat=3):
        for inside in itertools.product(range(blocks), repeat=3):
            spot = [a + b for a, b in zip(corner, inside)]
            r, c, m = middle["finish" if order == "finish" else "swap"](spot)
            walk += [("left", r, m // box), ("right", m, c // box), ("answer", r, c // box)]
    seen, count = {}, 0
    for now, name in enumerate(walk):
        if name not in seen or len(set(walk[seen[name] + 1 : now])) >= room:
            count += 1
        seen[name] = now
    return count


class Wall(unittest.TestCase):
    def test_trips_match_the_page(self):
        cases = [("finish", 16, 0), ("swap", 16, 0), ("tiles", 16, 4), ("tiles", 8, 2)]
        cases += [("tiles", 32, 8), ("finish", 32, 0), ("tiles", 64, 8)]
        ask = "import {trips} from './walk.js'; console.log(JSON.stringify(%s.map(([w,r,t]) => trips(w,r,t))))"
        got = subprocess.run(
            ["node", "--input-type=module", "-e", ask % json.dumps(cases)],
            cwd=HERE,
            capture_output=True,
            text=True,
            check=True,
        )
        self.assertEqual(json.loads(got.stdout), [trips(*case) for case in cases])

    @unittest.skipUnless(shutil.which("gcc"), "needs gcc")
    def test_the_real_program_gets_one_answer_three_ways(self):
        # It refuses to time anything if the three answers differ by a single bit.
        rows = run([1, 63, 65, 200])
        self.assertEqual([row["size"] for row in rows], [1, 63, 65, 200])

    def test_the_story_is_in_the_recording(self):
        rows = json.loads((HERE / "recorded.json").read_text())["rows"]
        by = {row["size"]: row for row in rows}
        self.assertGreater(by[1024]["finish"] / by[1000]["finish"], 5)
        self.assertLess(by[1024]["swap"] / by[1000]["swap"], 2)
        self.assertLess(by[1024]["tiles"] / by[1000]["tiles"], 2)
        self.assertEqual(round((1024 / 1000) ** 3 * 100 - 100), 7)

    def test_the_committed_page_is_current(self):
        self.assertEqual((HERE / "index.html").read_text(encoding="utf-8"), page())


if __name__ == "__main__":
    unittest.main()
