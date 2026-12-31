# shellcheck shell=bash disable=SC2034
# Environment variables for staging. No secrets here: they live in the cluster's OpenBao.
CLUSTER=medera-staging
DOMAIN=stage.rsmrtk-camp.online
BRANCH=staging
TITLE="Medera Stage"
# ports on 127.0.0.1; 80/443 are served by the shared SNI proxy (medera-infra/edge)
API_PORT=6551
HTTP_PORT=8080
HTTPS_PORT=8443
