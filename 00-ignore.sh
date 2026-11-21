# Central ignore list for aconfmgr
# ================================
# This file declares filesystem paths that aconfmgr will ignore when collecting
# system and user configuration. Transient files, caches, large user-data folders and
# machine-specific artifacts are excluded so the configuration repo stays
# focused on reproducible settings rather than runtime state.
#
# How the patterns match:
#  - Ignoring a folder also ignores everything inside it, so "dir" is enough for
#    files that no package owns (everything in the home folder).
#  - For files that a package owns (e.g. under /etc and /usr), use "dir/*": the
#    check for modified package files only matches the full path.
#  - "*" also matches across "/".
#
# Do not ignore icons nor fonts in ".local/share/" if you have manually put them
# there. It is ok to ignore them if they come from packages.

# This is the redefinition of the initial ignore path list from the aconfmgr source code.
# I have comented out "home". This includes it on the configuration
ignore_paths=(
    '/dev'
    # '/home'
    '/media'
    '/mnt'
    '/proc'
    '/root'
    '/run'
    '/sys'
    '/tmp'
    # '/var/.updated'
    '/var/cache'
    # '/var/lib'
    # '/var/lock'
    # '/var/log'
    # '/var/spool'
)

# Home
# ====

# AI tools
# --------
# "*/.claude" covers ~/.claude and the .claude folder of every project
IgnorePath "*/.claude"
IgnorePath "/home/davi/.agents/skills"
IgnorePath "/home/davi/.claude-hfi/*"
IgnorePath "/home/davi/.claude.json"
IgnorePath "/home/davi/.codex/*"
IgnorePath "/home/davi/.config/anthropic"
IgnorePath "/home/davi/.config/github-copilot/*"
IgnorePath "/home/davi/.copilot/*"
IgnorePath "/home/davi/.gemini/*"
IgnorePath "/home/davi/.local/share/claude/*"
# Created by Claude Code for its browser integration
IgnorePath "/home/davi/.config/BraveSoftware"
IgnorePath "/home/davi/.config/chromium-headless"
IgnorePath "/home/davi/.config/microsoft-edge"
IgnorePath "/home/davi/.config/opera"
IgnorePath "/home/davi/.config/vivaldi"
IgnorePath "/home/davi/.local/share/applications/claude-code-url-handler.desktop"

# Personal files and media
# ------------------------
IgnorePath "/home/davi/Documents/*"
IgnorePath "/home/davi/Downloads"
IgnorePath "/home/davi/Games/*"
IgnorePath "/home/davi/Movies"
IgnorePath "/home/davi/Phone" # Mount point of the phone
IgnorePath "/home/davi/Pictures/*"
IgnorePath "/home/davi/.local/share/Trash/*"

# Git repositories
# ----------------
# Folders that are also git repositories. Their .git folders are not config
IgnorePath "/home/davi/.config/aconfmgr/*" # This repository
IgnorePath "/home/davi/.config/hypr/.git"
IgnorePath "/home/davi/.config/kitty/.git/*"
IgnorePath "/home/davi/.config/mpv/.git"
IgnorePath "/home/davi/.config/mpv/vendor/*/.git" # Submodule links into mpv/.git
IgnorePath "/home/davi/.config/nvim/.git/*"
IgnorePath "/home/davi/bin/.git/*"

# History, caches and state
# -------------------------
IgnorePath "/home/davi/.bash_history"
IgnorePath "/home/davi/.bash_history-*.tmp"
IgnorePath "/home/davi/.cache/*"
IgnorePath "/home/davi/.local/state/*"
IgnorePath "/home/davi/.python_history"
IgnorePath "/home/davi/.wget-hsts"

# Programming tools
# -----------------
# Toolchains, package caches and programs installed outside pacman
IgnorePath "/home/davi/.cargo/*"
IgnorePath "/home/davi/.config/ghc/ghci_history"
IgnorePath "/home/davi/.config/go"
IgnorePath "/home/davi/.dotnet/*"
IgnorePath "/home/davi/.ghcup/*"
IgnorePath "/home/davi/.java/*" # Java font cache
IgnorePath "/home/davi/.local/bin/*" # pip, pipx and Claude Code executables
IgnorePath "/home/davi/.local/lib"
IgnorePath "/home/davi/.local/share/CMakeTools/*"
IgnorePath "/home/davi/.local/share/man" # Man pages of pip packages
IgnorePath "/home/davi/.local/share/pipx/*"
IgnorePath "/home/davi/.local/share/qmlls/*"
IgnorePath "/home/davi/.local/share/uv"
IgnorePath "/home/davi/.local/share/virtualenv/*"
IgnorePath "/home/davi/.net/*"
IgnorePath "/home/davi/.npm/*"
IgnorePath "/home/davi/.rustup/*"
IgnorePath "/home/davi/go"

