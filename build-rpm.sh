#!/usr/bin/env bash
set -euo pipefail

version="${1:-1.0.0}"
if [[ "$#" -gt 1 || ( "$version" != --sqlite-only && ! "$version" =~ ^(0|[1-9][0-9]*)\.(0|[1-9][0-9]*)\.(0|[1-9][0-9]*)$ ) ]]; then
    echo "Usage: $0 [MAJOR.MINOR.PATCH | --sqlite-only]" >&2
    exit 2
fi

cd "$(dirname "$0")"
repo_dir="$PWD"
build_dir="$repo_dir/build"
upstream_dir="${SAILFISH_TT9_SOURCE:-$build_dir/sailfish-tt9}"
rpm_dir="$build_dir/rpmbuild"
jolla_revision=fa32d2ec52e8f3e0896beb6c561fa70b0c2d1d50
tt9_revision=05b92fcacbfe79b5339a60a3d8ddb614001907e2

mkdir -p "$build_dir"

fetch_revision() {
    local directory="$1" url="$2" revision="$3"
    git init -q "$directory"
    git -C "$directory" fetch --quiet --depth 1 "$url" "$revision"
    git -C "$directory" checkout --quiet --detach FETCH_HEAD
}

if [[ -z "${SAILFISH_TT9_SOURCE:-}" ]]; then
    fetch_revision "$upstream_dir" https://github.com/sailfishos/tt9.git "$jolla_revision"
    fetch_revision "$upstream_dir/tt9" https://github.com/sspanak/tt9.git "$tt9_revision"
fi

for entry in "$upstream_dir:$jolla_revision" "$upstream_dir/tt9:$tt9_revision"; do
    directory="${entry%:*}"
    revision="${entry##*:}"
    if [[ "$(git -C "$directory" rev-parse HEAD)" != "$revision" ]]; then
        echo "Unexpected upstream revision in $directory" >&2
        exit 1
    fi
done

printf '%s\n' en de-DE fi-FI ru-RU > "$build_dir/dictionaries.list"
python3 "$upstream_dir/build-dictionaries.py" \
    --output "$build_dir/keypad" \
    --only en --only de-DE --only fi-FI --only ru-RU \
    --dictionaries "$build_dir/dictionaries.list"

if [[ "$version" == --sqlite-only ]]; then
    printf 'Russian dictionary: %s\n' "$build_dir/keypad/ru-RU.sqlite"
    exit 0
fi

mkdir -p "$rpm_dir/SOURCES"
cp "$build_dir/keypad/ru-RU.sqlite" "$rpm_dir/SOURCES/"
cp "$upstream_dir/tt9/docs/dictionaries/ruWordlistReadme.txt" "$rpm_dir/SOURCES/"
cp "$repo_dir/LICENSE" "$repo_dir/THIRD-PARTY-NOTICES.txt" "$rpm_dir/SOURCES/"

rpmbuild -bb --define "_topdir $rpm_dir" --define "dictionary_version $version" \
    "$repo_dir/tt9-dictionary-ru-ru.spec"
