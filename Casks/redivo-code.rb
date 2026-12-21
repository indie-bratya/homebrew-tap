cask "redivo-code" do
  version "0.1.16-redivo.10"
  sha256 "09fbf4c3e7413128826ae8bb781ee6459a566382361d4cd3367f229df2037c3f"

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
