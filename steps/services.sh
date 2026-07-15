step_services() {
    echo ""; green "== Services =="

    local services=(tailscaled ufw)

    for svc in "${services[@]}"; do
        if systemctl is-enabled --quiet "$svc" 2>/dev/null; then
            green "OK: $svc already enabled"
        else
            yellow "Enabling $svc..."
            sudo systemctl enable --now "$svc" || red "FAIL: could not enable $svc"
        fi
    done
}