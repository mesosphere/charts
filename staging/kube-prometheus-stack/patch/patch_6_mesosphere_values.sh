#!/usr/bin/env bash

# This patch adds mesosphere specific chart values.
# These are the values we reference in our custom templates.

source $(dirname "$0")/helpers.sh

set -xeuo pipefail

SRCFILE="${BASEDIR}"/values.yaml

sed -i.bak '/# Create mesosphere specific resources/,$d' ${SRCFILE}
rm -f "${SRCFILE}.bak"

cat << EOF >> ${SRCFILE}
# Create mesosphere specific resources
mesosphereResources:
  create: false
  rules:
    velero: false
  hooks:
    kubectlImage: bitnamilegacy/kubectl:1.29.2
    prometheus:
      jobName: prom-get-cluster-id
      configmapName: cluster-info-configmap
EOF

git_add_and_commit "${BASEDIR}"/values.yaml
