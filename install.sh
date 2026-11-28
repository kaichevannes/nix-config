#!/usr/bin/env bash
set -euo pipefail

HOST="${1:-}"
[ -n "$HOST" ] || { echo "No flake name given" >&2; exit 1; }

if ! command -v nix >/dev/null 2>&1; then
  curl --proto '=https' --tlsv1.2 -L https://nixos.org/nix/install | sh
  . /nix/var/nix/profiles/default/etc/profile.d/nix-daemon.sh
fi

sudo install -d -o "$(id -nu)" -g "$(id -ng)" -m 755 /etc/nix-darwin
[ -d /etc/nix-darwin/.git ] || nix --extra-experimental-features 'nix-command flakes' run nixpkgs#git -- clone "https://github.com/kaichevannes/nix-config" /etc/nix-darwin

GH_PROMPT_DISABLED=1 \
nix --extra-experimental-features 'nix-command flakes' run nixpkgs#gh -- \
  auth login --hostname github.com --web \
  --git-protocol https \
  --expiring \
  --scopes admin:ssh_signing_key,admin:public_key

sudo nix --extra-experimental-features "nix-command flakes" run nix-darwin -- switch --flake "/etc/nix-darwin#$HOST"

git -C /etc/nix-darwin remote set-url origin \
  git@github.com:kaichevannes/nix-config.git
