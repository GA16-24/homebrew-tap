cask "litescape" do
  arch arm: "arm64", intel: "x86_64"
  platform_suffix = on_system_conditional macos: "mac-universal.dmg", linux: "linux-#{arch}.AppImage"

  version "0.6.2"
  sha256 arm:          "44db0f42e386dbe314ae9182824e03bc2262dcb2795d9c33b371580c6dd13d83",
         intel:        "44db0f42e386dbe314ae9182824e03bc2262dcb2795d9c33b371580c6dd13d83",
         arm64_linux:  "8773847f48297fa62ff3a36e769a1d31e46915e8851afc45c8aba7c3a7335b52",
         x86_64_linux: "2be7f99928ea88df22a6ebde51e9974937f273af48aec4b60b7268d31f7e775e"

  on_macos do
    auto_updates true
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
