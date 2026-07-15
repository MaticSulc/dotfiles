step_vscode() {
    echo ""; green "== VS Code =="

    local code_dir="$HOME/.config/Code/User"

    link_file "vscode/settings.json"    "$code_dir/settings.json"
    link_file "vscode/keybindings.json" "$code_dir/keybindings.json"

    if command -v code >/dev/null 2>&1; then
        if [ -f "$DOTFILES_DIR/vscode/extensions.txt" ]; then
            local installed
            installed="$(code --list-extensions 2>/dev/null | tr '[:upper:]' '[:lower:]')"

            while IFS= read -r ext; do
                [ -z "$ext" ] && continue
                [[ "$ext" == \#* ]] && continue

                local ext_lower
                ext_lower="$(echo "$ext" | tr '[:upper:]' '[:lower:]')"

                if echo "$installed" | grep -qx "$ext_lower"; then
                    green "OK: $ext already installed"
                else
                    yellow "Installing: $ext"
                    code --install-extension "$ext" >/dev/null 2>&1 \
                        && green "  $ext" \
                        || red "  FAIL: $ext"
                fi
            done < "$DOTFILES_DIR/vscode/extensions.txt"
        fi
    else
        yellow "SKIP: 'code' cli not available (install VS Code first)"
    fi
}