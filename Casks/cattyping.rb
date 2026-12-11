cask "cattyping" do
  version "1.1.0"
  sha256 "e62e32a311e7a3541b90c927e609b6d426f8880a8280e960dc4c2e832a55cae1"

  url "https://github.com/Tj3n/CatTyping/releases/download/v#{version}/CatTyping-#{version}-macos-arm64.dmg"
  name "CatTyping"
  desc "Desktop cat that types along with you"
  homepage "https://github.com/Tj3n/CatTyping"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on arch: :arm64
  depends_on :macos

  app "CatTyping.app"

  # The app is not notarized; without this, Gatekeeper blocks the first launch.
  postflight_steps do
    run "/usr/bin/xattr",
        args:           ["-dr", "com.apple.quarantine", "{{appdir}}/CatTyping.app"],
        writable_paths: ["CatTyping.app"],
        writable_base:  :appdir
  end

  uninstall quit: "com.tienvu.cat"

  zap trash: [
    "~/Library/Application Support/com.tienvu.cat",
    "~/Library/Caches/com.tienvu.cat",
    "~/Library/LaunchAgents/com.tienvu.cat.plist",
    "~/Library/WebKit/com.tienvu.cat",
  ]

  caveats <<~EOS
    CatTyping needs Input Monitoring and Accessibility to see your keys and mouse.
    Grant both in System Settings → Privacy & Security on first launch.
  EOS
end
