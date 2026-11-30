# triageorder

Triage queue ordering

Orders patients `p(Name, Severity, Arrival)` for attention: higher severity first, then earlier arrival. This is the queue discipline of a triage board. It gives no clinical advice; it only orders the queue.

Based on: Medicine, Pedagogy

## Usage

```prolog
?- consult('triageorder.pl').

?- run([p(ann,3,1)], Out).
Out = [ann].

?- run([p(ann,1,1),p(bo,5,2)], Out).
Out = [bo,ann].

?- run([p(ann,2,9),p(bo,2,3)], Out).
Out = [bo,ann].

```

## Tests and proof

```
swipl run_tests.pl
```

Runs the 200 input/output pairs in `io.pl`, checking that each answer is correct and is the only answer, then checks the lemmas in `lemmas.pl` on every pair. See `PROOF.md` for the correctness and termination proof.

## Files

- `triageorder.pl` — the program (`run/2` is the entry point)
- `io.pl` — 200 input/output pairs
- `lemmas.pl` — machine-checked lemmas
- `run_tests.pl` — test and lemma runner
- `PROOF.md` — proof of correctness and termination
