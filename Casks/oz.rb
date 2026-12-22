cask "oz" do
  arch arm: "aarch64", intel: "x86_64"

  version "0.2026.12.16.08.18.stable_01"
  sha256 arm:   "b2f36e19e5b6781253cad762059c02341a3d815f28303379f366c98e9a83142d",
         intel: "8ffd63810813274b1b80e014cc63fd669cdb5799a8b39a00da44db7b5cf65864"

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
