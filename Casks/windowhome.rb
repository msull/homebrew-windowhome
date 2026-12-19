cask "windowhome" do
  version "0.2.0"
  sha256 "41a4f1d72a1bd4d601ce7309fa6ccc3337d1ae9affdb2988407c30d7a7e7345b"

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
