cask "oz@preview" do
  arch arm: "aarch64", intel: "x86_64"

  version "0.2026.12.02.08.21.preview_02"
  sha256 arm:   "f35787892bd866c71b7b10996437c5046d02ec5e3beba9b38fb4ee943cdb95fa",
         intel: "3bd0ff98896594a945b950510fb57fcf8ba35067fe46e0b2fad5bad08cd1477b"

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
