# pulse: a system monitor for macOS and Linux that explains what it shows.
# https://github.com/arthurdaquinosilva/pulse
class Pulse < Formula
  desc "System monitor for the terminal that explains what it shows"
  homepage "https://github.com/arthurdaquinosilva/pulse"
  license "MIT"

  on_macos do
    depends_on macos: :ventura

    on_arm do
      url "https://github.com/arthurdaquinosilva/pulse/releases/download/v0.9.0/pulse-darwin-arm64"
      sha256 "7594a519e4acb01ffcd91cc1166e1aa7c25691d34b4d711a596ab818fdb1c751"
    end
    on_intel do
      url "https://github.com/arthurdaquinosilva/pulse/releases/download/v0.9.0/pulse-darwin-amd64"
      sha256 "a5763aa2dc24fd0d64383a6dfe4964d6b63c285fb7780157df216f229368b1f4"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/arthurdaquinosilva/pulse/releases/download/v0.9.0/pulse-linux-arm64"
      sha256 "e30058371187ddc3108f350693d506cab4e81ce070eae9b4d2275286f1fc1d31"
    end
    on_intel do
      url "https://github.com/arthurdaquinosilva/pulse/releases/download/v0.9.0/pulse-linux-amd64"
      sha256 "7756e691e017497076b4397a3640543f0e1ad3eb471add5e90dba65cc94c33da"
    end
  end

  resource "man" do
    url "https://raw.githubusercontent.com/arthurdaquinosilva/pulse/v0.9.0/docs/pulse.1"
    sha256 "ad1318a2636c8a728df8866ccbec086bffdab95622278939e2408b649c27f4b1"
  end

  def install
    bin.install Dir["pulse-*"].first => "pulse"
    chmod 0755, bin/"pulse"
    generate_completions_from_executable(bin/"pulse", "completion")
    resource("man").stage { man1.install "pulse.1" }
  end

  test do
    assert_match "pulse v#{version}", shell_output("#{bin}/pulse --version")
    assert_match "complete", shell_output("#{bin}/pulse completion bash")
  end
end
