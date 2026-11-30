#!/bin/bash
set -euo pipefail
cd "$(dirname "$0")/.."
resources="Sources/App/Resources/zh-Hans.lproj"
plutil -lint "$resources/Localizable.strings"
tmp="$(mktemp -d)"
trap 'rm -f "$tmp/main.swift" "$tmp/check"; rmdir "$tmp"' EXIT
cat > "$tmp/main.swift" <<'SWIFT'
import Foundation

guard let zh = Bundle(path: CommandLine.arguments[1]) else {
    fatalError("Missing Simplified Chinese localization bundle")
}
for (key, expected) in [
    "Settings": "设置",
    "Providers": "服务商",
    "Resets in": "距重置还有",
    "Zhipu (open.bigmodel.cn)": "智谱国内版（open.bigmodel.cn）",
    "Version %@ (%@)": "版本 %@（%@）",
] {
    precondition(AppLocalization.text(key, bundle: zh) == expected, key)
}
precondition(AppLocalization.text("my-account-42", bundle: zh) == "my-account-42")
let pattern = AppLocalization.text("Runs out in %@ — %@ before it resets", bundle: zh)
precondition(String(format: pattern, "20m", "5m") == "预计 20m 后用完，比重置早 5m")
print("Simplified Chinese lookup, format arguments, and English fallback passed")
SWIFT
swiftc -o "$tmp/check" Sources/App/Localization.swift "$tmp/main.swift"
"$tmp/check" "$PWD/$resources"
