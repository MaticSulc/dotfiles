step_fish() {
    echo ""; green "== Fish =="
    link_file "fish/config.fish" "$HOME/.config/fish/config.fish"
    link_file "fish/abbreviations.fish" "$HOME/.config/fish/abbreviations.fish"
    link_file "fish/functions"          "$HOME/.config/fish/functions"
}