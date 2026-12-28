#!/bin/bash
# install-menubar-apps.sh — install or upgrade my macOS menu bar apps.
#
#   All five:
#     curl -fsSL https://raw.githubusercontent.com/baldwinsung/baldwinsung/main/install-menubar-apps.sh | bash
#   Only some, after "bash -s --":
#     ... | bash -s -- proxy storage
#   Options:
#     --no-login   don't touch Open at Login (default: turn it on)
#
# Apps: proxy windowlayout toner security storage. Runs each app's own
# install.sh from its repo. Behind a proxy, export https_proxy first.
set -uo pipefail

ALL="proxy windowlayout toner security storage"
APPS="" OPTS=""
for a in "$@"; do
    case "$a" in
        proxy|windowlayout|toner|security|storage) APPS="$APPS $a" ;;
        --no-login) OPTS="--no-login" ;;
        *) echo "usage: install-menubar-apps.sh [--no-login] [$ALL]" >&2; exit 2 ;;
    esac
done
APPS="${APPS:-$ALL}"

[ "$(uname -s)" = Darwin ] || { echo "macOS only" >&2; exit 1; }
[ "$(id -u)" -ne 0 ] || { echo "Run this as yourself, not with sudo." >&2; exit 1; }

TMP="$(mktemp -d)"
trap 'rm -rf "$TMP"' EXIT
# Download every script first, so a network problem stops before any change.
for a in $APPS; do
    u="https://raw.githubusercontent.com/baldwinsung/$a-menubar/main/install.sh"
    curl -fsSL --max-time 60 -o "$TMP/$a.sh" "$u" || { echo "❌ Could not download $u. Nothing was changed." >&2; exit 1; }
done

FAILED=""
for a in $APPS; do
    echo
    echo "== $a-menubar"
    bash "$TMP/$a.sh" $OPTS </dev/null || FAILED="$FAILED $a"
done

echo
if [ -n "$FAILED" ]; then echo "❌ Failed:$FAILED (see above)" >&2; exit 1; fi
echo "✅ Installed: $(echo $APPS)"
