cask "redivo-code" do
  version "0.1.16-redivo.13"
  sha256 "e9a990a1498797882e7fab41180cc420b96e7f4fe0c44ac0edc1cc42390be245"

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
