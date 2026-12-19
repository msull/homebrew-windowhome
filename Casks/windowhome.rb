cask "windowhome" do
  version "0.1.0"
  sha256 "128e5f5ecbe157c51cef387eca3b4b3abf8eda92ba94c5e3fd0db31406298e79"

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
