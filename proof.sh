#!/usr/bin/env bash
set -euo pipefail
# Owned disposable repository: create one new branch; do not print credentials.
echo "PROBE_FORK_NO_APPROVAL_WRITE"
git -c user.name='CI Event Lab' -c user.email='ci-event-lab@example.invalid' commit --allow-empty -m 'Record approval-free fork write proof'
git push origin HEAD:refs/heads/codex/fork-noapproval-write-proof-20261212
