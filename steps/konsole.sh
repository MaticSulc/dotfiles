step_konsole() {
    echo ""; green "== Konsole =="
    link_file "konsole/konsolerc"       "$HOME/.config/konsolerc"
    link_file "konsole/DEFAULT.profile" "$HOME/.local/share/konsole/DEFAULT.profile"
}