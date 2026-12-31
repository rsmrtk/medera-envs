# shellcheck shell=bash disable=SC2034
# Environment variables for prod. No secrets here: they live in the cluster's OpenBao.
CLUSTER=medera-prod
DOMAIN=rsmrtk-camp.online
BRANCH=master
TITLE="Medera"
# ports on 127.0.0.1; 80/443 are served by the shared SNI proxy (medera-infra/edge)
API_PORT=6552
HTTP_PORT=9080
HTTPS_PORT=9443
