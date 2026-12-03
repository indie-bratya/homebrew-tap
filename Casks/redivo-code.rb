cask "redivo-code" do
  version "0.1.12-redivo.11"
  sha256 "06d99da4b1dda25465089d49a3bceacc81f2a60f447085e24b7ddb83c5142a63"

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
