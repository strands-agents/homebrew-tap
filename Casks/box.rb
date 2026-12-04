cask "box" do
  arch arm: "aarch64", intel: "x86_64"
  os macos: "apple-darwin", linux: "unknown-linux-gnu"

  version "0.4.0"
  sha256 arm:          "8e2b21ffc9f9a027b29b68b989bbee4ed28c0e1c5fef6b44d5e6bb306b4143ed",
         arm64_linux:  "ad48583426c9e2706125ecfffa608e5055b35256594928b0edde003bf04b4658",
         x86_64_linux: "1ebf71c581366eaab73d8b5a78e332209cb7f877cf8390815ca0ad2492d2065b"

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
