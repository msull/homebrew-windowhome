cask "windowhome" do
  version "0.3.1"
  sha256 "ec83662e442b834c2f1b5ae3c1dbfe86ee73fa06ab4fc6a71caac32323fb5990"

  url "https://github.com/msull/homebrew-windowhome/releases/download/v#{version}/WindowHome-#{version}-arm64.zip"
  name "WindowHome"
  desc "Move windows to app homes and work zones for each display setup"
  homepage "https://github.com/msull/homebrew-windowhome"

  depends_on arch: :arm64
  depends_on macos: :ventura

  app "WindowHome.app"

  uninstall quit: "local.sully.WindowHome"

  zap trash: "~/Library/Application Support/WindowHome"
end
