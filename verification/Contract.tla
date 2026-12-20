---- MODULE Contract ----
\* sync: 1d2e3acb6c852d6f33a8c1f3e6e07d5e1a40b6e7
EXTENDS Naturals
CONSTANT Cases
\* anchor sample: verification/model.k:5@1d2e3ac
\* anchor accepted: verification/model.k:5@1d2e3ac
\* anchor post: verification/model.k:5@1d2e3ac
VARIABLES sample, accepted, post
vars == <<sample, accepted, post>>
Expected == {2,3,4,5,6,7,8,9,10,14,15,16,17}
Observed == {2,3,4,5,6,7,8,9,10,14,15,16,17}
PostOK == {1,2,3,4,5,6,7,8,9,10,11,12,13,14,15,16,17,18}
Init == /\ sample = 0 /\ accepted = FALSE /\ post = TRUE
\* anchor Evaluate: verification/model.k:5@1d2e3ac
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
