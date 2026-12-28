#!/bin/zsh
# usage: scripts/release.sh
# Builds the downloads into build/release: GIBKart-Chrome.zip (the extension folder), GIBKart.user.js (the userscript)
# and GIBKart-Safari.zip (the host app, Developer ID signed, notarized and stapled). The version is the one in
# extension/manifest.json.
set -euo pipefail

ROOT=${0:a:h:h}
NOTARY_PROFILE=${NOTARY_PROFILE:-claudemon-notary}
WORK=$ROOT/build/release
cd $ROOT

VERSION=$(plutil -extract version raw -o - extension/manifest.json)
BUILD=$(git rev-list --count HEAD)
echo "Releasing $VERSION ($BUILD)"
rm -rf $WORK && mkdir -p $WORK/GIBKart-Chrome

echo "› Chrome"
cp extension/* $WORK/GIBKart-Chrome/
(cd $WORK && zip -qrX GIBKart-Chrome.zip GIBKart-Chrome)

echo "› Userscript"
scripts/userscript.sh $WORK/GIBKart.user.js

echo "› Archiving the Safari app"
xcodegen --quiet
xcodebuild archive -project GIBKart.xcodeproj -scheme GIBKart -configuration Release \
  -derivedDataPath build -archivePath $WORK/GIBKart.xcarchive \
  MARKETING_VERSION=$VERSION CURRENT_PROJECT_VERSION=$BUILD | tail -1
xcodebuild -exportArchive -archivePath $WORK/GIBKart.xcarchive \
  -exportOptionsPlist scripts/ExportOptions.plist -exportPath $WORK/export | tail -1
APP=$WORK/export/GIBKart.app

echo "› Notarizing (a few minutes)"
ditto -c -k --keepParent $APP $WORK/notarize.zip
xcrun notarytool submit $WORK/notarize.zip --keychain-profile $NOTARY_PROFILE --wait
xcrun stapler staple $APP
spctl --assess --type execute --verbose $APP
ditto -c -k --keepParent $APP $WORK/GIBKart-Safari.zip

echo "Done: $WORK/GIBKart-Chrome.zip, $WORK/GIBKart.user.js and $WORK/GIBKart-Safari.zip"
