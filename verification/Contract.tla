---- MODULE Contract ----
\* sync: 4415d9c765086678d0c60bcb3f6a4d0cc4968b60
EXTENDS Naturals
CONSTANT Cases
\* anchor sample: verification/model.k:5@4415d9c
\* anchor accepted: verification/model.k:5@4415d9c
\* anchor post: verification/model.k:5@4415d9c
VARIABLES sample, accepted, post
vars == <<sample, accepted, post>>
Expected == {9,15}
Observed == {9,15}
PostOK == {1,2,3,4,5,6,7,8,9,10,11,12,13,14,15,16}
Init == /\ sample = 0 /\ accepted = FALSE /\ post = TRUE
\* anchor Evaluate: verification/model.k:5@4415d9c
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
