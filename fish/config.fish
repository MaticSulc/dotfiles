if status is-interactive

    fish_add_path ~/.local/bin
    oh-my-posh init fish --config ~/.local/share/oh-my-posh/themes/tokyonight_storm.omp.json | source
    zoxide init fish | source
    fzf --fish | source

    source ~/.config/fish/abbreviations.fish

    # ASDF configuration code
    if test -z $ASDF_DATA_DIR
        set _asdf_shims "$HOME/.asdf/shims"
    else
        set _asdf_shims "$ASDF_DATA_DIR/shims"
    end

    # Do not use fish_add_path (added in Fish 3.2) because it
    # potentially changes the order of items in PATH
    if not contains $_asdf_shims $PATH
        set -gx --prepend PATH $_asdf_shims
    end
    set --erase _asdf_shims
    
    fastfetch --config paleofetch.jsonc
end