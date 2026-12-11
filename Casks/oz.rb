cask "oz" do
  arch arm: "aarch64", intel: "x86_64"

  version "0.2026.12.09.08.19.stable_01"
  sha256 arm:   "9d640114adeafa2998966662fdf07f470c86fa2cd09613d95501903a02c63be4",
         intel: "26b901246b5973e8ee224a394e541fe96cd2f2adeb02c2c9ed1f83fba564575d"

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
