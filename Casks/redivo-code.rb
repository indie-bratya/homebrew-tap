cask "redivo-code" do
  version "0.1.13-redivo.1"
  sha256 "2dc693119a15dd7c654c6d75300dbe257132528ca7014325ee1e70c8ac260334"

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
