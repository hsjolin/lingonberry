#!/bin/bash
# Development start script for Lingonberry.
# Usage: ./start-dev.sh
# Override defaults via env vars, e.g.:
#   ADMIN_KEY=secret PUBLIC_ENDPOINT_HOST=192.168.1.50 ./start-dev.sh
set -e
cd "$(dirname "$0")"

TEST_DIR="${LINGONBERRY_TEST_DIR:-$HOME/lingonberry-test}"
mkdir -p "$TEST_DIR/wireguard"

export DATABASE_PATH="${DATABASE_PATH:-$TEST_DIR/proxy.db}"
export ASPNETCORE_URLS="${ASPNETCORE_URLS:-http://0.0.0.0:8080}"
export ADMIN_KEY="${ADMIN_KEY:-henkeponken}"
export Vpn__PublicEndpointHost="${PUBLIC_ENDPOINT_HOST:-$(ip route get 1.1.1.1 2>/dev/null | awk '{print $7; exit}')}"
export Vpn__ConfigDir="$TEST_DIR/wireguard"
export Vpn__HostConfigDir="$TEST_DIR/wireguard"

# --no-launch-profile is important: launchSettings.json would otherwise
# override ASPNETCORE_URLS and put the server on port 5249.
exec dotnet run --no-launch-profile --project src/Lingonberry
