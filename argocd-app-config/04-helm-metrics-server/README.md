- Benefit when installing helm chart via ArgoCd
  + The main benefit is GitOps reconciliation -> ArgoCD continually compares the desired state (in code) with the remote cluster
  + **Automatic Update** : changing the version/values in the config can trigger a sync
  + **Reviewable source of truth** : all configurations are stored in code, easy to review.
  + **Self Healing** : revert all changes that doesn't match the desired configuration.


![alt text](image.png)

![alt text](image-1.png)