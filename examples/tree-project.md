# How three AI assignments changed one research result

Dave asked the team to choose a problem from Unsolved Science and work on it. They chose a question about trees. Picture a network of branches with no loops. Each connection has a cost determined by the numbers of branches at its two ends. Among trees with the same size and independence number, which cost the least? The independence number is the largest group of vertices you can select without taking both ends of a connection. [Original question, Problem 5.2](https://doi.org/10.61091/ars167-04)

Dave set the direction and authorized submission. Codex delegated the proof and test program to separate AI sessions, kept their files in one repository, and brought in Claude Fable for a review. The tester knew the prediction and computed the scores separately from it. The descriptions below summarize the work. The prompts at the end are templates.

| Who | What they received | What came back | What changed |
| --- | --- | --- | --- |
| Proof writer | The original question and a proposed family of trees | An argument that balanced degrees minimize cost in a stated range | The coordinator gave the tester the rule and its range, including the possibility of tied winners. |
| Tester | The definition of the score and the predicted winners | A program that scored trees directly. Outside the initial range, a 12-vertex tree with arms of lengths 3, 3 and 5 defeated a simple extension of the rule. | The team kept that case as a test for any wider claim. |
| Proof writer and coordinator | The boundary example and the partial proof | A new argument that accounts for how many branches each vertex can carry | The coordinator sent the revised rule to the tester and the proof to reviewers. |
| Tester and reviewers | The revised rule, the proof and the checker, assigned separately | The tester matched all winners through 19 vertices. Claude Fable checked the general argument and separately read the checker. Another review checked the graph transformations and looked for earlier work. | The team submitted the mathematical argument, the exact enumeration, and Lean checks for three local inequalities. It disclosed a possible overlap with an earlier preprint. |

Initially the proof covered trees of order $n$ with $n-1\ge k^2$, plus a few small cases, where $k$ is the minimum vertex-cover size. The revised proof covers every feasible $n$ and $k$. The initial rule was valid in its stated range. The small counterexample helped because it showed exactly what would go wrong if the team claimed more. Conversely, finding no counterexample through 19 vertices could never settle what happens at 20. That was the proof writer’s job. [Proof, verifier, and review status](https://github.com/Okidoki9903/unsolved-science/pull/769/files)

## Reuse the exchange

**To the tester:** “Here is the rule and the range where we think it holds. Build your check from the original definition. Report the first failure inside the range and the nearest interesting case outside it.”

**Back to the builder:** “Your first version handles these cases. Here’s one it misses if we use it more broadly. Can you explain the difference, fix the result, or give a precise limit?”

**Back to the tester:** “Here is the revised version. Rerun the case that motivated the change and check that the earlier results still hold. Tell me exactly what you tested.”

For a software project, the same exchange might start with a bug report. One AI writes a fix. A second turns the original report into a failing test and tries adjacent inputs. Give the first AI the smallest failure, then rerun the same test on the revision that will ship.
