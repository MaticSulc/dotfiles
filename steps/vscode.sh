step_vscode() {
    echo ""; green "== VS Code =="

    local code_dir="$HOME/.config/Code/User"
    mkdir -p "$code_dir"

    local local_settings="$code_dir/settings.local.json"
    if [ ! -f "$local_settings" ]; then
        yellow "VS Code AI features (Copilot chat/inline suggestions):"
        read -rp "  Is this a work machine? Disable AI features? (y/N): " disable_ai

        if [ "$disable_ai" = "y" ] || [ "$disable_ai" = "Y" ]; then
            echo '{"chat.disableAIFeatures": true}' > "$local_settings"
            green "Created: $local_settings (AI features disabled)"
        else
            echo '{"chat.disableAIFeatures": false}' > "$local_settings"
            green "Created: $local_settings (AI features enabled)"
        fi
    else
        green "OK: $local_settings already exists"
    fi

    local tmp_base
    tmp_base="$(mktemp)"
    sed 's|//.*$||' "$DOTFILES_DIR/vscode/settings.json" > "$tmp_base"

    rm -f "$code_dir/settings.json"
    jq -s '.[0] * .[1]' "$tmp_base" "$local_settings" > "$code_dir/settings.json"
    rm -f "$tmp_base"
    green "Merged settings.json (base + local)"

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