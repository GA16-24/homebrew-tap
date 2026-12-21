cask "litescape" do
  arch arm: "arm64", intel: "x86_64"
  platform_suffix = on_system_conditional macos: "mac-universal.dmg", linux: "linux-#{arch}.AppImage"

  version "0.6.0"
  sha256 arm:          "ae33044f8ea5561f2567d2c0a6926d908d6359f5f6f9efdd7b0fb8090f5938a7",
         intel:        "ae33044f8ea5561f2567d2c0a6926d908d6359f5f6f9efdd7b0fb8090f5938a7",
         arm64_linux:  "becced3fc649005a3095be9d56a5d2d00b58e5417fe7054920e8c6870f6a4671",
         x86_64_linux: "9c01df1544deb0455fa7de888279777feb553843eaddca718cfcd62593fe7801"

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
