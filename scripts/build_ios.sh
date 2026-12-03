#!/usr/bin/env bash
# iOS 打包脚本（需在 macOS + Xcode 环境下执行）
# 云端自动打包请使用 .github/workflows/build-ios.yml，本脚本供本地 Mac 使用。
#
# 用法:
#   bash scripts/build_ios.sh [ad-hoc|app-store|development] [TEAM_ID] [PROFILE_NAME]
# 示例:
#   bash scripts/build_ios.sh ad-hoc ABC123DEFG "Flutter Demo AdHoc"
set -e

METHOD="${1:-ad-hoc}"
TEAM_ID="${2:-YOUR_TEAM_ID}"
PROFILE_NAME="${3:-}"
PROJECT_DIR="$(cd "$(dirname "$0")/.." && pwd)"
cd "$PROJECT_DIR"

echo "==> 1/5 清理并获取依赖"
flutter clean >/dev/null
flutter pub get

echo "==> 2/5 CocoaPods"
cd ios && pod install --repo-update && cd ..

echo "==> 3/5 生成 ExportOptions.plist"
if [ -n "$PROFILE_NAME" ]; then
  PROFILE_BLOCK="      <key>provisioningProfiles</key>
      <dict>
        <key>com.tuma.flutterDemoApp</key>
        <string>${PROFILE_NAME}</string>
      </dict>"
else
  PROFILE_BLOCK=""
fi
cat > ios/ExportOptions.plist <<EOF
<?xml version="1.0" encoding="UTF-8"?>
<!DOCTYPE plist PUBLIC "-//Apple//DTD PLIST 1.0//EN" "http://www.apple.com/DTDs/PropertyList-1.0.dtd">
<plist version="1.0">
<dict>
    <key>method</key>
    <string>${METHOD}</string>
    <key>teamID</key>
    <string>${TEAM_ID}</string>
    <key>signingStyle</key>
    <string>manual</string>
${PROFILE_BLOCK}
    <key>uploadBitcode</key>
    <false/>
    <key>uploadSymbols</key>
    <true/>
    <key>compileBitcode</key>
    <false/>
</dict>
</plist>
EOF

echo "==> 4/5 Archive（签名）"
rm -f build/ios/Runner.xcarchive
ARCHIVE_EXTRA=""
if [ -n "$TEAM_ID" ] && [ "$TEAM_ID" != "YOUR_TEAM_ID" ]; then
  ARCHIVE_EXTRA="DEVELOPMENT_TEAM=$TEAM_ID CODE_SIGN_STYLE=Manual"
fi
xcodebuild -workspace ios/Runner.xcworkspace \
  -scheme Runner \
  -configuration Release \
  -archivePath build/ios/Runner.xcarchive \
  -destination 'generic/platform=iOS' \
  $ARCHIVE_EXTRA \
  archive

echo "==> 5/5 导出 IPA"
mkdir -p build/ios/ipa
xcodebuild -exportArchive \
  -archivePath build/ios/Runner.xcarchive \
  -exportPath build/ios/ipa \
  -exportOptionsPlist ios/ExportOptions.plist

IPA=$(find build/ios/ipa -name "*.ipa" | head -1)
echo "✅ IPA 已生成: $IPA ($(du -h "$IPA" | cut -f1))"
