#!/bin/sh
# Install claude-prefs into ~/.claude (or $CLAUDE_CONFIG_DIR). Run with --help for usage.
#
# The script copies files and adds one import line to CLAUDE.md. It never touches
# settings.json, hooks or credentials. It records the hash of every file it installs, so it
# can tell its own files from yours: a file that it did not install, or that you edited
# after the install, is skipped and reported.

set -eu
LC_ALL=C
export LC_ALL

usage() {
    cat <<'EOF'
Usage: ./install.sh [--dry-run] [--only PARTS] [--uninstall]

  --dry-run      Show what would change, with a diff for each update. Write nothing.
  --only PARTS   Comma-separated list from: core, rules, agents, skills. Default: all.
  --uninstall    Remove everything this script installed. Files you edited are
                 kept. Cannot be combined with --only.

Exit status: 0 on success, 1 when a file was skipped, 2 on a usage or setup error.
EOF
}

die() {
    printf 'claude-prefs: %s\n' "$1" >&2
    exit 2
}

DRY=0
REMOVE=0
ONLY=0
PARTS="core,rules,agents,skills"
while [ $# -gt 0 ]; do
    case "$1" in
        --dry-run) DRY=1 ;;
        --uninstall) REMOVE=1 ;;
        --only) [ $# -ge 2 ] || die "--only needs a list"; PARTS=$2; ONLY=1; shift ;;
        -h|--help) usage; exit 0 ;;
        *) usage >&2; exit 2 ;;
    esac
    shift
done
[ "$REMOVE$ONLY" != 11 ] || die "--uninstall removes every part; drop --only"
PARTS=$(printf '%s' "$PARTS" | tr -d ' ')
[ -n "$PARTS" ] || die "--only needs a list"
for part in $(printf '%s' "$PARTS" | tr ',' ' '); do
    case "$part" in
        core|rules|agents|skills) ;;
        *) die "unknown part: $part" ;;
    esac
done

command -v git >/dev/null 2>&1 || die "git is required"
SRC=$(cd "$(dirname "$0")" && pwd)
TARGET=${CLAUDE_CONFIG_DIR:-$HOME/.claude}
STATE=$TARGET/claude-prefs/.installed
PARTIAL=$TARGET/claude-prefs/.partial
MEMORY=$TARGET/CLAUDE.md
BACKUP=$TARGET/CLAUDE.md.before-claude-prefs
IMPORT='@claude-prefs/CLAUDE.md'
[ ! -f "$TARGET/tools/public/manifest.toml" ] ||
    die "$TARGET is the folder that claude-prefs is exported from; nothing to install"

WORK=$(mktemp -d "${TMPDIR:-/tmp}/claude-prefs.XXXXXX")
trap 'rm -f "$WORK"/*; rmdir "$WORK"' EXIT
trap 'exit 130' HUP INT TERM
: >"$WORK/old"
[ ! -f "$STATE" ] || cp "$STATE" "$WORK/old"
: >"$WORK/new"
SKIPPED=0

has_part() {
    case ",$PARTS," in *",$1,"*) return 0 ;; *) return 1 ;; esac
}

hash_of() {
    git hash-object --no-filters "$1"
}

# State lines: "file HASH PATH", "dir - PATH", "memory created -". Paths have no spaces.
# Each line also goes to the state file at once, so that an interrupted install can be
# repeated or removed. The last step replaces the state file with the new lines.
record() {
    printf '%s\n' "$1 $2 $3" >>"$WORK/new"
    [ "$DRY" = 1 ] || printf '%s\n' "$1 $2 $3" >>"$STATE"
}

# The hash that the last install recorded for a path.
recorded() {
    awk -v path="$1" '$1 == "file" && $3 == path { sum = $2 } END { print sum }' \
        "$WORK/old"
}

# True when an install, finished or not, recorded this hash for the path.
was_installed() {
    grep -qxF "file $2 $1" "$WORK/old"
}

