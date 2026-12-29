cask "oz" do
  arch arm: "aarch64", intel: "x86_64"

  version "0.2026.12.23.08.15.stable_00"
  sha256 arm:   "ff99939975f7179ae0940db291f9c40a2e9d9199357420d94c9a31b3aab54784",
         intel: "db9810713a2ee0ee1f239b6dfb517d1260a323fd229d15b36cff522d7e626fc7"

  url "https://app.warp.dev/download/cli?os=macos&package=tar&arch=#{arch}&version=v#{version}"
  name "Oz"
  desc "Command-line interface to Oz agents"
  homepage "https://www.warp.dev/"

  livecheck do
    url "https://releases.warp.dev/channel_versions.json"
    strategy :json do |json|
      (json.dig("stable", "cli_version") || json.dig("stable", "version"))&.delete_prefix("v")
    end
  end

  depends_on macos: :sonoma

  binary "oz-stable", target: "oz"
end
