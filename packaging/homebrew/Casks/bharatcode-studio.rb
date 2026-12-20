cask "bharatcode-studio" do
  arch arm: "arm64", intel: "x64"

  version "2.0.1"
  vscode_version = "1.141.0"

  on_macos do
    sha256 arm:   "aa72beb83d2023b1f4e2e0948e7906594db92a6eb9de543bc5c55ea9658a35ff",
           intel: "201b1522f3b2242228810e9b7c5958f244b3196ee6cfb3e4e679ff8b87838670"

    url "https://github.com/Sreeju7733/bharatcode-studio/releases/download/#{vscode_version}-#{version}/BharatCode.Studio-#{version}-#{arch}.dmg"
    name "BharatCode Studio"
    desc "Cross-platform AI code editor powered by BharatCode"
    homepage "https://bharatcode.ai"

    auto_updates true

    app "BharatCode Studio.app"
    binary "#{appdir}/BharatCode Studio.app/Contents/Resources/app/bin/bharatcode-studio", target: "bharatcode-studio"

    zap trash: [
      "~/.bharatcode-studio",
      "~/Library/Application Support/BharatCode Studio",
      "~/Library/Caches/ai.bharatcode.studio",
      "~/Library/Preferences/ai.bharatcode.studio.plist",
      "~/Library/Saved Application State/ai.bharatcode.studio.savedState",
    ]
  end

  on_linux do
    sha256 arm:   "e69f9b322ed1691f1042318ab0b5482a86d9e79f444332e3169491f6a0f2c217",
           intel: "a21e2ee72d77f2606048ce63f8220b8510097eb5ae6ccda3de3f835469ed1327"

    url "https://github.com/Sreeju7733/bharatcode-studio/releases/download/#{vscode_version}-#{version}/BharatCode.Studio-linux-#{arch}-#{vscode_version}-#{version}.tar.gz"
    name "BharatCode Studio"
    desc "Cross-platform AI code editor powered by BharatCode"
    homepage "https://bharatcode.ai"

    binary "bin/bharatcode-studio"

    zap trash: [
      "~/.bharatcode-studio",
      "~/.config/BharatCode Studio",
    ]
  end
end
