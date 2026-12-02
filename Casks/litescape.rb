cask "litescape" do
  arch arm: "arm64", intel: "x86_64"
  platform_suffix = on_system_conditional macos: "mac-universal.dmg", linux: "linux-#{arch}.AppImage"

  version "0.4.0"
  sha256 arm:          "cad7249d785a17951e204df936a13ff865050725f5b9c5337b85c01e4a358d18",
         intel:        "cad7249d785a17951e204df936a13ff865050725f5b9c5337b85c01e4a358d18",
         arm64_linux:  "c5820037577652ccf8952807f5823224c089df18da2860192624a8e8802ed8f8",
         x86_64_linux: "4d7b6813a74b8e7e29a56ccbe3539ef0f96005539cbc1df00ed1f2a68062ca49"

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
