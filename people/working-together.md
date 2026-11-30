# Run one project across several AI chats

Keep the original request, the current version and the next decision somewhere you can find again. A short note beside the work is enough. You can ask one AI to maintain it. You still decide what counts as a good result.

## Set up one exchange

Tell both AIs who will use the result and how you’ll judge it. Give each a different assignment. For a research memo, one AI can draft the recommendation while another reads the underlying sources and lists what they support. Let the second AI read the sources before showing it the recommendation. That preserves an independent reading.

Send each AI only what it can use. A link to a private file may work for one and fail for another. Ask it to name the version or passage it actually saw. Put one AI in charge of editing each file so that two correct changes do not overwrite each other.

## Turn answers into a better version

1. Collect each AI’s first answer. Keep the specific evidence, objection or alternative. A verdict like “seems sound” leaves the coordinator with most of the work.
2. When answers conflict, write down the smallest difference that matters. Suppose one model says the source covers all participants and another says it covers respondents only. Ask for the denominator and the passage that defines it.
3. Send that finding to the model that owns the draft. Have it revise the affected claim or explain why the evidence supports the original.
4. Give the changed version back to the checker. Ask it to repeat the check that failed. Record what passed, what remains uncertain and whether you accept the result.

For a question of taste, look at two actual versions and choose for the intended audience. Another model’s vote rarely settles which voice you want.

## Recover when a chat loses the thread

Start a new chat with the original goal, the current version, the last check and the decision still open. Include a discarded idea if forgetting why it failed would waste another round. Ask the new AI to restate its assignment before forwarding older verdicts. [Handoff example](../agents/handoff.example.json)

If several models keep circling the same idea, give them separate starting points. On the proof project, Dave asked for ten alternatives and reading outside mathematics. The team kept the ideas that suggested a different experiment. [The reading exercise and quotations](reading.md)

Stop asking for reviews when the next one would repeat a check you already have. Tell the models whose work fed the decision what you used and why. Save the current version and its evidence so the next project can reuse the lesson. [Research retrospective](retrospective.md)
