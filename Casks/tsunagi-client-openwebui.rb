cask "tsunagi-client-openwebui" do
  version "1.0.15"
  sha256 "7598a1e200bf3289301c54c443317848dd86770fd0a174e05d0c751eb319b0db"

  url "https://github.com/house-of-vanity/tsunagi/releases/download/v#{version}/tsunagi-client-openwebui-macos-aarch64-#{version}.tar.gz"
  name "Tsunagi Open WebUI"
  desc "Local web client for AI endpoints in the Tsunagi tray"
  homepage "https://github.com/house-of-vanity/tsunagi"

  depends_on arch: :arm64
  depends_on macos: :sonoma
  depends_on cask: "house-of-vanity/tap/tsunagi-gui"

  # A Finder-launched tray can locate this runtime regardless of the tap prefix.
  artifact "openwebui", target: "/Library/Application Support/Tsunagi/openwebui"
end
