# dotfiles

Arch + fish + KDE Plasma + VS Code setup.

## Fresh machine
git clone <repo-url> ~/dotfiles
cd ~/dotfiles
./install.sh

## Individual steps
./install.sh <paru|packages|fonts|services|oh_my_posh|fish|konsole|git|vscode>

## Notes
- paru bootstraps itself (installs base-devel/git first, then builds from AUR)
- Font/package .txt files need a trailing newline after the last entry (bash `read` quirk)

## VS Code settings.json

`~/.config/Code/User/settings.json` is NOT a symlink into the repo (unlike
every other dotfile) - it's a generated file, freshly assembled by
`step_vscode` on every run from:

- `vscode/settings.json` (repo, tracked, with comments)
- `~/.config/Code/User/settings.local.json` (per-machine, NOT in the repo,
  contains only `chat.disableAIFeatures`)

**Consequence:** changes made directly through the VS Code UI (Ctrl+,) do NOT show up in `git status`and will NOT persist - the next `bash install.sh vscode` silently
overwrites them back to the repo state + local override.

**To change a setting permanently:** edit `vscode/settings.json` directly
in the repo, not through the VS Code UI, then commit and run
`bash install.sh vscode`.