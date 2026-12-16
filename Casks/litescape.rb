cask "litescape" do
  arch arm: "arm64", intel: "x86_64"
  platform_suffix = on_system_conditional macos: "mac-universal.dmg", linux: "linux-#{arch}.AppImage"

  version "0.5.0"
  sha256 arm:          "332917b954ba42dc23d06e90c4a9876a9930febee86eeb1eb6f633cfc5ab4f69",
         intel:        "332917b954ba42dc23d06e90c4a9876a9930febee86eeb1eb6f633cfc5ab4f69",
         arm64_linux:  "b8a25ee4f2da962029e6a5ffadbc99dc4a0ed24cb2125a6697ce3059b953f432",
         x86_64_linux: "2c22eb3151c3c88c06a4e395c13bfeef17d4de50df63cf042ab7a974d844a433"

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
