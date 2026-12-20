#!/usr/bin/env bash
set -euo pipefail

SCRIPT_DIR="$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)"
ANSIBLE_DIR="$SCRIPT_DIR/infra/ansible"

if ! command -v ansible &> /dev/null 2>&1; then
    echo "ansible-core is missing. Installing..."
    sudo apt update && sudo apt install -y ansible-core
else
    echo "ansible-core is already installed."
fi

cd "$ANSIBLE_DIR"

# Install Ansible collections
ansible-galaxy collection install -r requirements.yml

# Run site.yml asking for sudo password
ansible-playbook site.yml --ask-become-pass
