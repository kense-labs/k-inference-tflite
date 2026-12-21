---- MODULE Contract ----
\* sync: c60fdcc3ec6073fafe20c4e2fb80f025df89ef59
EXTENDS Naturals
CONSTANT Cases
\* anchor sample: verification/model.k:5@c60fdcc
\* anchor accepted: verification/model.k:5@c60fdcc
\* anchor post: verification/model.k:5@c60fdcc
VARIABLES sample, accepted, post
vars == <<sample, accepted, post>>
Expected == {4,6,8}
Observed == {4,6,8}
PostOK == {1,2,3,4,5,6,7,8,9,10}
Init == /\ sample = 0 /\ accepted = FALSE /\ post = TRUE
\* anchor Evaluate: verification/model.k:5@c60fdcc
Evaluate == /\ sample = 0
            /\ \E i \in 1..Cases :
                /\ sample' = i
                /\ accepted' = (i \in Observed)
                /\ post' = (i \in PostOK)
\* anchor Done: model-only — terminal observation
Done == /\ sample > 0
        /\ UNCHANGED vars
Next == Evaluate \/ Done
ContractHolds == (sample = 0) \/ ((accepted = (sample \in Expected)) /\ post)
====
