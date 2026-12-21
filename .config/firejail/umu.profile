# Firejail profile for umu-run
# Description: Unified launcher for Windows games on Linux using Proton
# This file is overwritten after every install/update
# Persistent local customizations
include umu-run.local
# Persistent global definitions
include globals.local

noblacklist ${HOME}/.cache/umu
noblacklist ${HOME}/.cache/umu-protonfixes
noblacklist ${HOME}/.local/share/umu

mkdir ${HOME}/.cache/umu
mkdir ${HOME}/.cache/umu-protonfixes
mkdir ${HOME}/.local/share/umu
mkdir ${HOME}/Games
whitelist ${HOME}/.cache/umu
whitelist ${HOME}/.cache/umu-protonfixes
whitelist ${HOME}/.local/share/umu
whitelist ${HOME}/Games

dbus-system none
dbus-user none

# Redirect
include steam.profile
