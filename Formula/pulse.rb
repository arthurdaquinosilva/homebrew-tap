# pulse: a system monitor for macOS and Linux that explains what it shows.
# https://github.com/arthurdaquinosilva/pulse
class Pulse < Formula
  desc "System monitor for the terminal that explains what it shows"
  homepage "https://github.com/arthurdaquinosilva/pulse"
  license "MIT"

  on_macos do
    depends_on macos: :ventura

    on_arm do
      url "https://github.com/arthurdaquinosilva/pulse/releases/download/v0.7.2/pulse-darwin-arm64"
      sha256 "5d68a5d87727329e79ace265098c37d7db06fb8cf9b20ba878ca1f10fd2e6e49"
    end
    on_intel do
      url "https://github.com/arthurdaquinosilva/pulse/releases/download/v0.7.2/pulse-darwin-amd64"
      sha256 "e12f139d79f3e7aad886f875324c7466def171d73804106299245a1d4b224ef9"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/arthurdaquinosilva/pulse/releases/download/v0.7.2/pulse-linux-arm64"
      sha256 "02060f1c6ece64b6c5fa5d808ffc075ec7408079f5c4445a62d0c9038aa43567"
    end
    on_intel do
      url "https://github.com/arthurdaquinosilva/pulse/releases/download/v0.7.2/pulse-linux-amd64"
      sha256 "fa2b5a1f21b7e483a9b10d81194ab1f56b1aed2972ecd314b4ca7f6cd0fc999f"
    end
  end

  resource "man" do
    url "https://raw.githubusercontent.com/arthurdaquinosilva/pulse/v0.7.2/docs/pulse.1"
    sha256 "89fc477d617c2d527f3d4ff2dad53fb0a8ab92221a9ef59490c1be9b27e2555c"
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
