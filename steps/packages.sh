step_packages() {
    echo ""; green "== Packages =="

    if [ -f "$DOTFILES_DIR/packages.txt" ]; then
        local to_install=()
        while IFS= read -r pkg; do
            [ -z "$pkg" ] && continue
            [[ "$pkg" == \#* ]] && continue
            pacman -Qi "$pkg" >/dev/null 2>&1 || to_install+=("$pkg")
        done < "$DOTFILES_DIR/packages.txt"

        if [ "${#to_install[@]}" -eq 0 ]; then
            green "All pacman packages already installed"
        else
            yellow "Missing: ${to_install[*]}"
            sudo pacman -S --needed "${to_install[@]}"
        fi
    fi

    if [ -f "$DOTFILES_DIR/aur-packages.txt" ]; then
        if ! command -v paru >/dev/null 2>&1; then
            red "ERROR"; yellow "paru not found - run './install.sh paru' first"
            return 1
        fi

        local to_install=()
        while IFS= read -r pkg; do
            [ -z "$pkg" ] && continue
            [[ "$pkg" == \#* ]] && continue
            pacman -Qi "$pkg" >/dev/null 2>&1 || to_install+=("$pkg")
        done < "$DOTFILES_DIR/aur-packages.txt"

        if [ "${#to_install[@]}" -eq 0 ]; then
            green "All AUR packages already installed"
        else
            yellow "Missing (AUR): ${to_install[*]}"
            paru -S --needed "${to_install[@]}"
        fi
    fi
}