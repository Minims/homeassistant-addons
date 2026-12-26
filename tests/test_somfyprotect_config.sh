#!/usr/bin/env bash
set -euo pipefail

cd "$(dirname "$0")/.."
test_dir=$(mktemp -d)
trap 'rm -rf "$test_dir"' EXIT

# Run the full startup script with Supervisor and the application stubbed out.
cat > "$test_dir/bashio.sh" <<'EOF'
bashio::supervisor.timezone() { echo UTC; }
bashio::log.info() { :; }
bashio::config.has_value() { return 0; }
bashio::config.true() { return 1; }
EOF
ln -s /usr/bin/true "$test_dir/python3"

for addon in SomfyProtect2MQTT SomfyProtect2MQTT-2nd-somfy-account SomfyProtect2MQTT-dev; do
    sed -e "s|/usr/bin/SomfyProtect2MQTT|$test_dir/app|g" \
        -e "s|/data/|$test_dir/|g" \
        "$addon/rootfs/etc/s6-overlay/s6-rc.d/SomfyProtect2MQTT/run" > "$test_dir/run"

    for device_macs in '[]' \
        '[{"device":"Badge","mac":"AA:BB:CC:DD:EE:FF"},{"device":"Badge 2","mac":"11:22:33:44:55:66"}]' \
        '{"Badge":"AA:BB:CC:DD:EE:FF","Badge 2":"11:22:33:44:55:66"}' \
        'null'; do
        printf 'somfy_protect:\n  sites: [Maison, Bureau]\nhomeassistant_config:\n  code: "0012"\n  device_macs: %s\n' \
            "$device_macs" | yq -o=json > "$test_dir/options.json"
        if [[ "$device_macs" == null ]]; then
            yq -i -o=json 'del(.homeassistant_config.device_macs)' "$test_dir/options.json"
        fi
        rm -f "$test_dir/config.yaml"
        BASH_ENV="$test_dir/bashio.sh" PATH="$test_dir:$PATH" bash "$test_dir/run"
        [[ $(yq -o=json -I=0 '.somfy_protect.sites' "$test_dir/config.yaml") == '["Maison","Bureau"]' ]]
        yq -e '.homeassistant_config.code == "0012" and (.homeassistant_config.code | type == "!!str")' \
            "$test_dir/config.yaml" > /dev/null
        case "$device_macs" in
            '[]') expected='{}' ;;
            null) expected='null' ;;
            *) expected='{"Badge":"AA:BB:CC:DD:EE:FF","Badge 2":"11:22:33:44:55:66"}' ;;
        esac
        [[ $(yq -o=json -I=0 '.homeassistant_config.device_macs' "$test_dir/config.yaml") == "$expected" ]]
    done
    echo "$addon: configuration conversion OK"
done
