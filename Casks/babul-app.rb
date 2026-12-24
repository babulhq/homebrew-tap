# The Babul Mac app, from its release: built files only (the source stays private).
cask "babul-app" do
  version "0.54.2"
  sha256 "fb8b4a8a84152c6e76954899a8be283567b7463edaf68c518919cf95523601f9"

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
