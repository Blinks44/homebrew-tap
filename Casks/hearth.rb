cask "hearth" do
  arch arm: "arm64", intel: "amd64"

  version "1.3.2"
  sha256 arm:   "c2afd8109473f35c181ecd1ffed498bc40261c96da794a1961a5a74369964fea",
         intel: "3d2e7fccbe60742e51a6a964688446a8054a716ea1d4f17f7f9904869987dbd3"

  url "https://github.com/Blinks44/hearth/releases/download/v#{version}/hearth-#{version}-#{arch}.dmg"
  name "Hearth"
  desc "Local desktop app for developer tools, versions, PATH, Docker, Kubernetes, and AI agents"
  homepage "https://hearth.moduix.dev"

  livecheck do
    url :url
    strategy :github_latest
  end

  auto_updates true
  depends_on macos: :monterey

  app "Hearth.app"

  postflight_steps do
    run "/usr/bin/xattr",
        args: ["-dr", "com.apple.quarantine", "{{appdir}}/Hearth.app"]
  end

  zap trash: [
    "~/Library/Application Support/Hearth",
    "~/Library/Application Support/io.github.blinks44.hearth",
    "~/Library/Caches/Hearth",
    "~/Library/Caches/io.github.blinks44.hearth",
    "~/Library/Logs/Hearth",
    "~/Library/Preferences/io.github.blinks44.hearth.plist",
  ]

  caveats <<~EOS
    Hearth is currently signed ad hoc without Apple notarization.
    This cask removes the macOS quarantine attribute during installation so Hearth launches without Gatekeeper prompts.
  EOS
end
