cask "smctl" do
  version "0.2.4"
  sha256 "a9bac1c53b12ffb0c29765a9e34644bcb536f76bf046e0d7ae1dae7133420b36"

  url "https://github.com/leaperone/smctl/releases/download/v#{version}/smctl-#{version}-arm64.zip"
  name "smctl"
  desc "Apple Silicon SMC fan control and telemetry CLI (prebuilt binary)"
  homepage "https://github.com/leaperone/smctl"

  livecheck do
    url :url
    strategy :github_latest
  end

  binary "smctl-#{version}-arm64/smctl"
  binary "smctl-#{version}-arm64/smctld"

  postflight do
    system_command "#{staged_path}/smctl-#{version}-arm64/smctl",
                   args: ["daemon", "install"],
                   sudo: true
  end

  uninstall script: {
    executable:   "#{staged_path}/smctl-#{version}-arm64/smctl",
    args:         ["daemon", "uninstall"],
    sudo:         true,
    must_succeed: false,
  }
end
