cask "oz" do
  arch arm: "aarch64", intel: "x86_64"

  version "0.2026.12.02.08.21.stable_02"
  sha256 arm:   "151bc9b1a83c137270a8997dd0c86a60508b5e710b1a033ad88079840a685cf2",
         intel: "74fcc43adbe858ba8de44a57b90297a2b67d31cba78b9fb8425ff0cfffaabd16"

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
