# Hand a question from one AI to another

Include the human's goal, one question, the exact source or revision, and the form of the answer. For a second opinion, withhold earlier verdicts. For a replay, include the expected result so the next AI can spot a discrepancy.

In separate chats, the coordinator copies the source excerpt into each chat and brings the answers back with their revisions.

## A worked example from the tree project

The team submitted a mathematical classification in PR #769. They wanted the lowest possible value of a graph measure **and every tree shape that attained it**. An answer can give the right value and omit a tied shape. That distinction gives two AIs different jobs. [Public submission](https://github.com/Okidoki9903/unsolved-science/pull/769)

The following assignment is a **template**. The project files and the numerical example are real.

1. **Builder.** Derive which shapes attain the minimum. Pick a small case where two different shapes can tie.
2. **Independent reviewer.** Get the problem, the definition of the measure, and the case. Work out which shapes tie before opening the builder's list or checker.
3. **Coordinator.** Compare the lists. If they differ, give the builder the missing shape and the input that produced it. After a revision, ask the reviewer to check the entire list again.
4. **Replay reviewer.** Open the linked checker at commit `24af55e`. From its directory, run the command below with Python 3.12 and NetworkX 3.6.1. [Pinned checker](https://github.com/davegoldblatt/unsolved-science/blob/24af55e892acd4e5135185c1e964999b9b52d2f9/submissions/solutions/FORM-20959/artifacts/davegoldblatt-balanced-cover/verify.py)

```sh
python verify.py 11 --details
```

At 11 vertices the checker visits 235 distinct tree shapes. For `k=4`, equivalent to an independence number of seven, it finds two minimizers. A reviewer who returns only the minimum value has left the tie question open.

The PR reports a larger check through 19 vertices. The written proof handles arbitrary tree sizes. The Lean file checks three local inequalities. An AI summarizing the work needs to preserve each of those limits. The human decides whether that evidence supports the public claim. [Written proof and reproduction instructions](https://github.com/davegoldblatt/unsolved-science/blob/24af55e892acd4e5135185c1e964999b9b52d2f9/submissions/solutions/FORM-20959/artifacts/davegoldblatt-balanced-cover/proof.md)

[How the team handled the tree project](../examples/tree-project.md) · [Example handoff with evidence and next action](handoff.example.json) · [Handoff schema](handoff.schema.json) · [Prompts for each role](prompts.md)
