cask "wu" do
  arch arm: "aarch64", intel: "x86_64"

  version "1.6.0"
  sha256 arm:   "8d3526fe14771948986745a0b7090f96b0aaa22c9baa5a151c18eb606ca8a58f",
         intel: "bc75e6b479fec9b954133485bf96885e946e4d874fd666ac8a872b5c1664e5cf"

  url "https://github.com/dstrml/wu/releases/download/v#{version}/Wu-#{arch}.dmg"
  name "Wu"
  desc "Fast, lightweight code editor with built-in coding agents"
  homepage "https://wu.dstrml.org/"

  livecheck do
    url :url
    strategy :github_latest
  end

  auto_updates true
  depends_on macos: :catalina

  app "Wu.app"
  binary "#{appdir}/Wu.app/Contents/MacOS/cli", target: "wu"

  # Wu is not notarized yet, so Gatekeeper would refuse to open a quarantined copy.
  postflight_steps do
    run "/usr/bin/xattr", args: ["-dr", "com.apple.quarantine", "{{appdir}}/Wu.app"]
  end

  zap trash: [
    "~/.config/wu",
    "~/.local/state/Wu",
    "~/Library/Application Support/Wu",
    "~/Library/Caches/Wu",
    "~/Library/Logs/Wu",
    "~/Library/Preferences/me.farshed.Wu.plist",
    "~/Library/Saved Application State/me.farshed.Wu.savedState",
  ]
end
