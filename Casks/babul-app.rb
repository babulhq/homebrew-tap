# The Babul Mac app, from its release: built files only (the source stays private).
cask "babul-app" do
  version "0.53.1"
  sha256 "e56065d5fa23c77e37789002a0a972738a3fb621c7f09f8335eac8986101c42a"

  url "https://github.com/babulhq/homebrew-tap/releases/download/v#{version}/Babul-#{version}-arm64.zip"
  name "Babul"
  desc "Runs your company's work with your own Claude Code"
  homepage "https://babul.dev/"

  livecheck do
    url "https://github.com/babulhq/homebrew-tap/releases/latest/download/latest.json"
    strategy :json do |json|
      json["version"]
    end
  end

  auto_updates true
  depends_on arch: :arm64
  depends_on macos: :ventura

  app "Babul.app"

  # shortcut: the app is not yet signed with an Apple Developer ID, so macOS would refuse to open
  # it after download; drop this once releases are signed and notarized
  postflight_steps do
    run "/usr/bin/xattr", args: ["-dr", "com.apple.quarantine", "{{appdir}}/Babul.app"]
  end

  zap trash: [
    "~/Library/Application Support/dev.babul.mac",
    "~/Library/Caches/dev.babul.mac",
    "~/Library/WebKit/dev.babul.mac",
  ]

  caveats <<~EOS
    Babul gives its work to Claude Code on this Mac. The app installs it on its
    first page, or:
      brew install --cask claude-code
    The app also puts the babul command in place by itself.
  EOS
end
