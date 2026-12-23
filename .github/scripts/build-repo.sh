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
	if [[ -n ${GH_TOKEN:-} ]]; then
		url="https://api.github.com/repos/$repo/contents/repo.json"
		curl -fsSL --retry 3 \
			-H "Accept: application/vnd.github.raw+json" \
			-H "Authorization: Bearer $GH_TOKEN" \
			-H "X-GitHub-Api-Version: 2022-11-28" \
			"$url" -o "$out"
	else
		url="https://raw.githubusercontent.com/$repo/main/repo.json"
		curl -fsSL --retry 3 "$url" -o "$out"
	fi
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
