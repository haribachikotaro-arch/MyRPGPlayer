#!/usr/bin/env bash
# SPDX-License-Identifier: GPL-3.0-only
set -euo pipefail

cd "$(dirname "$0")/.."
root="$PWD"
output="$root/build/personal"
products="$output/products"
project="$root/ios/Empo"
app="$products/Empo.app"
staging=$(mktemp -d)
trap 'rm -rf "$staging"' EXIT

. "$root/cores/cores.sh"
git diff --exit-code --name-status HEAD
xcodebuild \
    -project "$project/Empo.xcodeproj" \
    -scheme Empo \
    -destination 'generic/platform=iOS' \
    -configuration Release \
    -derivedDataPath "$output/DerivedData" \
    CODE_SIGNING_ALLOWED=NO \
    CONFIGURATION_BUILD_DIR="$products" \
    EMPO_CORES="$EMPO_CORES" \
    build
git diff --exit-code --name-status HEAD

# Sign embedded code first. The Windows sideload tool applies the Apple
# account's device signature and provisioning profile.
for framework in "$app"/Frameworks/*.framework; do
    [[ -d "$framework" ]] || continue
    codesign --force --sign - --timestamp=none "$framework"
done
codesign --force --sign - --timestamp=none "$app"

version=$(awk '$1 == "MARKETING_VERSION:" { print $2; exit }' "$project/project.yml")
test -n "$version"
mkdir "$staging/Payload"
ditto "$app" "$staging/Payload/Empo.app"
(
    cd "$staging"
    zip -qry MyRPGPlayer-ios.ipa Payload
)
bash "$root/scripts/audit-ipa.sh" --personal --version "$version" --cores "$EMPO_CORES" \
    "$staging/MyRPGPlayer-ios.ipa"
mv -f "$staging/MyRPGPlayer-ios.ipa" "$output/MyRPGPlayer-ios.ipa"
(
    cd "$output"
    shasum -a 256 MyRPGPlayer-ios.ipa > SHA256SUMS.txt
)
