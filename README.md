# medera-envs

What runs in each Medera environment. Argo CD in the staging cluster reads `staging/` from the `staging` branch, prod reads `prod/` from `master`. Both directories exist in both branches, so merging `staging` into `master` never mixes environment settings.

- `<env>/env.sh`: cluster name, domain, branch and ports, used by `medera-infra` scripts
- `<env>/bootstrap`, `<env>/apps`: Argo CD applications
- `<env>/medera`: application version and hostname
- `<env>/policies`: admission policy version and trusted image signer

There are no secrets here. They are generated on first start and stored in OpenBao in each cluster.

## Release

```sh
# staging: pin the current heads of the staging branches
git switch staging
./scripts/promote.sh staging
git commit -am "Promote to staging" && git push

# prod: fast-forward master in medera and medera-infra first, then
git switch master && git merge --ff-only staging
./scripts/promote.sh prod
git commit -am "Promote to prod" && git push
# review the diff in Argo CD and sync medera-prod by hand
```

Then bring the promotion commit back, otherwise the branches diverge and the next `--ff-only` fails:

```sh
git switch staging && git merge --ff-only master && git push
```

Prod always gets the SHA that ran on staging. To roll back, revert the promotion commit on `master`, sync, and bring the revert back to `staging` the same way.
