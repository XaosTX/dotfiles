# Unlock Bitwarden and save session key to GNOME Keyring
bwu() {
  local session
  session="$(bw unlock --raw)" || return 1
  printf '%s' "$session" | secret-tool store --label="Bitwarden CLI Session" service bitwarden account session
  export BW_SESSION="$session"
  echo "Bitwarden unlocked and session saved to keyring."
}

# Load existing session key from keyring into current shell
bwl() {
  local session
  session="$(secret-tool lookup service bitwarden account session 2>/dev/null)"
  if [ -n "$session" ]; then
    export BW_SESSION="$session"
  fi
}

# Lock vault and wipe session from keyring and shell
bwlock() {
  bw lock
  secret-tool clear service bitwarden account session 2>/dev/null
  unset BW_SESSION
}

# Auto-load into every new terminal if a session is stored
bwl
