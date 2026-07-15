link_file() {
    local src="$DOTFILES_DIR/$1"
    local dst="$2"

    if [ ! -e "$src" ]; then
        yellow "SKIP: $src does not exist"
        return
    fi

    mkdir -p "$(dirname "$dst")"

    if [ -L "$dst" ] && [ "$(readlink -f "$dst")" = "$(readlink -f "$src")" ]; then
        green "OK: $dst already linked"
        return
    fi

    if [ -e "$dst" ] || [ -L "$dst" ]; then
        yellow "WARN: $dst exists and will be overwritten"
        read -rp "  Continue? (y/N): " confirm
        [ "$confirm" = "y" ] || { yellow "Skipped: $dst"; return; }
        rm -rf "$dst"
    fi

    ln -s "$src" "$dst"
    green "LINKED: $dst -> $src"
}