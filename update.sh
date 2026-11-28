#!/bin/bash
set -e

raw_tag=$(curl --silent --fail -H "Authorization: Bearer ${GITHUB_TOKEN}" \
  "https://api.github.com/repos/TinyLake/MindustryX/releases/latest" \
  | grep -Po '"tag_name":\s*"\K[^"]+')

# 去掉开头的 v，得到类似 2026.10.X38 的版本号
version="${raw_tag#v}"

if [[ -z "$version" ]]; then
    echo "Failed to fetch version from TinyLake/MindustryX"
    exit 1
fi

currentversion=$(cat currentversion 2>/dev/null || true)
echo "currentversion:$currentversion version:$version"

if [[ "$currentversion" == "$version" ]]; then
    echo "Already up to date."
    exit 0
fi

echo "$version" > currentversion

# 更新 Dockerfile 中的 MINDUSTRY_VERSION（例如 2026.10.X38）与 JAR 文件名
sed -i "s/^ENV MINDUSTRY_VERSION=.*$/ENV MINDUSTRY_VERSION=${version}/" Dockerfile
sed -i "s/server-[^/]*\.jar/server-${version}.jar/g" Dockerfile

date > timestamp
git config user.name "github-actions[bot]"
git config user.email "41898282+github-actions[bot]@users.noreply.github.com"
git add Dockerfile timestamp currentversion
git commit -m "Auto Update to MindustryX ${version}"
git tag -f "v${version}"
git tag -f latest
git push
git push origin --tags -f