cask "oz" do
  arch arm: "aarch64", intel: "x86_64"

  version "0.2026.12.16.08.18.stable_00"
  sha256 arm:   "e191b6dbeb7841848430f7c8828e349c32f297e5e0c21402f0a36cb07e96caa8",
         intel: "ce80d649378cfa6916bce9ccec89c1ca5092b442be8df82445639a95d8a7aa5c"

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
