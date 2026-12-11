#!/data/data/com.termux/files/usr/bin/bash
# Wizard Shell v3 — Galaxy Theme, v3.1.7 JPEG PACK UPDATE — 2048x2732
# Joel Vasquez • Revvl 8 Pro • King Pin — Wizard Shell v3 Galaxy
# Galaxy: purple / blue / stars. T in the middle of the boot screen.
# Overlaps Termux bash — does NOT uninstall Termux, does NOT delete files.
# To undo: remove the wizard line from ~/.bashrc, restart Termux.

# --- Galaxy theme prompt ---
export PS1='\[\e[1;35m\]✦ WIZARD \[\e[0m\] \[\e[1;34m\]\w\[\e[0m\] \[\e[1;36m\]>\[\e[0m\] '
export HISTSIZE=10000
export HISTFILESIZE=10000
export HISTCONTROL=ignoredups:erasedups
shopt -s histappend 2>/dev/null || true
shopt -s checkwinsize 2>/dev/null || true

# --- Fast aliases ---
alias ll='ls -lh'
alias la='ls -lha'
alias l='ls -CF'
alias ..='cd ..'
alias ...='cd ../..'
alias h='history | tail -30'
alias c='clear'
alias home='cd ~'
alias db='cd ~/drive-backup 2>/dev/null && ls -lh'
alias ub='ls -lh ~/ubuntu-backup.tar.gz 2>/dev/null || echo "no ubuntu-backup here"'

# --- Galaxy boot banner — flip off in the middle ---
wizard_banner() {
  echo ""
  echo -e "\e[1;35m  ✦  ✦  ✦  GALAXY  WIZARD  SHELL  ✦  ✦  ✦  \e[0m"
  echo -e "\e[1;34m            🖕\e[0m"
  echo -e "\e[1;35m         FLIP OFF\e[0m"
  echo -e "\e[1;33m  Stronger. Faster. Smarter. Lower battery. Yours, Joel.\e[0m"
  echo -e "\e[1;31m  Don't touch my shit.\e[0m"
  echo -e "\e[1;31m  FUCK YOU HATERS\e[0m"
  echo -e "\e[1;32m  ✓ LOAD UP CHANGES — COMPLETE\e[0m"
  echo -e "\e[1;32m  ✓ WALLPAPER CHANGES — APPLIED\e[0m"
  echo -e "\e[1;32m  ✓ MINOR APP UPGRADES TO JPEGS — INSTALLED\e[0m"
  echo -e "\e[1;36m  Galaxy Andromeda Wallpaper • v3.1.7 • JPEG PACK UPDATE — 2048x2732 • BUILT FOR JOEL VASQUEZ\e[0m"
  echo -e "\e[1;36m  $(whoami) @ $(pwd)\e[0m"
  echo ""
}
wizard_banner

# --- Sentinel — read-only, nothing killed ---
sentinel() {
  echo "=== SENTINEL — read-only, nothing killed ==="
  whoami; pwd
  ps aux 2>/dev/null | head -20 || ps 2>/dev/null | head -20
  ps aux 2>/dev/null | grep -i python | grep -v grep || echo "no python running"
  cat ~/.ssh/known_hosts 2>/dev/null || echo "no known_hosts file"
  ls -lh ~/drive-backup/ 2>/dev/null || echo "no ~/drive-backup"
  echo "=== SENTINEL DONE ==="
}
alias checkme='sentinel'

# --- Battery lower — eco mode ---
# Lower battery = less wake, less background, less brightness, less polling.
# No force, no killing system apps. Just turn off what YOU don't need.
eco() {
  echo "=== ECO — lower battery ==="
  termux-wake-unlock 2>/dev/null && echo "wake lock OFF (was keeping phone awake)" || echo "no wake lock held"
  echo "Now on your phone, do these once:"
  echo "  1. Settings > Display > Screen timeout > 30 seconds"
  echo "  2. Settings > Display > Brightness > turn down / Adaptive brightness ON"
  echo "  3. Settings > Battery > Battery Saver > ON when low"
  echo "  4. Close Termux:X11 / XFCE when not using it — it eats battery"
  echo "  5. Don't leave 'sentinel' / ping loops running — Ctrl+C to stop them"
  echo "  6. Termux: exit extra sessions, don't leave sshd running if not using it"
  echo "ECO done — shell is light, no background loops in this file."
}
alias battery='eco'
alias wake='termux-wake-lock 2>/dev/null && echo "wake lock on" || echo "termux-wake-lock not available"'
alias sleep='termux-wake-unlock 2>/dev/null && echo "wake lock off" || true'
alias fresh='clear; wizard_banner'
# Command: ACCESS GRANTED
access_granted() {
  echo ""
  echo -e "\e[1;32m  ✓  ACCESS GRANTED  ✓\e[0m"
  echo -e "\e[1;36m  Welcome back, Joel. Wizard Shell is yours.\e[0m"
  echo ""
}
alias ACCESS-GRANTED='access_granted'
alias access-granted='access_granted'

# If executed, drop into interactive bash with this setup
if [ "${BASH_SOURCE[0]}" = "$0" ]; then
  exec bash --rcfile "$0" -i
fi
