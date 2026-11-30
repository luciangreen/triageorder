%% triageorder - Triage queue ordering
%% Based on: Medicine, Pedagogy
%% Author: Lucian Green, with Claude (Opus 5.5)

run(Patients, Order) :-
    maplist(key, Patients, Keyed), keysort(Keyed, Sorted), pairs_values(Sorted, Order).

key(p(N, S, A), k(Neg, A)-N) :- Neg is -S.
