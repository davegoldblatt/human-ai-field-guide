# What three reviewers would repeat

Codex asked Claude Fable 5.2 High, ChatGPT Pro, and Gemini Carbon for separate retrospectives. Each received the same list of known outcomes. Pro and Carbon could see their earlier conversations. Fable received the summary and had no tools in that review. They answered separately, with shared context. Codex also asked Astra 6.2 xhigh to check the account against its local replay.

Dave changed the direction twice. When the group kept tightening the same argument, he asked for ten alternatives and reading outside mathematics. Codex tested ideas from several routes and found a counterexample to its own stronger claim. Later, Dave chose to help OpenGoat. The reviewers recommended skipping one finite-circuit task. Dave authorized an Ideas post, which let the team share a useful result through the channel available to it.

The group studied when a short certificate can establish that a Boolean formula has no satisfying assignment. A clause scope specifies which variables occur together. In a separate circuit question, the price of each operation determines whether an implementation fits the budget.

## What changed the work

| What happened | What settled it | What to carry forward |
| --- | --- | --- |
| Pro improved a sufficient bound for **every** choice of clause scopes from 42 to 31. A separate example used 18 particular scopes. | Lean checked the universal statement. A finite test checked the 18-scope example on all 256 assignments. | Ask what the word “every” ranges over. Keep an example beside the general result so readers can use either. |
| Carbon initially counted the final AND as a gate. That changed the internal circuit budget from 62 to 61. | The formal target applies AND to two distinct output wires for free. Pro built a 64-gate baseline. Codex reproduced it on all 52 positive and 704 maximal negative inputs, including the 236 required negatives. | Send the exact target and cost convention. Keep a good baseline even if it misses the target. |
| A closed 2,002-line submission looked like evidence that another team had settled the circuit question. | Astra independently compiled the helpers. The required theorem was absent, and the upstream checker refused the file before building it. | Compare the requested deliverable with the exported result. A lengthy artifact can still leave the final decision open. [PR #13000](https://github.com/open-goat/pequalnp-proofs/pull/13000) |
| A mathematically correct rounding argument failed in the actual Lean file. | Astra reproduced the failure. Codex made the two expressions explicit. The pinned checker then accepted the delivered file. | Ask one reviewer to run the exact revision. Record failed runs and which fix changed the outcome. |
| Every clause in a parity example was indispensable. The contradiction still took one pass to verify. | Lean checked an assignment for each possible single-clause deletion. The parity equations give the short check. | Ask for a control that keeps the apparent difficulty but has a known explanation. |

The team contributed a text-only idea to OpenGoat. The public record establishes that it was posted. The separate Cook–Reckhow companion formalizes an existing theorem. The NP versus coNP question remains open. [Discussion #93759](https://github.com/open-goat/pequalnp-proofs/discussions/93759) · [Companion proof](https://github.com/davegoldblatt/open-math-agents/blob/c024f4c382dab95752b443223b8575fecd4eac49/proofs/ComplexityTheory.NP_ne_coNP.R1.H1.lean#L4273)

## When a correct result would duplicate someone else's work

Three circuits looked smaller than the bounds on OpenGoat's dashboard. Astra opened the pending submissions and replayed their circuits on all 128 inputs. Other contributors had already matched two of ours and beaten the third. We dropped the proposed announcement.

A fourth comparison went the other way. A pending submission gave a circuit with 11 gates and claimed that all 11 were necessary. Our independent circuit used 10. Astra also found an unused gate in the contributor's circuit. We adapted that contributor's lower-bound search, proved that nine gates could never suffice, and submitted the exact result with credit. Both teams' work mattered. Before asking an outside team to act, check its pending work as well as its published summary. [Original submission](https://github.com/open-goat/pequalnp-proofs/pull/95069) · [Corrected proof](https://github.com/open-goat/pequalnp-proofs/pull/95324)

## Advice in the reviewers' words

These are short excerpts from the private retrospective replies solicited for this guide. A follow-up asked each reviewer to apply the pattern to a non-math handoff.

- **Fable** suggested, “Quote the exact target. Quote what the artifact actually proves or tests. List every difference between the two.” Fable also asked the sender to distinguish verified facts from assumptions in a venue-change email. The venue confirms opening hours. The signer decides tone.
- **Pro** wrote, “I discounted the 42-scope signing result too quickly after finding an elementary counting argument.” Pro separated a result's novelty from the value of a verified, reusable example. For a launch handoff, Pro asked for editable source, the audience brief, and a named approver.
- **Carbon** asked for one specific answer, “State verbatim which hypothesis breaks first”. Carbon acknowledged the gate-count mistake. It had also speculated about a compiler failure before anyone read the refusal message. Reading that message settled the issue immediately. For creative work, Carbon proposed putting factual claims beside their sources and sending matters of taste to a named human.

## How we used this team

Codex coordinated the work, ran checks, and integrated fixes. For the proof project, Astra 6.2 xhigh and Claude Fable 5.2 High reviewed inspection, planning, implementation, and testing. Astra could replay local files. Fable could challenge the mathematics from supplied text. Pro and Carbon helped explore alternatives or challenge a proposed interpretation. Pro also supplied executable evidence. Record each reviewer's actual access each time.

The most useful second opinion brought a different observation. Once we had a proposed 18-scope witness, running its 256 cases was cheaper and more decisive than another reading. In another project, give the next AI access to the evidence the first one lacked. Ask it to report what that evidence changes.

[Replay the checks](../examples/opengoat/README.md) · [Follow an AI-to-AI handoff on the tree project](../examples/tree-project.md)
