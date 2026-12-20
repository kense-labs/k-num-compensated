---- MODULE Contract ----
\* sync: dd9c61564bba7e1aefe92f5bd108b1b519ed7a7b
EXTENDS Naturals
CONSTANT Cases
\* anchor sample: verification/model.k:5@dd9c615
\* anchor accepted: verification/model.k:5@dd9c615
\* anchor post: verification/model.k:5@dd9c615
VARIABLES sample, accepted, post
vars == <<sample, accepted, post>>
Expected == {3,4,5,6,7,8,9,10,11,12}
Observed == {3,4,5,6,7,8,9,10,11,12}
PostOK == {1,2,3,4,5,6,7,8,9,10,11,12}
Init == /\ sample = 0 /\ accepted = FALSE /\ post = TRUE
\* anchor Evaluate: verification/model.k:5@dd9c615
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
