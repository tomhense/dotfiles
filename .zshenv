# Set XDG variables (because some applications to not use proper fallbacks)
export XDG_DATA_HOME="$HOME/.local/share"
export XDG_CONFIG_HOME="$HOME/.config"
export XDG_STATE_HOME="$HOME/.local/state"
export XDG_CACHE_HOME="$HOME/.cache"
#export XDG_RUNTIME_DIR=

# Language options
export LANG=de_DE.UTF-8
export LC_MESSAGES=en_US.UTF-8

# McFly options
export MCFLY_RESULTS=1000
#export MCFLY_RESULTS_SORT=LAST_RUN
export MCFLY_DISABLE_MENU=FALSE
export MCFLY_FUZZY=true
export MCFLY_KEY_SCHEME=vim
export MCFLY_DELETE_WITHOUT_CONFIRM=true

# UV
export UV_NO_MANAGED_PYTHON=true

# Android
export ANDROID_HOME="$HOME/Android/Sdk"

# Path
export PATH="$HOME/.local/bin:$HOME/scripts:$HOME/.local/share/cargo/bin:$HOME/.local/share/go/bin:/opt/cuda/bin:$PATH"

# Java options
export JAVA_HOME='/usr/lib/jvm/default'
# WARNING: I have observed the _JAVA_OPTIONS variable causing some very weird crashes while
# building some gradle libraries and it generally seems to be unsupported. When you need to use it, consider
# setting it only for a particular program (e.g. put it into the .desktop file of the program).
#export _JAVA_OPTIONS=" -Djava.util.prefs.userRoot='$XDG_CONFIG_HOME/java -Dawt.useSystemAAFontSettings=on"

# Firefox
export MOZ_ENABLE_WAYLAND=1

# Plasma options
#export KWIN_DRM_DISABLE_TRIPLE_BUFFERING=1
#export GDK_DPI_SCALE=1.25
export GTK_USE_PORTAL=1 # Needs xdg-portal-kde package to work
#export __GL_MaxFramesAllowed=1 # Fix tearing
#export QT_AUTO_SCREEN_SCALE_FACTOR=1 # Fix sizing problems

# Because Libreoffice looks shit in high dpi currently without this
#export SAL_USE_VCLPLUGIN=gtk3

# Expermimental Qt highdpi options (>=Qt 6.4)
#export QT_WIDGETS_HIGHDPI_DOWNSCALE=1
#export QT_WIDGETS_RHI=1

# Electron
export ELECTRON_OZONE_PLATFORM_HINT=auto # Enable wayland (auto, wayland)

# Editor
export VISUAL=nvim
export EDITOR=nvim

# User nvim as the man pager
export MANPAGER='nvim +Man\!'

# Use delta as pager
export PAGER='delta'

# Journalctl better less
export SYSTEMD_LESS='FRXMK'

# Other
export MOZ_PLUGIN_PATH="/usr/lib/mozilla/plugins"
export SSH_AUTH_SOCK=~/.ssh/ssh-agent.sock
export WLR_NO_HARDWARE_CURSORS=1

# KDE
# Wayland session restore https://bugs.kde.org/show_bug.cgi?id=15329
export QT_WAYLAND_ENABLE_XX_SESSION_MANAGER=1
export KWIN_WAYLAND_SUPPORT_XX_SESSION_MANAGER=1

# Force XDG conventions
export WGETRC="${XDG_CONFIG_HOME:-$HOME/.config}/wgetrc"
export WINEPREFIX="${XDG_DATA_HOME:-$HOME/.local/share}/wineprefixes/default"
export VSCODE_PORTABLE="${XDG_DATA_HOME:-$HOME/.local/share}/vscode"
#export XAUTHORITY="${XDG_RUNTIME_DIR}/Xauthority"
export GTK2_RC_FILES="${XDG_CONFIG_HOME:-$HOME/.config}/gtkrc-2.0"
export GRADLE_USER_HOME="${XDG_DATA_HOME:-$HOME/.local/share}/gradle"
export CUDA_CACHE_PATH="${XDG_CACHE_HOME:-$HOME/.cache}/nv"
export CARGO_HOME="${XDG_DATA_HOME:-$HOME/.local/share}/cargo"
#export NPM_CONFIG_USERCONFIG="${XDG_CONFIG_HOME:-$HOME/.config}/npm/npmrc"
export TEXMFHOME="${XDG_DATA_HOME:-$HOME/.local/share}/texmf"
export TEXMFVAR="${XDG_CACHE_HOME:-$HOME/.cache}/texlive/texmf-var"
export TEXMFCONFIG="${XDG_CONFIG_HOME:-$HOME/.config}/texlive/texmf-config"
export DOCKER_CONFIG="${XDG_CONFIG_HOME:-$HOME/.config}/docker"
export GOPATH="${XDG_DATA_HOME:-$HOME/.local/share}/go"
export GOMODCACHE="${XDG_CACHE_HOME:-$HOME/.cache}/go/mod"
export DVDCSS_CACHE="${XDG_DATA_HOME:-$HOME/.local/share}/dvdcss"
export PARALLEL_HOME="${XDG_CONFIG_HOME:-$HOME/.config}/parallel"
export CODEX_HOME="$XDG_CONFIG_HOME"/codex
export KDEHOME="${XDG_CONFIG_HOME:-$HOME/.config}/kde"

# Steam
export PROTON_ENABLE_WAYLAND=1

# Claude
export CLAUDE_CONFIG_DIR="${XDG_DATA_HOME:-$HOME/.local/share}/claude"
