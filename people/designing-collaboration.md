# Decide how your AIs will work together

Before opening another chat, finish this sentence: “The next AI can help me decide ___ by doing ___.” The useful distinction is what each AI will contribute to the same project.

| What you need now | How to divide the work | When the AIs should see each other’s work |
| --- | --- | --- |
| Different ways to approach a problem | Give two AIs the same brief. Ask each for a proposal, an assumption, and a cheap test. | Collect the first answers separately. Then share the difference that would change your choice. |
| A claim you can trust | Let one AI build the argument. Ask another to find a counterexample or check the source. | Give the checker the claim and original inputs. If possible, let it build its test before seeing the builder’s method. |
| Several pieces of evidence | Give each AI a distinct source, dataset, or component. Name one integrator. | Agree on the question and output format up front. Share findings as soon as another piece depends on them. |
| A better draft | Have one AI draft. Give another the intended reader’s task and ask it to try that task from the draft. | Send the exact draft. Return the first point where the reader gets stuck, then test the revision. |

On the tree project, one AI could write proofs and another could run a search. Both could have spent the evening rewriting the same argument. Splitting the jobs produced a boundary case and a test for the next version. [Worked example](../examples/tree-project.md)

Two practical checks help before you distribute work. First, can each AI open the source you named? A model with chat access might need the relevant passage pasted into its prompt. Second, can you tell what would change after its answer? If every possible reply leads to the same next action, do that action first.

Malone and Crowston describe coordination as “managing dependencies between activities.” For an AI project, that means noticing whose next decision depends on which other model’s result. [Original paper](https://ccs.mit.edu/papers/ccswp157.html)
