step_fonts() {
    echo ""; green "== Fonts (verify) =="

    local font_list
    font_list="$(fc-list)"

    local fonts=(
        "JetBrainsMonoNL Nerd Font Mono"
        "Anonymous Pro"
        "Comic Mono"
    )

    for font in "${fonts[@]}"; do
        if grep -qi "$font" <<< "$font_list"; then
            green "OK: $font found"
        else
            red "MISSING: $font not found - check packages.txt/aur-packages.txt"
        fi
    done
}