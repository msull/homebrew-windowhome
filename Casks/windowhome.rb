cask "windowhome" do
  version "0.3.0"
  sha256 "3f8f96d04946ee8b5265698745a298f7b652883f13586bed8aa820ea06c93256"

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
