#!/bin/bash
# uninstall-menubar-apps.sh — remove my macOS menu bar apps and their login items.
#
#   All five, keeping their settings:
#     curl -fsSL https://raw.githubusercontent.com/baldwinsung/baldwinsung/main/uninstall-menubar-apps.sh | bash
#   Only some, after "bash -s --":
#     ... | bash -s -- proxy storage
#   Options:
#     --dry-run    show what would be removed, change nothing
#     --purge      also remove settings, saved window layouts, caches and permissions
#
# Apps: proxy windowlayout toner security storage, also under their earlier
# names. Runs each app's own uninstall.sh from its repo. Behind a proxy,
# export https_proxy first.
set -uo pipefail

ALL="proxy windowlayout toner security storage"
APPS="" OPTS="" DRY=0
for a in "$@"; do
    case "$a" in
        proxy|windowlayout|toner|security|storage) APPS="$APPS $a" ;;
        --purge) OPTS="$OPTS --purge" ;;
        -n|--dry-run) OPTS="$OPTS --dry-run"; DRY=1 ;;
        *) echo "usage: uninstall-menubar-apps.sh [--dry-run] [--purge] [$ALL]" >&2; exit 2 ;;
    esac
done
APPS="${APPS:-$ALL}"

[ "$(uname -s)" = Darwin ] || { echo "macOS only" >&2; exit 1; }
[ "$(id -u)" -ne 0 ] || { echo "Run this as yourself, not with sudo." >&2; exit 1; }

TMP="$(mktemp -d)"
trap 'rm -rf "$TMP"' EXIT
# Download every script first, so a network problem stops before any change.
for a in $APPS; do
    u="https://raw.githubusercontent.com/baldwinsung/$a-menubar/main/uninstall.sh"
    curl -fsSL --max-time 60 -o "$TMP/$a.sh" "$u" || { echo "❌ Could not download $u. Nothing was removed." >&2; exit 1; }
done

FAILED=""
for a in $APPS; do
    echo
    echo "== $a-menubar"
    bash "$TMP/$a.sh" $OPTS </dev/null || FAILED="$FAILED $a"
done

echo
if [ -n "$FAILED" ]; then echo "❌ Failed:$FAILED (see above)" >&2; exit 1; fi
if [ "$DRY" = 1 ]; then echo "✅ Dry run: nothing was changed."; else echo "✅ Removed: $(echo $APPS)"; fi
