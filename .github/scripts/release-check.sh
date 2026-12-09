#!/usr/bin/env bash
# Usage: release-check.sh <tag> <tag-date YYYY-MM-DD> [<notes-file>]
#
# Run from the repository root. Verifies that <tag> is a semantic version tag and that the two
# declarations of the version agree with it:
#   - package.json   "version" (what the .vsix and the marketplace show)
#   - CHANGELOG.md   the latest released section, dated <tag-date>, using only Keep a Changelog
#                    headings (Added, Changed, Deprecated, Removed, Fixed, Security)
# On success, writes that CHANGELOG.md section to <notes-file>.
# Must stay compatible with bash 3.2 (macOS).
set -u

if [ $# -lt 2 ] || [ -z "$1" ] || [ -z "$2" ]; then
	echo "usage: release-check.sh <tag> <tag-date YYYY-MM-DD> [<notes-file>]" >&2
	exit 2
fi

tag="$1"
tag_date="$2"
notes="${3:-}"
errors=0

fail() {
	echo "error: $*" >&2
	errors=$((errors + 1))
}

num='(0|[1-9][0-9]*)'
ident='(0|[1-9][0-9]*|[0-9]*[A-Za-z-][0-9A-Za-z-]*)'
semver="^v${num}\.${num}\.${num}(-${ident}(\.${ident})*)?$"
if ! [[ "$tag" =~ $semver ]]; then
	fail "$tag is not a valid semantic version tag (want vMAJOR.MINOR.PATCH or vMAJOR.MINOR.PATCH-PRERELEASE)"
	exit 1
fi
version="${tag#v}"

# package.json: read without jq so the script runs on any runner.
if [ ! -f package.json ]; then
	fail "package.json not found"
else
	pkg_version="$(sed -n 's/^[[:space:]]*"version":[[:space:]]*"\([^"]*\)".*/\1/p' package.json | head -n 1)"
	if [ -z "$pkg_version" ]; then
		fail "package.json has no \"version\""
	elif [ "$pkg_version" != "$version" ]; then
		fail "package.json version $pkg_version does not match tag $tag"
	fi
fi

# CHANGELOG.md: the tag's section must be the first released section, carry the tag date, and
# list at least one entry.
body=""
if [ ! -f CHANGELOG.md ]; then
	fail "CHANGELOG.md not found"
else
	heading="## [$version]"
	if ! rest="$(awk -v h="$heading" 'index($0, h) == 1 { print substr($0, length(h) + 1); found = 1; exit } END { if (!found) exit 1 }' CHANGELOG.md)"; then
		fail "CHANGELOG.md has no section for $version"
	else
		latest="$(grep -E '^## \[' CHANGELOG.md | grep -v '^## \[Unreleased\]' | head -n 1 | sed 's/^## \[\([^]]*\)\].*/\1/')"
		if [ "$latest" != "$version" ]; then
			fail "$version is not the latest section in CHANGELOG.md (latest is $latest)"
		fi

		date_re='^ - ([0-9]{4}-[0-9]{2}-[0-9]{2})[[:space:]]*$'
		if [[ "$rest" =~ $date_re ]]; then
			if [ "${BASH_REMATCH[1]}" != "$tag_date" ]; then
				fail "CHANGELOG.md date ${BASH_REMATCH[1]} does not match tag date $tag_date for $version"
			fi
		else
			fail "CHANGELOG.md section for $version has no date (want \"## [$version] - $tag_date\")"
		fi

		body="$(awk -v h="$heading" '
			index($0, h) == 1 { in_section = 1; next }
			in_section && /^## / { exit }
			in_section { print }
		' CHANGELOG.md)"
		if ! printf '%s\n' "$body" | grep -Eq '^[[:space:]]*[-*][[:space:]]+[^[:space:]]'; then
			fail "CHANGELOG.md section for $version has no entries"
		fi
		# Only Keep a Changelog headings, so the release notes read the same every time.
		while IFS= read -r line; do
			case "$line" in
			"### Added" | "### Changed" | "### Deprecated" | "### Removed" | "### Fixed" | "### Security") ;;
			"### "*) fail "CHANGELOG.md section for $version has unknown heading \"$line\" (use Added, Changed, Deprecated, Removed, Fixed or Security)" ;;
			esac
		done <<EOF2
$body
EOF2
	fi
fi

if [ "$errors" -gt 0 ]; then
	exit 1
fi

if [ -n "$notes" ]; then
	printf '%s\n' "$body" | sed -e '/./,$!d' >"$notes"
fi
echo "release $tag is consistent with package.json and CHANGELOG.md"
