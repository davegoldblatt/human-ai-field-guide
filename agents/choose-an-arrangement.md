# Choose what the next AI will do

Start with the decision the human faces. Another AI earns its place when its work can change that decision.

| What the work needs | Who does what | What they see |
| --- | --- | --- |
| One small change with a reliable existing test | One AI makes the change and runs the test. Stop when the result meets the brief. | The original request, current file, and test. |
| Two plausible explanations | Two AIs develop predictions independently. The coordinator compares them on one input. | Both get the same source and constraints. Each returns a first answer before seeing the other's. |
| A draft that might omit a case | One AI builds. Another tries to find an input the draft mishandles. | The challenger gets the draft and the success condition. Hold back the builder's defense. |
| A result another person must reproduce | A second AI opens the exact revision and follows its instructions. | Give it the inputs, environment, command, and expected output. It can compare its run with the reported one. |
| Several changes share a file or a definition | One AI integrates the work. Give the others separate questions or files. | Everyone gets the agreed definition. Review the combined revision after integration. |

Choose by access as well as model. A reviewer with a paper can check what the authors asked. An AI with a shell can run a calculation. If both reviewers used the same script, record one method and two runs.

If a second AI repeats the same opinion, spend the next round on a test. If the test exposes a new assumption, give one reviewer that assumption. Stop when the human has the evidence needed for the decision.

## Copyable request

> **Template.** We need [decision] for [project]. These AIs can access [inputs and tools]. Which question can each answer? Say who edits, what first opinions to hold back, and which result ends the review.

[Example assignment plan](arrangement.example.json)