part_of() {
    case "$1" in
        claude-prefs/*) echo core ;;
        rules/*) echo rules ;;
        agents/*) echo agents ;;
        *) echo skills ;;
    esac
}

say() {
    printf '  %-9s %s\n' "$1" "$2"
}

skip() {
    say "SKIPPED" "$1 ($2)"
    SKIPPED=$((SKIPPED + 1))
}

# Create a folder and its missing parents, and record each one for the uninstall.
make_dir() {
    [ ! -d "$TARGET/$1" ] || return 0
    case "$1" in */*) make_dir "${1%/*}" ;; esac
    mkdir -p "$TARGET/$1"
    record dir - "$1"
}

# Print "SOURCE DESTINATION" for every file in the selected parts.
wanted() {
    if has_part core; then
        echo "CLAUDE.md claude-prefs/CLAUDE.md"
        for path in modules/*.md; do echo "$path claude-prefs/${path#modules/}"; done
    fi
    if has_part rules; then
        for path in rules/*.md; do echo "$path rules/claude-prefs/${path#rules/}"; done
    fi
    if has_part agents; then
        for path in agents/*.md; do echo "$path agents/claude-prefs/${path#agents/}"; done
    fi
    if has_part skills; then
        find skills -type f ! -name '.*' | sort | while read -r path; do
            echo "$path $path"
        done
    fi
}

# True when the skill folder exists and nothing in it came from this script.
foreign_skill() {
    case "$1" in skills/*) ;; *) return 1 ;; esac
    folder=${1#skills/}
    folder=skills/${folder%%/*}
    [ -d "$TARGET/$folder" ] || return 1
    ! awk -v folder="$folder/" \
        '$1 == "file" && index($3, folder) == 1 { found = 1 } END { exit !found }' \
        "$WORK/old" || return 1
    # A folder that this run created is ours.
    ! grep -qxF "dir - $folder" "$WORK/new"
}

install_file() {
    from=$SRC/$1
    to=$TARGET/$2
    old=$(recorded "$2")
    if foreign_skill "$2"; then
        skip "$2" "a skill with this name already exists"
        return 0
    fi
    fresh=$(hash_of "$from")
    if [ -e "$to" ]; then
        current=$(hash_of "$to")
        if [ -z "$old" ]; then
            skip "$2" "not installed by claude-prefs"
            return 0
        fi
        if [ "$current" != "$fresh" ] && ! was_installed "$2" "$current"; then
            skip "$2" "edited since the install"
            record file "$old" "$2"
            return 0
        fi
        record file "$fresh" "$2"
        [ "$current" != "$fresh" ] || return 0
        say "update" "$2"
        [ "$DRY" = 0 ] || { diff -u "$to" "$from" || true; return 0; }
    else
        say "add" "$2"
        [ "$DRY" = 0 ] || return 0
        make_dir "${2%/*}"
        record file "$fresh" "$2"
    fi
    # Copy, then rename: an interrupted copy never leaves half a file in place.
    cp "$from" "$PARTIAL"
    mv -f "$PARTIAL" "$to"
}

# Remove one recorded file if it is unchanged. Keep it and report it otherwise.
remove_file() {
    [ -e "$TARGET/$1" ] || return 0
    if ! was_installed "$1" "$(hash_of "$TARGET/$1")"; then
        skip "$1" "edited since the install, kept"
        return 0
    fi
    say "remove" "$1"
    [ "$DRY" = 1 ] || rm "$TARGET/$1"
}

add_import() {
    if [ -f "$MEMORY" ] && grep -qxF "$IMPORT" "$MEMORY"; then
        return 0
    fi
    say "import" "CLAUDE.md gets the line $IMPORT"
    [ "$DRY" = 0 ] || return 0
    if [ -f "$MEMORY" ]; then
        [ -f "$BACKUP" ] || cp "$MEMORY" "$BACKUP"
        # Add a missing final newline, so that the import gets its own line.
        [ -z "$(tail -c 1 "$MEMORY")" ] || echo >>"$MEMORY"
    else
        record memory created -
    fi
    echo "$IMPORT" >>"$MEMORY"
}

remove_import() {
    [ -f "$MEMORY" ] && grep -qxF "$IMPORT" "$MEMORY" || return 0
    say "import" "CLAUDE.md loses the line $IMPORT"
    [ "$DRY" = 0 ] || return 0
    # -a: a byte that is not valid text must not make grep cut the file short. Status 1
    # means that no other line is left.
    grep -avxF "$IMPORT" "$MEMORY" >"$WORK/memory" || [ $? -eq 1 ] ||
        die "cannot read $MEMORY"
    if [ -f "$BACKUP" ] && [ "$(cat "$BACKUP")" = "$(cat "$WORK/memory")" ]; then
        cat "$BACKUP" >"$MEMORY"
        rm "$BACKUP"
    elif [ ! -s "$WORK/memory" ] && grep -q '^memory created' "$WORK/old"; then
        rm "$MEMORY"
    else
        cat "$WORK/memory" >"$MEMORY"
        [ ! -f "$BACKUP" ] || echo "  CLAUDE.md changed since the install. Backup: $BACKUP"
    fi
}

if [ "$REMOVE" = 1 ]; then
    [ -s "$WORK/old" ] || die "nothing installed in $TARGET"
    echo "Uninstalling claude-prefs from $TARGET"
    grep '^file ' "$WORK/old" >"$WORK/files" || true
    while read -r _ _ path; do echo "$path"; done <"$WORK/files" | sort -u >"$WORK/paths"
    while read -r path; do remove_file "$path"; done <"$WORK/paths"
    remove_import
    if [ "$DRY" = 0 ]; then
        rm -f "$STATE" "$PARTIAL"
        # Deepest folders first. A folder that holds anything else stays.
        awk '$1 == "dir" { print length($3), $3 }' "$WORK/old" | sort -rn |
            while read -r _ path; do rmdir "$TARGET/$path" 2>/dev/null || true; done
    fi
else
    echo "Installing claude-prefs ($PARTS) into $TARGET"
    cd "$SRC"
    [ "$DRY" = 1 ] || mkdir -p "$TARGET"
    grep -v '^file ' "$WORK/old" >>"$WORK/new" || true
    wanted >"$WORK/wanted"
    [ "$DRY" = 1 ] || make_dir claude-prefs
    while read -r from to; do install_file "$from" "$to"; done <"$WORK/wanted"
    # Recorded files that this version does not hold: drop them, unless their part was not
    # selected in this run.
    grep '^file ' "$WORK/old" >"$WORK/files" || true
    while read -r _ sum path; do
        if ! has_part "$(part_of "$path")"; then
            record file "$sum" "$path"
        elif ! awk -v path="$path" '$2 == path { found = 1 } END { exit !found }' \
            "$WORK/wanted"; then
            remove_file "$path"
        fi
    done <"$WORK/files"
    if has_part core; then add_import; fi
    [ "$DRY" = 1 ] || { sort -u "$WORK/new" >"$PARTIAL"; mv -f "$PARTIAL" "$STATE"; }
    # A work clone only pulls. The clone where the export is written sets this config key.
    if [ "$DRY" = 0 ] && [ -e "$SRC/.git" ] &&
        git -C "$SRC" remote get-url origin >/dev/null 2>&1 &&
        [ "$(git -C "$SRC" config --get claudeprefs.authoring || true)" != true ]; then
        git -C "$SRC" remote set-url --push origin no-push-from-this-clone
    fi
fi

[ "$DRY" = 0 ] || echo "Dry run: nothing was written."
if [ "$SKIPPED" -gt 0 ]; then
    echo "Skipped $SKIPPED file(s). They are unchanged."
    exit 1
fi
echo "Done."
