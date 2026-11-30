% Machine-checked lemmas for triageorder: each lemma(Name, In, Out) must hold
% for every io(In, Out) pair (see PROOF.md).

lemma_name(everyone_seen).
lemma_name(severity_first).

lemma(everyone_seen, Ps, O) :- findall(N, member(p(N,_,_), Ps), Ns), msort(Ns, A), msort(O, A).
lemma(severity_first, Ps, O) :- forall((nth1(I, O, X), nth1(J, O, Y), I < J), (memberchk(p(X, SX, AX), Ps), memberchk(p(Y, SY, AY), Ps), (SX > SY ; SX =:= SY, AX < AY))).
