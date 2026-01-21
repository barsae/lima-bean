#!/usr/bin/env bash
set -euo pipefail

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
REPO_DIR="$(dirname "$SCRIPT_DIR")"

GERM="lima-germ"
SEED="lima-seed"

vm_exists() {
    limactl list --json | jq -es "map(select(.name == \"$1\")) | length > 0" > /dev/null 2>&1
}

# Helper to run commands in the germ VM
run() {
    limactl shell "$GERM" -- "$@"
}

# Helper to run commands with bashrc sourced
run_with_env() {
    limactl shell "$GERM" -- bash -c "source ~/.bashrc && $1"
}

echo "==> Building germ VM"

# Remove any existing germ (failed previous build)
if vm_exists "$GERM"; then
    echo "==> Removing stale germ..."
    limactl stop "$GERM" 2>/dev/null || true
    limactl delete "$GERM" --force
fi

# Create and start the germ
echo "==> Creating germ..."
limactl create --name="$GERM" --tty=false "$REPO_DIR/seed.yaml"
limactl start "$GERM"

echo "==> Updating system packages..."
run sudo apt-get update
run sudo apt-get upgrade -y

echo "==> Installing base dependencies..."
run sudo apt-get install -y \
    build-essential \
    curl \
    git \
    pkg-config \
    libssl-dev

echo "==> Installing Rust (via rustup)..."
run bash -c 'curl --proto "=https" --tlsv1.2 -sSf https://sh.rustup.rs | sh -s -- -y'

echo "==> Installing just..."
run bash -c 'source ~/.cargo/env && cargo install just'

echo "==> Installing GitHub CLI..."
run bash -c 'curl -fsSL https://cli.github.com/packages/githubcli-archive-keyring.gpg | sudo dd of=/usr/share/keyrings/githubcli-archive-keyring.gpg'
run sudo chmod go+r /usr/share/keyrings/githubcli-archive-keyring.gpg
run bash -c 'echo "deb [arch=$(dpkg --print-architecture) signed-by=/usr/share/keyrings/githubcli-archive-keyring.gpg] https://cli.github.com/packages stable main" | sudo tee /etc/apt/sources.list.d/github-cli.list > /dev/null'
run sudo apt-get update
run sudo apt-get install -y gh

echo "==> Installing Claude Code..."
run bash -c 'curl -fsSL https://claude.ai/install.sh | bash' 2>&1 | LC_ALL=C sed 's/[^[:print:][:space:]]//g'

echo "==> Copying rc files..."
limactl copy "$REPO_DIR/rc-files/.bashrc" "${GERM}:/tmp/.bashrc"
run bash -c 'cp /tmp/.bashrc $HOME/.bashrc'

limactl copy "$REPO_DIR/rc-files/.vimrc" "${GERM}:/tmp/.vimrc"
run bash -c 'cp /tmp/.vimrc $HOME/.vimrc'

limactl copy "$REPO_DIR/rc-files/.gitconfig" "${GERM}:/tmp/.gitconfig"
run bash -c 'cp /tmp/.gitconfig $HOME/.gitconfig'

limactl copy "$REPO_DIR/rc-files/.gitignore" "${GERM}:/tmp/.gitignore"
run bash -c 'cp /tmp/.gitignore $HOME/.gitignore'

echo "==> Testing germ..."
run_with_env "git --version"
run_with_env "gh --version"
run_with_env "cargo --version"
run_with_env "just --version"
run_with_env "claude --version"
run bash -c 'test -f $HOME/.bashrc && test -f $HOME/.gitconfig && test -f $HOME/.vimrc && test -f $HOME/.gitignore'
echo "==> All tests passed"

echo "==> Promoting germ to seed..."
limactl stop "$GERM"

if vm_exists "$SEED"; then
    echo "==> Removing old seed..."
    limactl stop "$SEED" 2>/dev/null || true
    limactl delete "$SEED" --force
fi

limactl rename --tty=false "$GERM" "$SEED"

echo "==> Done! Seed '$SEED' is ready for cloning."
