cask "oz" do
  arch arm: "aarch64", intel: "x86_64"

  version "0.2026.12.16.08.18.stable_02"
  sha256 arm:   "592f98fde4f2a59b3e3e22fe205c1df0afd0876401641cf77cc44a7e1d140274",
         intel: "7af636103a34e0bf3d9e37175652e85b59c684a9800f23bfcc1860176268752a"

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
