# ActiveDx

**Active self-diagnosis for general-purpose robot agents.** A grasp fails. Did the robot see wrong, grip wrong, or was it just unlucky? ActiveDx lets a robot run small tests on its own body, chosen by a large language model, to find out.

[Project page](https://kavehkamali.github.io/ActiveDx/) · [Try the tests in your browser](https://kavehkamali.github.io/PlayAnyWorld/play/?world=2) (Playground, then Break) · Built on [PlayAnyWorld](https://github.com/kavehkamali/PlayAnyWorld)

## Result so far

Four possible causes, 20 hidden cases in each set, every way judges the same failures. Guessing would be right in 25%.

| How the cause was found | Set 1, strong faults | Set 2, small faults |
|---|---|---|
| Own tests, chosen by Astra | 19 of 20 | 13 of 20 |
| Own tests, drawn by lot | 17 of 20 | 12 of 20 |
| Only trying the grasp again | 11 of 20 | 7 of 20 |
| Only the recording of the failure | 17 of 20 | 4 of 20 |

When faults are small, testing its own body helps the robot; when they are strong, the recording is nearly as good. That Astra chooses the tests better than a draw by lot is **not** shown: by the rule we wrote down while the first cases were running (70% right and 20 points ahead of the next way) the idea does not hold in either set. A third set with only two tests allowed is running.

## What is here

- `results/*.jsonl`: every verdict, also the wrong ones, with the hidden cause, the tests that were done, the robot time and Astra's reasons.
- `analyse.js`: counts them (`node analyse.js`) and fills the project page (`node analyse.js page`). No packages needed.
- `page/`: the project page.

The code runs inside the simulator of PlayAnyWorld:

| Part | File there |
|---|---|
| Hidden faults | `src/world/faults.js` |
| What Astra is told, and the list of tests | `src/agent/dx_tools.js` |
| The tests on the robot | `src/agent/dx.js` |
| One case: cause a failure, examine it | `bench/episode.js` |
| A whole set | `bench/dx.js` |
| The plan and the rule for success | `bench/PLAN.md` |

To run set 1 again (in PlayAnyWorld, with its server on port 5251 and signed in): `node bench/dx.js myset 101 5 judge,active,random,retry 1`. Put `SMALL=1` in front and use first seed 301 for set 2.

## Limits

A small pilot in simulation, one robot, four possible causes, faults put in by us. No real robot was used.

## Credits

Robot model: Unitree G1-D and Dex3-1, Unitree Robotics, BSD-3-Clause; not affiliated. Kitchen in the pictures: NVIDIA PhysicalAI Kitchen assets, CC BY 4.0, modified; textures by Poly Haven, CC0. No licence has been chosen for this project's own files yet.
