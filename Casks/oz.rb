cask "oz" do
  arch arm: "aarch64", intel: "x86_64"

  version "0.2026.12.23.08.15.stable_01"
  sha256 arm:   "017aea714d53af42087c64bd2be2154f3b5b46eb127aee672018b8cbc6ae36d8",
         intel: "2ecf46d8556d6a9af9166da4fecaa49c492867d82dd3c5468bdd3773baa010b6"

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
