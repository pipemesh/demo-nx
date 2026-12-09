#!/usr/bin/env bash
# A puppet deploy: ships the service's bundle "to" an environment and
# smoke-tests it. Swap for your real rollout.
set -eu
svc=$1; env=$2
# $BUNDLE is the build job's bundle entry, where Pipemesh landed it: the
# file, or its folder under .pipemesh-artifacts/ (DESIGN-V155 §3.3).
bundle=${BUNDLE:?"the deploy consumes the bundle of the build job as BUNDLE"}
[ -d "$bundle" ] && bundle=$bundle/$svc.js
[ -f "$bundle" ] || { echo "missing $bundle: the build job's artifact did not arrive" >&2; exit 1; }
echo "deploying $svc to $env: $(sha256sum "$bundle" | cut -c1-12)"
node "$bundle"
echo "$svc is live in $env"
