# Firejail profile for chatgpt
# Description: ChatGPT desktop application
# This file is overwritten after every install/update
quiet
# Persistent local customizations
include chatgpt.local
# Persistent global definitions
include globals.local

noblacklist ${DOCUMENTS}
noblacklist ${HOME}/.config/ChatGPT
noblacklist ${HOME}/.config/Codex
noblacklist ${HOME}/.config/codex
noblacklist ${HOME}/.config/nvim
noblacklist ${HOME}/.gitconfig
noblacklist ${HOME}/.local/share/cargo
noblacklist ${HOME}/.local/share/gradle
noblacklist ${HOME}/.local/share/uv
noblacklist ${HOME}/Android

include disable-common.inc
include disable-proc.inc
include disable-programs.inc
include disable-xdg.inc

mkdir ${HOME}/.config/Codex
mkdir ${HOME}/.config/codex

whitelist ${DOCUMENTS}
whitelist ${DOWNLOADS}
whitelist ${HOME}/.ansible
whitelist ${HOME}/.config/ChatGPT
whitelist ${HOME}/.config/Codex
whitelist ${HOME}/.config/codex
whitelist ${HOME}/.config/nvim
whitelist ${HOME}/.gitconfig
whitelist ${HOME}/.local/share/cargo
whitelist ${HOME}/.local/share/gradle
whitelist ${HOME}/.local/share/uv
whitelist ${HOME}/Android
include whitelist-common.inc
include whitelist-runuser-common.inc

# Allow the bundled Codex to use bubblewrap for its own sandbox.
allow-bwrap
caps.drop all
hostname chatgpt-sandbox
noinput
nonewprivs
noprinters
noroot
protocol unix,inet,inet6
seccomp !chroot,!mount,!pivot_root,!umount2

private-cache
private-tmp

dbus-user filter
dbus-user.talk org.freedesktop.Notifications
dbus-user.talk org.freedesktop.portal.Desktop
dbus-user.talk org.freedesktop.portal.Documents
dbus-user.talk org.freedesktop.secrets
dbus-system none

read-only ${HOME}/.gitconfig
