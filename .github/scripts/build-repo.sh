#!/usr/bin/env bash
set -euo pipefail

plugins_file=${1:-plugins.json}
tmp_dir=$(mktemp -d)
trap 'rm -rf "$tmp_dir"' EXIT

inputs=()
index=0

while IFS= read -r repo; do
	[[ -z $repo ]] && continue
	out="$tmp_dir/$index.json"
	url="https://raw.githubusercontent.com/$repo/main/repo.json"
	curl -fsSL --retry 3 "$url" -o "$out"
	if ! jq -e 'type == "array"' "$out" >/dev/null; then
		echo "$url did not return a JSON array" >&2
		exit 1
	fi
	inputs+=("$out")
	index=$((index + 1))
done < <(jq -r '.[]' "$plugins_file")

if ((${#inputs[@]} == 0)); then
	printf '[]\n'
	exit 0
fi

jq -s 'add' "${inputs[@]}"
