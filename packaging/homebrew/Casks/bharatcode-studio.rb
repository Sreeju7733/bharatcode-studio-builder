cask "bharatcode-studio" do
  arch arm: "arm64", intel: "x64"

  version "2.0.1"
  vscode_version = "1.141.0"

  on_macos do
    sha256 arm:   "30dd3453b486a5c1760e759f2bba42d0c266161c53957ee6477e2adb21169d9c",
           intel: "150de241ce39d88c969b82d713dea8c3bfe7640772238b7c87608acec184bd1d"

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
    sha256 arm:   "5382f63fedf86944f7e1556952c82c797bc3262d3b03cfb67f8bde1ff4355605",
           intel: :no_check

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
