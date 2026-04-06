set -euo pipefail

host=""
user="deploy"
port="22"
identity=""
flake_ref=".#server"
output_path="./hardware-configuration.nix"

while [[ $# -gt 0 ]]; do
  case "$1" in
    --host)
      host="$2"
      shift 2
      ;;
    --user)
      user="$2"
      shift 2
      ;;
    --port)
      port="$2"
      shift 2
      ;;
    --identity|-i)
      identity="$2"
      shift 2
      ;;
    --flake)
      flake_ref="$2"
      shift 2
      ;;
    --out)
      output_path="$2"
      shift 2
      ;;
    -h|--help)
      cat <<'EOF'
Usage: gen-hw-config --host <ip-or-hostname> [options]

Options:
  --host <host>           Target host or IP (required)
  --user <user>           SSH user for nixos-anywhere (default: deploy)
  --port <port>           SSH port (default: 22)
  --identity, -i <path>   SSH private key path
  --flake <ref>           Flake ref (default: .#server)
  --out <path>            Output file path (default: ./hardware-configuration.nix)
EOF
      exit 0
      ;;
    *)
      echo "Unknown argument: $1" >&2
      exit 1
      ;;
  esac
done

if [[ -z "$host" ]]; then
  echo "Error: --host is required" >&2
  exit 1
fi

cmd=(nixos-anywhere --generate-hardware-config nixos-generate-config "$output_path" --flake "$flake_ref")
if [[ -n "$identity" ]]; then
  cmd+=(-i "$identity")
fi
cmd+=(-p "$port" "$user@$host")

printf 'Running: %q ' "${cmd[@]}"
printf '\n'
exec "${cmd[@]}"