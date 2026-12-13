#!/usr/bin/env bash
set -euo pipefail

manifest=org.encroissant.app.yml
metainfo=org.encroissant.app.metainfo.xml
tag=${1:-}

url_version=$(sed -nE 's#.*/download/v([^/]+)/en-croissant_.*_amd64\.deb#\1#p' "$manifest")
file_version=$(sed -nE 's#.*/en-croissant_(.+)_amd64\.deb#\1#p' "$manifest")
metainfo_version=$(sed -nE 's#.*<release version="([^"]+)".*#\1#p' "$metainfo" | head -n 1)

echo "manifest url tag:  $url_version"
echo "manifest deb file: $file_version"
echo "metainfo release:  $metainfo_version"

if [ -z "$url_version" ] || [ "$url_version" != "$file_version" ] || [ "$url_version" != "$metainfo_version" ]; then
  echo "Version mismatch between manifest and metainfo" >&2
  exit 1
fi

if [ -n "$tag" ]; then
  echo "release tag:       $tag"
  case $tag in
    "v$url_version" | "v$url_version"-*) ;;
    *)
      echo "Tag $tag does not match version $url_version" >&2
      exit 1
      ;;
  esac
fi
