#!/usr/bin/env bash

# SOCKET="unix:/tmp/kitty"

# Read first key after ctrl+s
# Timeout value examples:
#   -t 0.5   # faster/snappier
#   -t 1     # balanced (recommended)
#   -t 2     # more forgiving
read -rsn1 -t 1 key || exit

case "$key" in
  # ───────────────
  # Core actions
  # ───────────────

    "|")
        kitten @ launch \
        --type=window \
        --location=vsplit \
        --cwd=current \
        --add-to-session . \
        >/dev/null 2>&1
    ;;

    "-")
        kitten @ launch \
        --type=window \
        --location=hsplit \
        --cwd=current \
        --add-to-session . \
        >/dev/null 2>&1
    ;;

    "s")
        kitten @ action goto_session ~/.config/kitty/sessions
    ;;

  # ───────────────
  # Direct session shortcuts
  # ───────────────

  "d")
    kitten @ action goto_session ~/.config/kitty/sessions/dotfiles.kitty-session
    ;;

  "h")
    kitten @ action goto_session ~/.config/kitty/sessions/home.kitty-session
    ;;

  "n")
    kitten @ action goto_session ~/.config/kitty/sessions/notes.kitty-session
    ;;

  # ───────────────
  # Nested: GitHub sessions
  # ctrl+s → g → p / w
  # ───────────────

  "g")
    read -rsn1 -t 1 subkey || exit
    case "$subkey" in
      "p")
        kitten @ action goto_session ~/.config/kitty/sessions/github-personal.kitty-session
        ;;
      "w")
        kitten @ action goto_session ~/.config/kitty/sessions/github-fait.kitty-session
        ;;
    esac
    ;;

  # ───────────────
  # Nested: filePro sessions
  # ctrl+s → f → 4 / 6
  # ───────────────

  "f")
    read -rsn1 -t 1 subkey || exit
    case "$subkey" in
      "4")
        kitten @ action goto_session ~/.config/kitty/sessions/filepro.kitty-session
        ;;
      "6")
        kitten @ action goto_session ~/.config/kitty/sessions/filepro_6.kitty-session
        ;;
    esac
    ;;

esac
