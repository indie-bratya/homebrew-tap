cask "redivo-code" do
  version "0.1.12-redivo.13"
  sha256 "d359766c9f63a3f1e8c3001836b455508d839f5f0a2e567921d3c10ba525f729"

  url "https://ai.redivo.ru/releases/files/Redivo-Code-#{version}-mac-arm64.dmg"
  name "Redivo Code"
  desc "Redivo AI desktop IDE"
  homepage "https://code.redivo.ru"

  auto_updates true
  depends_on arch: :arm64, macos: :ventura

  app "Redivo Code.app"

  postflight do
    system_command "/usr/bin/xattr",
                   args: ["-dr", "com.apple.quarantine", "#{appdir}/Redivo Code.app"],
                   sudo: false
  end

  zap trash: [
    "~/Library/Application Support/redivo-code",
    "~/.redivo-code",
  ]
end
