cask "oz@preview" do
  arch arm: "aarch64", intel: "x86_64"

  version "0.2026.12.09.08.19.preview_01"
  sha256 arm:   "76e647aee89364280a404b4eb1ad62e74ee3da3fff000e3dd9f3d8a5d5760522",
         intel: "673164870748a62136fd8348a3d9b0a0f913eebd634c05c43d48cc860708a9ab"

  url "https://app.warp.dev/download/cli?channel=preview&os=macos&package=tar&arch=#{arch}&version=v#{version}"
  name "Oz (Preview)"
  desc "Command-line interface to Oz agents"
  homepage "https://www.warp.dev/"

  livecheck do
    url "https://releases.warp.dev/channel_versions.json"
    strategy :json do |json|
      (json.dig("preview", "cli_version") || json.dig("preview", "version"))&.delete_prefix("v")
    end
  end

  depends_on macos: :sonoma

  binary "oz-preview"
end
