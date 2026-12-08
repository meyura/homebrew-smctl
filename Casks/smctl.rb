cask "smctl" do
  version "0.2.4"
  sha256 :no_check

  url "https://github.com/leaperone/smctl/releases/download/v#{version}/smctl-#{version}-arm64.zip"
  name "smctl"
  desc "Apple Silicon SMC fan control and telemetry CLI"
  homepage "https://github.com/leaperone/smctl"

  livecheck do
    url :url
    strategy :github_latest
  end

  binary "smctl-#{version}-arm64/smctl"
  binary "smctl-#{version}-arm64/smctld"
end
