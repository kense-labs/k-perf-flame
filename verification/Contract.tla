---- MODULE Contract ----
\* sync: 35cb6f1c9b195340f69e61099d6167c2d7828d65
EXTENDS Naturals
CONSTANT Cases
\* anchor sample: verification/model.k:5@35cb6f1
\* anchor accepted: verification/model.k:5@35cb6f1
\* anchor post: verification/model.k:5@35cb6f1
VARIABLES sample, accepted, post
vars == <<sample, accepted, post>>
Expected == {3,4,5,6,9,10,11,12}
Observed == {3,4,5,6,9,10,11,12}
PostOK == {1,2,3,4,5,6,7,8,9,10,11,12}
Init == /\ sample = 0 /\ accepted = FALSE /\ post = TRUE
\* anchor Evaluate: verification/model.k:5@35cb6f1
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