# Desktop
# -------
# Files written by the desktop, GTK, Qt and KDE libraries, and keys
IgnorePath "/home/davi/.config/QtProject.conf"
IgnorePath "/home/davi/.config/QtProject/*"
IgnorePath "/home/davi/.config/dconf/*"
IgnorePath "/home/davi/.config/fltk.org"
IgnorePath "/home/davi/.config/gtk-3.0/bookmarks"
IgnorePath "/home/davi/.config/menus/*"
IgnorePath "/home/davi/.config/pulse/cookie"
IgnorePath "/home/davi/.config/user-dirs.dirs"
IgnorePath "/home/davi/.config/user-dirs.locale"
IgnorePath "/home/davi/.gnupg/*"
IgnorePath "/home/davi/.local/share/applications/intent.cache"
IgnorePath "/home/davi/.local/share/applications/mimeinfo.cache"
IgnorePath "/home/davi/.local/share/applications/userapp-Zen-RNQH92.desktop"
IgnorePath "/home/davi/.local/share/gvfs-metadata"
IgnorePath "/home/davi/.local/share/kpeople/*"
IgnorePath "/home/davi/.local/share/kpeoplevcard/*"
IgnorePath "/home/davi/.local/share/mime/*"
IgnorePath "/home/davi/.local/share/recently-used.xbel"
IgnorePath "/home/davi/.local/share/user-places.xbel"
IgnorePath "/home/davi/.local/share/user-places.xbel.bak"
IgnorePath "/home/davi/.local/share/user-places.xbel.tbcache"
IgnorePath "/home/davi/.local/share/vulkan"
IgnorePath "/home/davi/.pki/*"
IgnorePath "/home/davi/.pulse-cookie"

# Applications
# ------------
# Data, state and files that the applications rewrite on their own

# Browsers
IgnorePath "/home/davi/.config/chromium/*"
IgnorePath "/home/davi/.mozilla/*"
IgnorePath "/home/davi/.zen/*"

# bluetui
IgnorePath "/home/davi/.local/share/bluetui/*"

# calcurse. Its data comes from the Obsidian diary, through calcurse-import-ics
IgnorePath "/home/davi/.config/calcurse/hooks"
IgnorePath "/home/davi/.config/calcurse/keys"
IgnorePath "/home/davi/.local/share/calcurse"
IgnorePath "/home/davi/.local/share/calendar"

# Galaxy Buds
IgnorePath "/home/davi/.local/share/GalaxyBudsClient"

# GIMP
IgnorePath "/home/davi/.config/GIMP"
IgnorePath "/home/davi/.local/share/gegl-0.4/plug-ins"

# git and GitHub CLI (hosts.yml has the login token)
IgnorePath "/home/davi/.config/gh/config.yml"
IgnorePath "/home/davi/.config/gh/hosts.yml"
IgnorePath "/home/davi/.config/git/ignore"

# htop
IgnorePath "/home/davi/.config/htop/htop_history"

# Hyprland
IgnorePath "/home/davi/.local/share/hyprland/*"

# iwd
IgnorePath "/home/davi/.local/share/iwctl"

# Jellyfin (.NET data protection keys, task state, defaults it rewrites, library data)
IgnorePath "/home/davi/.aspnet"
IgnorePath "/home/davi/.config/jellyfin/.jellyfin-config"
IgnorePath "/home/davi/.config/jellyfin/ScheduledTasks"
IgnorePath "/home/davi/.config/jellyfin/logging.default.json"
IgnorePath "/home/davi/.local/share/jellyfin"

# KDE Connect (pairing keys)
IgnorePath "/home/davi/.config/kdeconnect/*"

# LibreOffice
IgnorePath "/home/davi/.config/libreoffice/*"

# nchat. Only app.conf, ui.conf and usercolor.conf are tracked
IgnorePath "/home/davi/.config/nchat/color.conf"
IgnorePath "/home/davi/.config/nchat/debug.info"
IgnorePath "/home/davi/.config/nchat/emojis/*"
IgnorePath "/home/davi/.config/nchat/history/*"
IgnorePath "/home/davi/.config/nchat/key.conf"
IgnorePath "/home/davi/.config/nchat/log.txt*"
IgnorePath "/home/davi/.config/nchat/profiles/*"
IgnorePath "/home/davi/.config/nchat/version"

# Neovim
IgnorePath "/home/davi/.config/nvim/nvim.log"
IgnorePath "/home/davi/.config/nvim/spell/*.add.spl" # Compiled from the .add files
IgnorePath "/home/davi/.local/share/nvim-whatsapp/*"
IgnorePath "/home/davi/.local/share/nvim/*"

# Obsidian
IgnorePath "/home/davi/.config/obsidian/*"

# Prism Launcher and Steam
IgnorePath "/home/davi/.local/share/PrismLauncher/*"
IgnorePath "/home/davi/.local/share/Steam/*"
IgnorePath "/home/davi/.steam/*"
IgnorePath "/home/davi/.steampath"
IgnorePath "/home/davi/.steampid"

# Qalculate (qalculate-gtk.cfg keeps the calculation history)
IgnorePath "/home/davi/.config/qalculate/qalculate-gtk.cfg"
IgnorePath "/home/davi/.local/share/qalculate/*"

# SDDM
IgnorePath "/home/davi/.local/share/sddm/*"

# Subtitle Edit (empty folder left by a subtitle tool)
IgnorePath "/home/davi/.config/Subtitle\ Edit"

