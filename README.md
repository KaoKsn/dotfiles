# Dotfiles

Personal configuration files

> The configuration files have been written with an Arch system in mind. This should work well with most other GNU/Linux systems.

> The setup script only supports pacman, dnf, and apt.

**Run the script as is without sudo**

## Setup

```bash
git clone https://github.com/KaoKsn/dotfiles.git dotfiles

# pacman is the default.
read -p "package manager(apt,dnf,pacman): " pm
pm=${pm:-pacman}

# NOTE: Run as normal user; don't use sudo
cd dotfiles && ./setup.sh "$pm"
# Enter the password in case you are prompted.
```

---

## Notice

1. The script provided with this doesn't setup tmux. If you want it, configure it yourself \[pls\]

2. Add optional packages into the list in setup.sh if you want them.

---

## Target System and Configuration Information

```json
{
  "system": {
    "distribution": "Arch Linux",
    "architecture": "x86_64",
    "package_manager": "pacman",
    "desktop-environment": "kde6"
  },
  "packages": {
    "terminal": "kitty",
    "file_manager": "yazi",
    "directory_navigation": "zoxide",
    "text_editor": "neovim"
  },
  "optional_packages": {
    "fuzzy_finding": "fzf"
  }
}
```

You are free to open PRs, if I like it I'll add it.

✌️ Happy Hacking, KaoKsn
