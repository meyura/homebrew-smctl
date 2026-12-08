cask "smctl" do
  version "0.2.4"
  sha256 :no_check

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

  postflight_steps do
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
