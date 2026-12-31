cask "oz" do
  arch arm: "aarch64", intel: "x86_64"

  version "0.2026.12.30.08.15.stable_01"
  sha256 arm:   "152c5c0266938a6383eafa6479a726956176507e0c29d711eca58afc8c22e98f",
         intel: "6d610b04b00a60df360c05ec3cb95c2aceb7e0ded5fda35bb7f5be6c246cf609"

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
