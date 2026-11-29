#!/usr/bin/env bash

# This patch adds mesosphere specific patterns to ignore into .helmignore

source $(dirname "$0")/helpers.sh

set -xeuo pipefail

SRCFILE="${BASEDIR}"/.helmignore

sed -i.bak '/# Mesosphere-specific files to ignore/,$d' ${SRCFILE}
rm -f "${SRCFILE}.bak"

cat << EOF >> ${SRCFILE}
# Mesosphere-specific files to ignore
.editorconfig
upgrade_operator.sh
kube-prometheus-stack-*.tgz
patch/
CONTRIBUTING.md
UPGRADING.md
EOF

git_add_and_commit "${BASEDIR}"/.helmignore
