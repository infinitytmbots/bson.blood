#!/usr/bin/env bash
# Moves this repository to the newest Blood once that no longer accepts the version in `toolchain`, step by step:
#   versions  Finds out whether there is something to do. If so, `pin` and `newest` go to $GITHUB_OUTPUT.
#   change    Changes the files, with PIN and NEWEST from the first step, and writes the changes to a patch.
#   check     Runs `blood check` everywhere.
#   propose   Opens a pull request with that patch, and starts the tests on it. TESTS says whether `check` worked:
#             success or failure. It runs in a job of its own, which never runs Blood or the code of a package.
# PROJECTS are the folders with a package.lock or a `toolchain`, and MENTIONS the other files that name the version.
set -euo pipefail

manifest=package.blood
if [[ -f workspace.blood ]]; then manifest=workspace.blood; fi
number='[0-9]+\.[0-9]+\.[0-9]+'
results="${RUNNER_TEMP:-/tmp}/update" # What the first job hands to the second.
notes="$results/rewrite.txt"
errors="$results/check.txt"
patch="$results/changes.patch"
export NO_COLOR=1

versions() {
    pin=$(sed -nE "s/^ *toolchain: \"($number)\".*/\1/p" "$manifest")
    newest=$(gh api repos/anomalyco/blood/releases/latest --jq .tag_name)
    newest=${newest#v}
    # Blood keeps the oldest version that a project may ask for in its own code.
    source="https://raw.githubusercontent.com/anomalyco/blood/v$newest/compiler/drive_core/toolchain/dispatch.blood"
    oldest=$(curl -fsSL --retry 3 --connect-timeout 10 --max-time 60 "$source" | sed -nE "s/^.*const OLDEST_CHECKOUT_PIN: str = \"($number)\".*/\1/p")
    for one in "$pin" "$newest" "$oldest"; do
        if [[ ! "$one" =~ ^$number$ ]]; then
            echo "::error::Can't read the versions: this repository '$pin', newest '$newest', oldest allowed '$oldest'. If Blood has moved the number, change $0."
            exit 1
        fi
    done
    echo "This repository asks for Blood $pin. The newest is $newest, which accepts $oldest and later."
    if [[ "$(printf '%s\n' "$pin" "$oldest" | sort -V | head -n 1)" == "$oldest" ]]; then exit 0; fi
    # Whoever closes one doesn't want to see it again. A fork can have a branch with this name, too.
    seen=$(gh pr list --repo "$GITHUB_REPOSITORY" --head "blood-$newest" --state all --json number,isCrossRepository \
        --jq '[.[] | select(.isCrossRepository | not)][0].number // empty')
    if [[ -n "$seen" ]]; then
        echo "Pull request $seen is about this already."
        exit 0
    fi
    printf 'pin=%s\nnewest=%s\n' "$pin" "$newest" >> "$GITHUB_OUTPUT"
}

change() {
    export PIN NEWEST BLOOD_TOOLCHAIN=local # Otherwise Blood looks for the old version.
    mkdir -p "$results"
    : > "$notes"
    for project in $PROJECTS; do
        (
            cd "$project"
            blood pkg update
            # What this can't change is for a person, and `blood check` finds most of it.
            blood rewrite --to "$NEWEST" --from "$PIN" --apply --allow-dirty 2>&1 | tee -a "$notes" || true
        )
    done
    for file in $MENTIONS $(git ls-files '*package.blood' workspace.blood); do
        perl -pi -e 's/(?<![\d.])\Q$ENV{PIN}\E(?!\d)/$ENV{NEWEST}/g' "$file"
    done
    for project in $PROJECTS; do
        # It fixes only some of what it finds, and nothing in code that doesn't compile. The tests show the rest.
        (cd "$project" && blood lint --fix) || true
    done
    if [[ -f .github/scripts/api_docs.py ]]; then python3 .github/scripts/api_docs.py; fi
    git diff --stat
    git diff --binary --no-renames > "$patch"
}

check() {
    : > "$errors"
    result=0
    for project in $PROJECTS; do
        (cd "$project" && blood check) 2>&1 | tee -a "$errors" || result=1
    done
    return "$result"
}

# The start of a file, as code.
quote() { printf '\n``````text\n%s\n``````\n' "$(head -c 20000 "$1")"; }

propose() {
    branch="blood-$NEWEST"
    title="Update Blood to $NEWEST"
    body="${RUNNER_TEMP:-/tmp}/body.md"
    git apply --index "$patch"
    # An update never does that, so something else has written the patch.
    if ! git diff --cached --quiet -- .github; then
        echo "::error::The patch changes files in .github."
        exit 1
    fi
    {
        echo "[Blood $NEWEST](https://github.com/anomalyco/blood/releases/tag/v$NEWEST) refuses to work in projects for $PIN, which this repository asks for."
        echo
        if [[ "$TESTS" == success ]]; then
            echo '`blood check` accepts the code. The tests run on this pull request: see the checks below.'
        else
            printf '> [!CAUTION]\n> `blood check` refuses the code. Fix that on this branch before merging.\n'
            quote "$errors"
        fi
        if [[ -s "$notes" ]]; then
            printf '\n<details><summary>What <code>blood rewrite</code> says</summary>\n'
            quote "$notes"
            printf '\n</details>\n'
        fi
        printf '\nBefore a release, read the release notes, change the version and add it to `CHANGELOG.md`.\n'
    } > "$body"
    git config user.name "github-actions[bot]"
    git config user.email "41898282+github-actions[bot]@users.noreply.github.com"
    git switch -qc "$branch"
    git commit -qm "$title"
    # Without a pull request, the branch can only be from a run that failed.
    git push -q --force origin "$branch"
    gh pr create --repo "$GITHUB_REPOSITORY" --base main --head "$branch" --title "$title" --body-file "$body"
    gh workflow run ci.yml --repo "$GITHUB_REPOSITORY" --ref "$branch"
}

case "${1:-}" in
    versions | change | check | propose) "$1" ;;
    *) echo "usage: $0 versions|change|check|propose" >&2; exit 2 ;;
esac
