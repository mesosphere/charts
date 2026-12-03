#!/usr/bin/env bash

# Force Grafana dashboards to select the "default" Prometheus datasource
# instead of a hardcoded "Prometheus" name (NKP naming).

source $(dirname "$0")/helpers.sh

set -xeuo pipefail

DASHBOARD_DIR="${BASEDIR}/templates/grafana/dashboards-1.14"
if [ ! -d "${DASHBOARD_DIR}" ]; then
  echo "No grafana dashboards dir at ${DASHBOARD_DIR}; skipping"
  exit 0
fi

# Match both older and current upstream JSON shapes for the datasource variable.
find "${DASHBOARD_DIR}" -type f -name '*.yaml' -print0 |
  xargs -0 sed -i.bak \
    -e 's/"current":{"selected":false,"text":"Prometheus","value":"Prometheus"}/"current":{"selected":false,"text":"default","value":"default"}/g' \
    -e 's/"current":{"text":"Prometheus","value":"Prometheus"}/"current":{"text":"default","value":"default"}/g'

find "${DASHBOARD_DIR}" -type f -name '*.bak' -delete

git_add_and_commit "${BASEDIR}/templates"
