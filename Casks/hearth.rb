cask "hearth" do
  arch arm: "arm64", intel: "amd64"

  version "1.4.0"
  sha256 arm:   "fa8b0438afb001dc10c315728d9bc47bd75740b48752eed88121a0b018eaf378",
         intel: "7a1637f0160d9d196994388b382bf532d69fda353c67bba5aeb02c92cd3dd823"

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
