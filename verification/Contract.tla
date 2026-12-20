---- MODULE Contract ----
\* sync: d9bb3cada6baee87643208e9c2826dd0b5fe1123
EXTENDS Naturals
CONSTANT Cases
\* anchor sample: verification/model.k:5@d9bb3ca
\* anchor accepted: verification/model.k:5@d9bb3ca
\* anchor post: verification/model.k:5@d9bb3ca
VARIABLES sample, accepted, post
vars == <<sample, accepted, post>>
Expected == {2,3,4,5,6,7,8,9,10}
Observed == {2,3,4,5,6,7,8,9,10}
PostOK == {1,2,3,4,5,6,7,8,9,10}
Init == /\ sample = 0 /\ accepted = FALSE /\ post = TRUE
\* anchor Evaluate: verification/model.k:5@d9bb3ca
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
