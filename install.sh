#!/usr/bin/env bash
#
# Installs oh-my-deck on a Steam Deck, started by the downloaded
# oh-my-deck-install.desktop. No password, nothing outside the home folder.
# What is installed is signed, and Flatpak checks that, not this script.
#
# It is read from a pipe, so all of it is one function: half a download runs
# nothing. It says itself what went wrong and then ends well; only a download
# that failed is left for the .desktop file to report.
set -uo pipefail

main() {
URL="${OMD_INSTALL_URL:-https://pdrd.github.io/oh-my-deck-public}"
APP=de.skipnet.OhMyDeck
LOG="$(mktemp /tmp/oh-my-deck-install.XXXXXX)"
BAR=""

say()   { kdialog --title "oh-my-deck" "$@" 2>/dev/null; }
close() { [ -n "$BAR" ] && qdbus6 $BAR org.kde.kdialog.ProgressDialog.close >/dev/null 2>&1; BAR=""; }
fail()  { close; say --error "$1"; exit 0; }
trap 'close; rm -f "$LOG"' EXIT

# Its messages are read below.
export LC_ALL=C LANGUAGE=C
command -v flatpak >/dev/null || fail "This works on a Steam Deck in Desktop Mode."
curl -fsI --max-time 20 "$URL/oh-my-deck.flatpakref" >/dev/null 2>&1 \
    || fail "The download server cannot be reached. Check the Wi-Fi and try again."

if ! flatpak info --user "$APP" >/dev/null 2>&1; then
    # A second copy beside one for all users: two entries in the menu, and which
    # of them Game Mode starts would be anybody's guess.
    ! flatpak info --system "$APP" >/dev/null 2>&1 \
        || fail "oh-my-deck is installed already. Discover updates and removes it."
    FREE="$(df -Pk "$HOME" 2>/dev/null | awk 'NR == 2 { print $4 }')"
    [ "${FREE:-9999999}" -ge 3000000 ] \
        || fail "There is not enough free space. oh-my-deck needs about 3 GB while it installs."
fi

BAR="$(say --progressbar "Installing oh-my-deck. The first time this takes a few minutes, about 1 GB." 0)"
flatpak install --user -y --or-update --from "$URL/oh-my-deck.flatpakref" >"$LOG" 2>&1
flatpak info --user "$APP" >/dev/null 2>&1 \
    || fail "oh-my-deck could not be installed. $(grep -i '^error' "$LOG" | tail -n1)"
# A file leaves an app that is already there as it is.
flatpak update --user -y "$APP" >"$LOG" 2>&1 \
    || fail "oh-my-deck is installed, but could not be updated. $(grep -i '^error' "$LOG" | tail -n1)"
close

# What is missing when it starts it cannot see afterwards, and a launcher set up
# in the first run would seem to be gone.
mkdir -p "$HOME/.local/share/oh-my-deck/runners" "$HOME/.local/share/oh-my-deck/prefixes" \
         "$HOME/Games/oh-my-deck" "$HOME/.local/state/oh-my-deck/stores" || true

# The app's own guide takes over: Game Mode, launchers, done.
if say --yes-label "Start it" --no-label "Later" \
       --yesno "oh-my-deck is installed. Start it now? It helps you set up Game Mode."; then
    if command -v systemd-run >/dev/null; then
        systemd-run --user --collect flatpak run "$APP" >/dev/null 2>&1
    else
        setsid flatpak run "$APP" >/dev/null 2>&1 &
    fi
fi
exit 0
}
main </dev/null
