cask "cattyping" do
  version "1.0.6"
  sha256 "dbfbcfeb998ad07a87b8759de489a49de8c4ca5ca1e231ee68bfa23f455c2ec9"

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
