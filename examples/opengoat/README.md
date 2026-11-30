# Evidence from the OpenGoat case

The working question was whether a result from a proof project could help another team. The desk requires an exact, posted Lean statement. The team found a place for a text proposal and retained the checked files separately. [Rules](https://github.com/open-goat/pequalnp-proofs/blob/main/CONTRIBUTING.md) · [Public idea](https://github.com/open-goat/pequalnp-proofs/discussions/93759)

## What the team recorded at the time

The team's working note included this observation: “Hume’s question about extrapolating from observed cases suggested changing the clause scopes while keeping the sign experiment fixed.” The note also tied Peirce to the 42-clause verifier and Darwin to the possibility of alternative verification methods. These are the team's accounts of its own choices. The quotations from the authors themselves are in [the reading guide](../../people/reading.md).

## Repeat the finite tests

From the field guide repository, run:

```sh
python3 examples/opengoat/replay.py
```

Expected results include zero survivors among 256 assignments, 40 individually indispensable clauses on the 10-row cycle, and 64 circuit gates. The circuit accepts all 52 required positive inputs and rejects all 236 required negatives. It also rejects all 704 maximal negatives. The target permits 62 gates and a free AND of two distinct outputs. The script checks a particular circuit. It leaves the existence of a smaller circuit open. [Exact target](https://data.pequalnp.com/data/lemma/L-meta-2090.c73ca56fff68.json)

## Repeat the general proofs

The two Lean files use Mathlib. With Git, elan, and room for the Mathlib cache, run the following commands from the field guide repository. Use a fresh directory for the checkout.

```sh
example_dir="$PWD/examples/opengoat"
replay_dir="$(mktemp -d)"
git clone --filter=blob:none --no-checkout https://github.com/leanprover-community/mathlib4.git "$replay_dir/mathlib"
cd "$replay_dir/mathlib"
git checkout --detach fc4f59e577feb1a4956671bc04ac18aaaf8cd842
lake exe cache get Mathlib.Tactic Mathlib.Combinatorics.Pigeonhole Mathlib.Data.Fintype.BigOperators Mathlib.Algebra.Order.BigOperators.Group.Finset
lake env lean -DwarningAsError=true "$example_dir/SignedClauses.lean"
lake env lean -DwarningAsError=true "$example_dir/ParityCycle.lean"
```

The compiler version is Lean 4.36.0. Each command for a proof file should exit successfully. Inspect the printed axiom lists. The reports contain only standard Lean axioms drawn from `propext`, `Classical.choice`, and `Quot.sound`. [Pinned Mathlib revision](https://github.com/leanprover-community/mathlib4/tree/fc4f59e577feb1a4956671bc04ac18aaaf8cd842)

| Declaration | What Lean checks |
| --- | --- |
| `SignedClauses.unsat_signing_31` | For any 31 prescribed three-bit observations on eight Boolean variables, some choice of forbidden masks rules out every assignment. |
| `SignedClauses.sign_transcript_iff` | When every unread mask can vary freely, the observed masks force every completion to be unsatisfiable exactly when the observed clauses already are unsatisfiable. |
| `ParityCycle.inconsistent` and `ParityCycle.single_clause_deletion` | The cycle is inconsistent. For each row and each forbidden triple, an assignment falsifies exactly that clause. The example in the guide uses even cycles of length at least four. |

The upstream checker refused an earlier contributor's circuit submission because the required declaration was absent. Its helper lemmas compiled locally. Neither result establishes the 62-gate claim. [Public checker verdict](https://github.com/open-goat/pequalnp-proofs/pull/13000) · [Pinned helper source](https://github.com/open-goat/pequalnp-proofs/blob/f3b33842a604efa0d8a3b69cde15da5d46f78a06/lean/PEqualNP/Outside/L_meta_2089.lean#L1963)
