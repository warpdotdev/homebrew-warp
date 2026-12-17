cask "warp-agent-cli" do
  arch arm: "aarch64", intel: "x86_64"
  os macos: "macos", linux: "linux"

  version "0.2026.12.16.08.18.stable_00"
  sha256 arm:          "b364c77f422fa6368109d8c651bae51fa8ae0aff2c3e3603fc1c0337d4fdfe33",
         intel:        "19cca4d96ee2b7b8c87aaadaa9f44a35d0c1ff2d07a220fd333751cef479b0bb",
         arm64_linux:  "f8a295879beb9beaced4cd58f5cd83169771bf8c14f35d40a92dab974aa3482a",
         x86_64_linux: "17024c0494cce8705c88394cc2937490539be89823fc703cf016a06652098b60"

  on_macos do
    depends_on macos: :sonoma
  end

  url "https://app.warp.dev/download/agent-cli/artifact?os=#{os}&arch=#{arch}&version=v#{version}"
  name "Warp Agent CLI"
  desc "Agentic development environment for command-line workflows"
  homepage "https://www.warp.dev/"

  livecheck do
    url "https://releases.warp.dev/channel_versions.json"
    strategy :json do |json|
      (json.dig("stable", "tui_version") || json.dig("stable", "version"))&.delete_prefix("v")
    end
  end

  binary "warp-tui-stable", target: "warp"
end
