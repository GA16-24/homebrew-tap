cask "litescape" do
  arch arm: "arm64", intel: "x86_64"
  platform_suffix = on_system_conditional macos: "mac-universal.dmg", linux: "linux-#{arch}.AppImage"

  version "0.6.1"
  sha256 arm:          "7507c83963158fd79ec86e6828f1ac56dcc0d6088d6093a333bd8b7f35add2a7",
         intel:        "7507c83963158fd79ec86e6828f1ac56dcc0d6088d6093a333bd8b7f35add2a7",
         arm64_linux:  "9af127db7e5965b4fdde7ff3cbc1443ebe169f075dd56b82f6d631a022d4dd56",
         x86_64_linux: "9a44b41e02c05b2394555fcc5d9a33059a93c33b235c16fb55d1626889bb3485"

  on_macos do
    app "Litescape.app"

    # shortcut: the app is only ad-hoc signed, so Gatekeeper would block it; drop this once it is notarized.
    postflight_steps do
      run "/usr/bin/xattr", args: ["-dr", "com.apple.quarantine", "{{appdir}}/Litescape.app"]
    end

    zap trash: "~/Library/Application Support/Litescape"
  end
  on_linux do
    app_image "Litescape-#{version}-linux-#{arch}.AppImage", target: "Litescape.AppImage"

    zap trash: "~/.config/Litescape"
  end

  url "https://github.com/GA16-24/homebrew-tap/releases/download/v#{version}/Litescape-#{version}-#{platform_suffix}"
  name "Litescape"
  desc "Desktop viewer for Litematica schematics from the Litescape Minecraft mod"
  homepage "https://github.com/GA16-24/homebrew-tap"
end
