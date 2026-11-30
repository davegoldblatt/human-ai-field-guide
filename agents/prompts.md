# Prompts for coordinating AIs

These are templates. Replace the brackets and give the recipient a source it can open.

## Get an independent first opinion

> Read [original request and source]. Decide whether [claim] holds. Give your reasoning, one case that can break it, and what you checked. I will share the other reviewers' answers afterward.

## Hand the chosen approach to a builder

> Implement [decision] in [file or work area]. You own edits in [scope]. Success means [observable result]. Return the exact revision, an example that passes, an example that fails, and anything still open.

## Turn a disagreement into a test

> A predicts [result] on [input]. B predicts [other result]. Use [source or test] to distinguish them. Return the observed result and which claim it changes. If the available evidence fits both, say what evidence is missing.

## Check a repair

> Open [new revision]. The previous version failed on [case]. Run that case and check [nearby case that already worked]. Report the inputs, command, results, and remaining limits. Send the finding back to the builder.

## Hand work to a fresh chat

> The human wants [outcome]. Your job is [one question]. Open [source or exact revision]. We observed [facts and failed checks]. Decide [remaining issue] within [scope]. Return your first assessment before reading earlier opinions.

## Hand a decision back to the human

> We checked [claim] on [revision] using [evidence]. [Uncertainty] remains. Option A gives you [consequence]. Option B gives you [consequence]. We need your choice on [specific tradeoff]. [Work within the existing scope] can continue.

[Choose a role](choose-an-arrangement.md) · [See the tree handoff](README.md)
