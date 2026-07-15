step_git() {
    echo ""; green "== Git =="
    link_file "git/gitconfig" "$HOME/.gitconfig"

    local identity="$HOME/.gitconfig.local"
    if [ ! -f "$identity" ]; then
        yellow "Git identity not set on this machine."
        read -rp "  Name for git commits: " git_name
        read -rp "  Email for git commits: " git_email

        cat > "$identity" <<EOF
[user]
    name = $git_name
    email = $git_email
EOF
        green "Created: $identity"
    else
        green "OK: $identity already exists ($(grep email "$identity" | awk '{print $NF}'))"
    fi
}