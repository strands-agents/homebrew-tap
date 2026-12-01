cask "box" do
  arch arm: "aarch64", intel: "x86_64"
  os macos: "apple-darwin", linux: "unknown-linux-gnu"

  version "0.3.3"
  sha256 arm:          "369010f5f64646e79dd534f8c2c41df98bb8bbd58d25e18da49b749fe9255d6b",
         arm64_linux:  "98fbaab4a44e5568c8f29227c8a100a8b2df2b8c51566f919f6161423d8d3734",
         x86_64_linux: "7255cf6131313601c06b6c68d97677f951895a42fb5114605873ef9ca0d08a69"

  on_macos do
    depends_on arch: :arm64
    depends_on macos: :sequoia
  end

  url "https://github.com/strands-agents/box/releases/download/v#{version}/box-cli-v#{version}-#{arch}-#{os}.tar.gz"
  name "Strands Box"
  desc "Sandbox for running AI coding agents under a policy"
  homepage "https://github.com/strands-agents/box"

  livecheck do
    url :url
    strategy :github_latest
  end

  # box finds its helpers and resources next to its real path in the Caskroom.
  binary "box"

  # ~/.strands/box holds the user's profiles and run history.
  zap :not_required

  caveats <<~EOS
    box sends usage telemetry to telemetry.strandsagents.com unless you opt out. To opt out, run:
      box telemetry off
    To learn more:
      https://github.com/strands-agents/box/blob/main/CLI_TELEMETRY.md
  EOS
end
