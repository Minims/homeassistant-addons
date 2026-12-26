#!/usr/bin/env bash
set -euo pipefail

cd "$(dirname "$0")/.."

for addon in SomfyProtect2MQTT SomfyProtect2MQTT-2nd-somfy-account SomfyProtect2MQTT-dev; do
    # Supervisor passes build.yaml args over the source pin in the Dockerfile (#329).
    if ! yq -e '(.args // {}) | (has("VERSION") or has("SOMFY_REF")) | not' "$addon/build.yaml" > /dev/null; then
        echo "$addon: keep VERSION and SOMFY_REF out of build.yaml and set the source in Dockerfile" >&2
        exit 1
    fi
    echo "$addon: no source version override"
done
