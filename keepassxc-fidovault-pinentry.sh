#!/bin/sh
xdg_state_home=${XDG_STATE_HOME:-${HOME}/.local/state}
vault_dir=$xdg_state_home/fidovault

vault=$vault_dir/keepass.ini
keepassxc_db=$HOME/Sync/Hasła.kdbx

pkill --exact keepassxc
fidovault-pinentry-gnome3 --vault "$vault" | keepassxc --pw-stdin --minimized "$keepassxc_db"
