step_asdf() {
    echo ""; green "== asdf =="

    link_file "tool-versions" "$HOME/.tool-versions"

    if ! command -v asdf >/dev/null 2>&1; then
        yellow "SKIP: asdf not installed (check aur-packages.txt)"
        return
    fi

    if [ ! -f "$HOME/.tool-versions" ]; then
        yellow "SKIP: ~/.tool-versions not found"
        return
    fi

    local plugins
    plugins="$(asdf plugin list 2>/dev/null)"

    while IFS= read -r line; do
        [ -z "$line" ] && continue
        [[ "$line" == \#* ]] && continue

        local plugin
        plugin="$(echo "$line" | awk '{print $1}')"
        local versions
        versions="$(echo "$line" | awk '{$1=""; print $0}')"

        if echo "$plugins" | grep -qx "$plugin"; then
            green "OK: asdf plugin '$plugin' already added"
        else
            yellow "Adding asdf plugin: $plugin"
            asdf plugin add "$plugin" || { red "FAIL: could not add plugin $plugin"; continue; }
        fi

        local installed
        installed="$(asdf list "$plugin" 2>/dev/null | tr -d ' *')"

        for ver in $versions; do
            if echo "$installed" | grep -qx "$ver"; then
                green "OK: $plugin $ver already installed"
            else
                yellow "Installing $plugin $ver (may take a while)..."
                if [ "$plugin" = "php" ]; then
                    (
                        export PHP_CONFIGURE_OPTIONS="--with-ldap --with-openssl=/usr/include/openssl"
                        asdf install "$plugin" "$ver"
                    ) || red "FAIL: $plugin $ver"
                else
                    asdf install "$plugin" "$ver" || red "FAIL: $plugin $ver"
                fi
            fi
        done
    done < "$HOME/.tool-versions"

    step_php_pecl
}

step_php_pecl() {
    echo ""; green "== PHP pecl extensions =="

    if ! command -v pecl >/dev/null 2>&1; then
        yellow "SKIP: pecl not found"
        return
    fi

    if [ ! -f "$DOTFILES_DIR/pecl-extensions.txt" ]; then
        yellow "SKIP: pecl-extensions.txt not found"
        return
    fi

    local php_ini_dir
    php_ini_dir="$(asdf where php)/conf.d"
    mkdir -p "$php_ini_dir"

    local installed
    installed="$(pecl list 2>/dev/null | awk '/^=+$/{found=1; next} found && NF && toupper($1)!="PACKAGE" {print $1}')"

    local ext_lines=()

    while IFS= read -r ext; do
        [ -z "$ext" ] && continue
        [[ "$ext" == \#* ]] && continue

        if echo "$installed" | grep -qx "$ext"; then
            green "OK: pecl extension '$ext' already installed"
        else
            yellow "Installing pecl extension: $ext"
            pecl install "$ext" || { red "FAIL: pecl install $ext"; continue; }
        fi

        ext_lines+=("extension=$ext.so")
    done < "$DOTFILES_DIR/pecl-extensions.txt"

    printf '%s\n' "${ext_lines[@]}" > "$php_ini_dir/php.ini"
    green "Wrote $php_ini_dir/php.ini"
}