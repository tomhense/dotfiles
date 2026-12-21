# Firejail profile for chatgpt
# Description: ChatGPT desktop application
# This file is overwritten after every install/update
quiet
# Persistent local customizations
include chatgpt.local
# Persistent global definitions
include globals.local

# Note: The bundled Codex stores its config in ${HOME}/.codex by default; this
# can be changed with the CODEX_HOME environment variable. If it is set, add
# the corresponding noblacklist/mkdir/whitelist entries to chatgpt.local (for
# example: ${HOME}/.config/codex for `CODEX_HOME="$XDG_CONFIG_HOME/codex"`).
noblacklist ${HOME}/.codex
noblacklist ${HOME}/.config/ChatGPT
noblacklist ${HOME}/.config/Codex

# Allows files commonly used by IDEs
include allow-common-devel.inc

include disable-common.inc
include disable-proc.inc
include disable-programs.inc
include disable-xdg.inc

# Add project directories to chatgpt.local to let Codex work on them, for
# example: `whitelist ${HOME}/Projects`.
mkdir ${HOME}/.codex
mkdir ${HOME}/.config/ChatGPT
mkdir ${HOME}/.config/Codex
whitelist ${DOWNLOADS}
whitelist ${HOME}/.codex
whitelist ${HOME}/.config/ChatGPT
whitelist ${HOME}/.config/Codex
whitelist ${HOME}/.config/git
whitelist ${HOME}/.gitconfig
include whitelist-common.inc
include whitelist-runuser-common.inc

# Allow the bundled Codex to use bubblewrap for its own sandbox.
allow-bwrap
caps.drop all
nodvd
noinput
nonewprivs
noprinters
noroot
notv
protocol unix,inet,inet6
# Needed by bubblewrap (see allow-bwrap above).
seccomp !chroot,!mount,!pivot_root,!umount2

private-cache
private-dev
private-tmp

dbus-user filter
dbus-user.talk org.freedesktop.Notifications
dbus-user.talk org.freedesktop.portal.Desktop
dbus-user.talk org.freedesktop.portal.Documents
dbus-user.talk org.freedesktop.secrets
dbus-system none
