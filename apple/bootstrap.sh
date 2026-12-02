#!/bin/bash
# Gratis Apple bootstrap.
#
# Run once on the Mac. It creates the Gratis Apple app repo from upstream
# Swiftfin, adds the Gratis instructions and pushes to the empty GitHub repo.
#
# It refuses to run if the target folder exists or the GitHub repo already
# has commits, so it can never overwrite work.
#
# Settings, all optional:
#   GRATIS_WORKDIR        where to create the clone   (default ~/Developer/gratis-apple)
#   GRATIS_APPLE_REMOTE   the empty Gratis repo URL   (default the tvOS repo)
#   GRATIS_BASE_TAG       upstream release to fork    (default 1.7.1)
#   GRATIS_TEAM_ID        Apple Team ID, written to the ignored xcconfig
#   GRATIS_NO_PUSH=1      do everything except push
#   GRATIS_TEST=1         skip the Mac only checks, for testing the git steps

set -euo pipefail

UPSTREAM_URL="${GRATIS_UPSTREAM_URL:-https://github.com/jellyfin/Swiftfin.git}"
ORIGIN_URL="${GRATIS_APPLE_REMOTE:-https://github.com/daylinrockgto/gratis-app-tvOS.git}"
BASE_TAG="${GRATIS_BASE_TAG:-1.7.1}"
TARGET="${GRATIS_WORKDIR:-$HOME/Developer/gratis-apple}"
BUNDLE_ID="com.daylinrockwood.gratis"
HERE="$(cd "$(dirname "$0")" && pwd)"
OVERLAY="$HERE/overlay"
TEST="${GRATIS_TEST:-0}"

say()  { printf '\n== %s\n' "$*"; }
fail() { printf '\nSTOP. %s\n' "$*" >&2; exit 1; }

say "Checking this machine"
[ -d "$OVERLAY" ] || fail "Overlay folder not found at $OVERLAY."
command -v git >/dev/null || fail "git is not installed."

if [ "$TEST" != "1" ]; then
  [ "$(uname -s)" = "Darwin" ] || fail "This must run on a Mac."
  command -v xcodebuild >/dev/null || fail "Xcode is not installed. See docs/APPLE-SETUP.md."
  XCODE_LINE="$(xcodebuild -version 2>/dev/null | head -1 || true)"
  case "$XCODE_LINE" in
    "Xcode "*) echo "Found $XCODE_LINE" ;;
    *) fail "xcodebuild is not pointing at Xcode. Run: sudo xcode-select -s /Applications/Xcode.app" ;;
  esac
  XCODE_MAJOR="$(echo "$XCODE_LINE" | sed -E 's/^Xcode ([0-9]+).*/\1/')"
  [ "$XCODE_MAJOR" -ge 27 ] || fail "Xcode 27.1 or newer is needed. Found $XCODE_LINE."
  command -v brew >/dev/null || fail "Homebrew is not installed."
  command -v gh >/dev/null || fail "GitHub CLI is not installed. Run: brew install gh"
  gh auth status >/dev/null 2>&1 || fail "GitHub CLI is not signed in. Run: gh auth login -s workflow"
  if ! gh auth status 2>&1 | grep -q "workflow"; then
    fail "The GitHub sign in lacks the workflow scope. Run: gh auth refresh -s workflow"
  fi
fi

say "Checking the target"
[ -e "$TARGET" ] && fail "$TARGET already exists. Nothing was changed."
REMOTE_REFS="$(git ls-remote "$ORIGIN_URL" 2>/dev/null || fail "Cannot reach $ORIGIN_URL.")"
[ -z "$REMOTE_REFS" ] || fail "$ORIGIN_URL already has commits. Nothing was changed."

say "Cloning upstream Swiftfin"
mkdir -p "$(dirname "$TARGET")"
git clone "$UPSTREAM_URL" "$TARGET"
cd "$TARGET"
git rev-parse -q --verify "refs/tags/$BASE_TAG" >/dev/null || fail "Upstream has no tag $BASE_TAG."

say "Setting remotes and the main branch"
git remote rename origin upstream
git remote set-url --push upstream DISABLED
git remote add origin "$ORIGIN_URL"
git checkout -q -B main "refs/tags/$BASE_TAG"
BASE_COMMIT="$(git rev-parse --short=12 HEAD)"

say "Adding the Gratis files"
for f in CLAUDE.md GRATIS.md CLAUDE.local.md.example; do
  [ -e "$f" ] && fail "Upstream already has $f. Review by hand."
  cp "$OVERLAY/$f" "$f"
done
FORK_DATE="$(date +%Y-%m-%d)"
sed -i.bak \
  -e "s/__BASE_TAG__/$BASE_TAG/" \
  -e "s/__BASE_COMMIT__/$BASE_COMMIT/" \
  -e "s/__FORK_DATE__/$FORK_DATE/" GRATIS.md
rm -f GRATIS.md.bak

grep -qx "CLAUDE.local.md" .gitignore || printf '\n# Gratis local values\nCLAUDE.local.md\n' >> .gitignore
git check-ignore -q XcodeConfig/DevelopmentTeam.xcconfig \
  || fail "DevelopmentTeam.xcconfig is not ignored by git. Stopping before anything private is written."

cp CLAUDE.local.md.example CLAUDE.local.md
TEAM_ID="${GRATIS_TEAM_ID:-}"
{
  echo "DEVELOPMENT_TEAM = $TEAM_ID"
  echo "PRODUCT_BUNDLE_IDENTIFIER = $BUNDLE_ID"
} > XcodeConfig/DevelopmentTeam.xcconfig

git add CLAUDE.md GRATIS.md CLAUDE.local.md.example .gitignore
if git diff --cached --name-only | grep -q -E 'CLAUDE\.local\.md$|DevelopmentTeam\.xcconfig$'; then
  fail "A private file was staged. Stopping."
fi
git -c user.name="${GIT_AUTHOR_NAME:-$(git config user.name || echo Gratis)}" \
    -c user.email="${GIT_AUTHOR_EMAIL:-$(git config user.email || echo gratis@localhost)}" \
    commit -q -m "Gratis: add Claude Code instructions and the fork ledger

Base release $BASE_TAG ($BASE_COMMIT) of jellyfin/Swiftfin."

if [ "$TEST" != "1" ]; then
  say "Installing build tools"
  brew bundle --file Brewfile

  say "Turning off GitHub Actions on the Gratis repo"
  SLUG="$(echo "$ORIGIN_URL" | sed -E 's#^https://github.com/##; s#\.git$##')"
  gh api --method PUT "repos/$SLUG/actions/permissions" -F enabled=false >/dev/null \
    || echo "Could not turn Actions off. Do it in the repo settings before pushing more work."
fi

if [ "${GRATIS_NO_PUSH:-0}" = "1" ]; then
  say "Skipping the push because GRATIS_NO_PUSH is set"
else
  say "Pushing main and the base tag"
  git push -u origin main
  git push origin "refs/tags/$BASE_TAG"
fi

say "Done"
cat <<DONE
The Gratis Apple app is at $TARGET

Next
  1. Put the Team ID in XcodeConfig/DevelopmentTeam.xcconfig if it is blank.
  2. Fill in CLAUDE.local.md.
  3. cd "$TARGET" && claude
  4. Ask Claude Code to do milestone M1 from the hub roadmap.
DONE
