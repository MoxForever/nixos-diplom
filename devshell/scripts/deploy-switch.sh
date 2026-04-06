set -euo pipefail

host=""
user="moxforever"
port="22"
identity=""
flake_ref=".#server"
ask_sudo_password="true"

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
    --no-ask-sudo-password)
      ask_sudo_password="false"
      shift
      ;;
    -h|--help)
      cat <<'EOF'
Usage: deploy-switch --host <ip-or-hostname> [options]

Options:
  --host <host>             Target host or IP (required)
  --user <user>             SSH user for nixos-rebuild target-host (default: moxforever)
  --port <port>             SSH port (default: 22)
  --identity, -i <path>     SSH private key path
  --flake <ref>             Flake ref (default: .#server)
  --no-ask-sudo-password    Do not pass --ask-sudo-password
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

ssh_opts=("-p $port")
if [[ -n "$identity" ]]; then
  ssh_opts+=("-i $identity")
fi

export NIX_SSHOPTS="${ssh_opts[*]}"

cmd=(nixos-rebuild switch --flake "$flake_ref" --target-host "$user@$host" --sudo)
if [[ "$ask_sudo_password" == "true" ]]; then
  if nixos-rebuild --help 2>/dev/null | grep -q -- '--ask-sudo-password'; then
    cmd+=(--ask-sudo-password)
  else
    echo "Warning: nixos-rebuild does not support --ask-sudo-password, continuing without it" >&2
  fi
fi

printf 'Running with NIX_SSHOPTS=%q\n' "$NIX_SSHOPTS"
printf 'Running: %q ' "${cmd[@]}"
printf '\n'
exec "${cmd[@]}"