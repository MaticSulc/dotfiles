step_oh_my_posh() {
    echo ""; green "== oh-my-posh =="

    if command -v oh-my-posh >/dev/null 2>&1; then
        green "OK: oh-my-posh already installed"
        return
    fi

    yellow "oh-my-posh not found, installing..."

    curl -s https://ohmyposh.dev/install.sh | bash -s || {
        red "ERROR"; yellow "oh-my-posh install failed"; return 1
    }

    green "oh-my-posh installed"
}