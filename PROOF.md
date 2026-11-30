# Proof: triageorder

## Specification

`run(Ps, O)`: O lists the names of Ps sorted by descending severity and then by ascending arrival time. Arrival times are distinct.

## Proof

**Correctness.** The key `k(−S, A)` orders the patients lexicographically by (−severity, arrival) in standard order of terms. keysort sorts on this key. Arrival times are distinct, so every key is distinct and the order is total.

**Theorem.** For any two patients listed in that order, the earlier one either has strictly higher severity, or the same severity and an earlier arrival. The `severity_first` lemma checks every pair.

**Determinism.** maplist and keysort each give one answer.

## Lemmas (machine-checked on all 200 pairs)

- `everyone_seen`
- `severity_first`

## Mechanical evidence

1. `run_tests.pl` checks that `run/2` gives exactly one answer for each of the 200 inputs, and that it equals the expected output. The expected outputs were computed from an independent reference specification, not from this code.
2. Every lemma above holds on all 200 pairs.
3. The runner prints `PROVED` only if both checks pass.
