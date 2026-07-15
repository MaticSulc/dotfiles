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