# torlink
IgnorePath "/home/davi/.local/share/torlink/*"

# Whisper models
IgnorePath "/home/davi/.local/share/whisper/*"

# zoxide
IgnorePath "/home/davi/.local/share/zoxide"

# Root
# ====

# Boot
# ----
# Written by grub-install, mkinitcpio, the kernel packages and Windows
IgnorePath "/boot/EFI/*"
IgnorePath "/boot/System\ Volume\ Information"
IgnorePath "/boot/amd-ucode.img"
IgnorePath "/boot/grub/fonts"
IgnorePath "/boot/grub/grub.cfg"
IgnorePath "/boot/grub/grubenv"
IgnorePath "/boot/grub/locale/*"
IgnorePath "/boot/grub/themes/minegrub/*"
IgnorePath "/boot/grub/themes/starfield/*"
IgnorePath "/boot/grub/x86_64-efi/*"
IgnorePath "/boot/initramfs-linux-fallback.img"
IgnorePath "/boot/initramfs-linux-lts-fallback.img"
IgnorePath "/boot/initramfs-linux-lts.img"
IgnorePath "/boot/initramfs-linux.img"
IgnorePath "/boot/vmlinuz-linux"
IgnorePath "/boot/vmlinuz-linux-lts"

# Set up during the Arch installation
# -----------------------------------
IgnorePath "/etc/fstab"
IgnorePath "/etc/hostname"
IgnorePath "/etc/locale.conf"
IgnorePath "/etc/locale.gen"
IgnorePath "/etc/localtime"
IgnorePath "/etc/mkinitcpio.d/*"
IgnorePath "/etc/pacman.d/*" # Mirror list and keyring
IgnorePath "/etc/sudoers"
IgnorePath "/etc/vconsole.conf"

# Users, groups and keys
# ----------------------
IgnorePath "/etc/ca-certificates/*"
IgnorePath "/etc/group"
IgnorePath "/etc/group-"
IgnorePath "/etc/gshadow"
IgnorePath "/etc/gshadow-"
IgnorePath "/etc/machine-id"
IgnorePath "/etc/passwd"
IgnorePath "/etc/passwd-"
IgnorePath "/etc/shadow"
IgnorePath "/etc/shadow-"
IgnorePath "/etc/shells"
IgnorePath "/etc/ssh/*"
IgnorePath "/etc/ssl/*"
IgnorePath "/etc/subgid"
IgnorePath "/etc/subgid-"
IgnorePath "/etc/subuid"
IgnorePath "/etc/subuid-"
IgnorePath "/etc/userdb"

# Generated files and caches
# --------------------------
IgnorePath "/etc/.pwd.lock"
IgnorePath "/etc/.updated"
IgnorePath "/etc/adjtime"
IgnorePath "/etc/fonts/*" # Links made by fontconfig
IgnorePath "/etc/ld.so.cache"
IgnorePath "/etc/os-release"
IgnorePath "/etc/resolv.conf"
IgnorePath "/etc/tpm2-tss/fapi-profiles/*"
IgnorePath "/usr/lib32/gconv/gconv-modules.cache"
IgnorePath "/usr/share/applications/intent.cache"
IgnorePath "/usr/share/applications/mimeinfo.cache"
IgnorePath "/usr/share/glib-2.0/*"
IgnorePath "/usr/share/icons/*"
IgnorePath "/usr/share/info/*"
IgnorePath "/usr/share/mime/*"
IgnorePath "/var/.updated"
IgnorePath "/var/db/*"

# Changed outside pacman
# ----------------------
# npm global packages, GHC package registry, DKMS modules, the default Java,
# and the minegrub theme (its update service rewrites its own files)
IgnorePath "/usr/bin/*"
IgnorePath "/usr/lib/*"
IgnorePath "/usr/share/grub/*"

# Services' data and state
# ------------------------
IgnorePath "/etc/audisp"
IgnorePath "/etc/audisp/*"
IgnorePath "/etc/audit/*"
IgnorePath "/etc/cni/*"
IgnorePath "/opt/containerd/*"
IgnorePath "/swap"
IgnorePath "/swap/*"
IgnorePath "/var/lib/bluetooth/*"
IgnorePath "/var/lib/containerd/*"
IgnorePath "/var/lib/dbus/*"
IgnorePath "/var/lib/dkms/*"
IgnorePath "/var/lib/docker/*"
IgnorePath "/var/lib/iwd/.known_network.freq"
IgnorePath "/var/lib/lastlog/*"
IgnorePath "/var/lib/libuuid"
IgnorePath "/var/lib/machines"
IgnorePath "/var/lib/os-prober/*"
IgnorePath "/var/lib/pacman/*"
IgnorePath "/var/lib/portables"
IgnorePath "/var/lib/private"
IgnorePath "/var/lib/sbctl/*"
IgnorePath "/var/lib/sddm/*"
IgnorePath "/var/lib/systemd/*"
IgnorePath "/var/lib/texmf/*"
IgnorePath "/var/lib/tpm2-tss/*"
IgnorePath "/var/lib/upower/*"
IgnorePath "/var/log/*"
IgnorePath "/var/tmp/*"
