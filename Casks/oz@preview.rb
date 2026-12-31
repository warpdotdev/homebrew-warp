cask "oz@preview" do
  arch arm: "aarch64", intel: "x86_64"

  version "0.2026.12.30.08.15.preview_01"
  sha256 arm:   "4e712f8f46db000049a4ff78e7a8fdfe909cdb7e45d7fe459707535599c92c6f",
         intel: "d9a64e112b419d0a0f98e213d0599a89c6c151ea5b6dcccd60b02b794900360f"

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
