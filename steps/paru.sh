step_paru() {
    echo ""; green "== Paru (AUR helper) =="

    if command -v paru >/dev/null 2>&1; then
        green "OK: paru already installed"
        return
    fi

    yellow "Paru not found, building from AUR..."

    local build_dir
    build_dir="$(mktemp -d)"

    git clone https://aur.archlinux.org/paru.git "$build_dir/paru" || {
        red "ERROR"; yellow "git clone paru failed"; return 1
    }

    (cd "$build_dir/paru" && makepkg -si --noconfirm) || {
        red "ERROR"; yellow "makepkg -si failed"; return 1
    }

    rm -rf "$build_dir"
    green "Paru installed"
}