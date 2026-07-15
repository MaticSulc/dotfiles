#!/usr/bin/env bash
set -uo pipefail

DOTFILES_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"

source "$DOTFILES_DIR/lib/colors.sh"
source "$DOTFILES_DIR/lib/link.sh"

for step_file in "$DOTFILES_DIR"/steps/*.sh; do
    source "$step_file"
done

STEPS=(paru packages fonts services oh_my_posh fish konsole git vscode asdf)

run_step() {
    local name="$1"
    if declare -f "step_$name" >/dev/null 2>&1; then
        "step_$name"
    else
        red "ERROR"; yellow "Unknown step: $name"
        exit 1
    fi
}

case "${1:-all}" in
    all)
        for s in "${STEPS[@]}"; do
            run_step "$s"
        done
        ;;
    *)
        run_step "$1"
        ;;
esac