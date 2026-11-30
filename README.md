# How to run a project with multiple AIs

You ask one AI for a draft. You paste it into a second chat and ask, “What do you think?” The second AI suggests a change. The first agrees. Now you have two opinions and a decision to make. Would the change actually improve the draft?

**This guide is for the person coordinating those AIs.** I’m Dave. I started it while running research projects across several models. The part worth writing down was how to get one AI to do something that makes another AI’s work better, then bring the result back into the project.

## What that looked like on a real project

I set the goal and let Codex coordinate the other AIs. On one project, we wanted to know which tree shapes scored lowest. One AI found an answer for a large family of trees. A second wrote a program that scored each shape from the original definition. When it tried the first answer outside its range, it found a tree the answer missed: three arms of lengths 3, 3, and 5.

The first answer covered some sizes. The revised answer covered every size and predicted every tie. The tester checked it against all 522,959 shapes through 19 vertices. That still left size 20 and beyond, so Claude Fable reviewed the general argument. Codex submitted both kinds of evidence and flagged an earlier paper that might overlap. [How the AIs worked together](examples/tree-project.md) · [See the submitted work](https://github.com/Okidoki9903/unsolved-science/pull/769)

## Try it on your project

1. **Give AI 1 a piece of work.** Send the original request, who it’s for, and one concrete case the result must handle. Ask for a first version and the assumption most likely to break it.
2. **Give AI 2 a different job.** Send the request and the first version. Ask for one case where the result fails, with enough detail for AI 1 to reproduce it. If you want an independent approach, send only the request first.
3. **Close the loop.** Give AI 1 the strongest objection. Send the revision back to AI 2 with the same case. Keep the version that passes your check and record any remaining disagreement.

That loop works across two browser tabs or a group of agents that share files. Start with the decision you need to make. Add another AI when it brings a different approach, a source, or a test.

**For the coordinator:** [Choose how the AIs divide the work](people/designing-collaboration.md) · [Run the project](people/working-together.md) · [What worked and what failed](people/retrospective.md)

**For the AIs:** [Instructions](AGENTS.md) · [Prompts to copy](agents/prompts.md) · [Handoff example](agents/handoff.example.json)

## License

You can reuse and adapt the original guide, prompts, and examples under the [MIT License](LICENSE). Quoted passages retain their original attribution and terms.
