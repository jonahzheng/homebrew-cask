cask "zshell" do
  version "1.124.0,327"
  sha256 "bfdf5b169e291131994b3741241d05e2773c7d5f953af2958f02f77375df7700"

  url "https://zshell.net/updates/ZShell-#{version.csv.first}+#{version.csv.second}-macos.dmg"
  name "ZShell"
  desc "SSH and SFTP workbench with a built-in MCP server for AI agents"
  homepage "https://zshell.net/"

  livecheck do
    url "https://zshell.net/api/updates/latest?channel=stable&current=0&platform=macos"
    strategy :json do |json|
      "#{json["version"]},#{json["build"]}"
    end
  end

  auto_updates true
  depends_on macos: :monterey

  app "ZShell.app"

  zap trash: [
    "~/Library/Application Support/net.zshell.app",
    "~/Library/Caches/net.zshell.app",
    "~/Library/Preferences/net.zshell.app.plist",
    "~/Library/Saved Application State/net.zshell.app.savedState",
  ]
end
