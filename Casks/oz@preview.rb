cask "oz@preview" do
  arch arm: "aarch64", intel: "x86_64"

  version "0.2026.12.16.08.18.preview_00"
  sha256 arm:   "fdcff50dd904d24ea946adc7f83e72006a1984aafe0b5de9fa0a61861c1dff0e",
         intel: "b7e069d95147e5c1518e8027044939910202e994832a198536760c244349dc68"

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
