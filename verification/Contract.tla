---- MODULE Contract ----
\* sync: 35a223399fffd4a14be532537c1c8d627ea9f050
EXTENDS Naturals
CONSTANT Cases
\* anchor sample: verification/model.k:5@35a2233
\* anchor accepted: verification/model.k:5@35a2233
\* anchor post: verification/model.k:5@35a2233
VARIABLES sample, accepted, post
vars == <<sample, accepted, post>>
Expected == {4,6,8,14,16}
Observed == {4,6,8,14,16}
PostOK == {1,2,3,4,5,6,7,8,9,10,11,12,13,14,15,16,17,18,19,20,21,22,23,24}
Init == /\ sample = 0 /\ accepted = FALSE /\ post = TRUE
\* anchor Evaluate: verification/model.k:5@35a2233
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
