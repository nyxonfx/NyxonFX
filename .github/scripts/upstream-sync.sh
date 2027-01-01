#!/usr/bin/env bash
# Reports new upstream commits in one GitHub issue. Read-only on code:
# it never merges, pushes or opens a pull request.
#
# Env: GH_TOKEN (GITHUB_TOKEN), GITHUB_REPOSITORY, UPSTREAM_REPO (owner/name),
# optional OUR_BRANCH, GITHUB_STEP_SUMMARY, GITHUB_SERVER_URL.
set -euo pipefail

UPSTREAM_REPO="${UPSTREAM_REPO:?UPSTREAM_REPO is not set (owner/name of the upstream repository)}"
OUR_BRANCH="${OUR_BRANCH:-nyxonfx-redesign}"
REPO="${GITHUB_REPOSITORY:?GITHUB_REPOSITORY is not set}"
SERVER="${GITHUB_SERVER_URL:-https://github.com}"
TITLE="Upstream update available"
MARKER="upstream-sha"
MAX_LIST=200
# Paths or subjects that may touch the Firefox / Mozilla account, login or
# IP Protection code, which NyxonFX depends on most.
HOT='firefox|fxa|ipprotect|ip[-_]protect|ip protection|mozilla|guardian|auth|token|login|sign[-_ ]?in|account|oauth|session'

summary() { printf '%s\n' "$*" >> "${GITHUB_STEP_SUMMARY:-/dev/null}"; }

upstream_url="$SERVER/$UPSTREAM_REPO.git"
upstream_branch="$(git ls-remote --symref "$upstream_url" HEAD | awk '/^ref:/ {sub("refs/heads/", "", $2); print $2; exit}')"
upstream_branch="${upstream_branch:-main}"
echo "Upstream: $UPSTREAM_REPO ($upstream_branch)"

git remote remove upstream 2>/dev/null || true
git remote add upstream "$upstream_url"
git fetch --quiet --no-tags upstream "$upstream_branch"
git fetch --quiet --no-tags origin "$OUR_BRANCH"

up_ref="upstream/$upstream_branch"
our_ref="origin/$OUR_BRANCH"
up_sha="$(git rev-parse "$up_ref")"
count="$(git rev-list --count "$our_ref..$up_ref")"
echo "Upstream head $up_sha; $count commit(s) not in $OUR_BRANCH"

if [ "$count" -eq 0 ]; then
  summary "✅ $OUR_BRANCH has every commit of $UPSTREAM_REPO@$upstream_branch."
  exit 0
fi

if [ "$(gh api "repos/$REPO" --jq '.has_issues')" != "true" ]; then
  echo "::warning::Issues are turned off in $REPO; turn them on (Settings › General › Features) so this report can be filed."
  summary "⚠️ $count new upstream commit(s), but Issues are turned off in $REPO, so no issue was filed."
  exit 0
fi

existing="$(gh issue list --repo "$REPO" --state open --limit 50 \
  --search "\"$TITLE\" in:title" --json number,title,body \
  --jq "[.[] | select(.title == \"$TITLE\")][0] // empty")"
number=""; last_seen=""
if [ -n "$existing" ]; then
  number="$(jq -r '.number' <<<"$existing")"
  last_seen="$(jq -r '.body' <<<"$existing" | sed -n "s/.*<!-- $MARKER: \([0-9a-f]\{40\}\) -->.*/\1/p" | head -n1)"
fi

if [ -n "$number" ] && [ "$last_seen" = "$up_sha" ]; then
  echo "Issue #$number already reports $up_sha; nothing to do."
  summary "ℹ️ Issue #$number already lists upstream up to \`${up_sha:0:7}\`."
  exit 0
fi

body="$(mktemp)"
hot_list="$(mktemp)"
all_list="$(mktemp)"
hot=0
while IFS=$'\t' read -r sha date author subject; do
  files="$(git diff-tree --no-commit-id --name-only -r "$sha" | tr '\n' ' ')"
  short="${sha:0:7}"
  line="- [\`$short\`]($SERVER/$UPSTREAM_REPO/commit/$sha) $subject (${author}, ${date})"
  # Upstream's Android package path holds "firefoxvpn"; that name alone is not a hit.
  hits="$(tr ' ' '\n' <<<"$files" | awk -v re="$HOT" 'NF { g = $0; gsub("com/[a-z0-9_]+/firefoxvpn/", "", g); if (tolower(g) ~ re) print }')"
  if [ -n "$hits" ] || grep -qiE "$HOT" <<<"$subject"; then
    hot=$((hot + 1))
    # shellcheck disable=SC2016 # literal backticks for Markdown
    matched="$(head -n 5 <<<"$hits" | sed '/^$/d; s/.*/`&`/' | paste -sd ',' - | sed 's/,/, /g')"
    printf '%s\n' "$line${matched:+<br>&nbsp;&nbsp;↳ $matched}" >> "$hot_list"
    printf '%s\n' "- 🔥 ${line#- }" >> "$all_list"
  else
    printf '%s\n' "$line" >> "$all_list"
  fi
done < <(git log --no-merges --format='%H%x09%as%x09%an%x09%s' -n "$MAX_LIST" "$our_ref..$up_ref")

{
  echo "<!-- $MARKER: $up_sha -->"
  echo "[$UPSTREAM_REPO]($SERVER/$UPSTREAM_REPO) has **$count** commit(s) on \`$upstream_branch\` that \`$OUR_BRANCH\` does not have."
  echo
  echo "Upstream head: [\`${up_sha:0:7}\`]($SERVER/$UPSTREAM_REPO/commit/$up_sha) · [Compare]($SERVER/$UPSTREAM_REPO/compare/$(git merge-base "$our_ref" "$up_ref")...$up_sha)"
  echo
  echo "Nothing was merged or pushed. Review the commits and bring in what NyxonFX needs by hand."
  echo
  if [ "$hot" -gt 0 ]; then
    echo "### 🔥 Firefox / Mozilla account, login or IP Protection ($hot)"
    echo
    echo "These touch paths or subjects matching \`$HOT\`. Check them first: the Firefox 50 GB mode depends on this code."
    echo
    cat "$hot_list"
    echo
  fi
  echo "### All new commits"
  echo
  cat "$all_list"
  if [ "$count" -gt "$MAX_LIST" ]; then
    echo
    echo "…and more; the list shows the newest $MAX_LIST (merge commits left out)."
  fi
  echo
  echo "<sub>Updated $(date -u '+%Y-%m-%d %H:%M UTC') by the Upstream sync workflow.</sub>"
} > "$body"

if [ -n "$number" ]; then
  gh issue edit "$number" --repo "$REPO" --body-file "$body"
  gh issue comment "$number" --repo "$REPO" \
    --body "Upstream moved to \`${up_sha:0:7}\`: $count commit(s) behind, $hot touching Firefox / account code. The list above is updated."
  echo "Updated issue #$number"
  summary "🔄 Updated issue #$number: $count new upstream commit(s), $hot touching Firefox / account code."
else
  url="$(gh issue create --repo "$REPO" --title "$TITLE" --body-file "$body")"
  echo "Opened $url"
  summary "🆕 Opened $url: $count new upstream commit(s), $hot touching Firefox / account code."
fi
