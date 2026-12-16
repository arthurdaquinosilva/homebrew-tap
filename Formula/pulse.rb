# pulse: a system monitor for macOS and Linux that explains what it shows.
# https://github.com/arthurdaquinosilva/pulse
class Pulse < Formula
  desc "System monitor for the terminal that explains what it shows"
  homepage "https://github.com/arthurdaquinosilva/pulse"
  license "MIT"

  on_macos do
    depends_on macos: :ventura

    on_arm do
      url "https://github.com/arthurdaquinosilva/pulse/releases/download/v0.6.1/pulse-darwin-arm64"
      sha256 "cb28cdb25aa05bdf1be37ab967ccebb5cd32169e60c7748c1801bc8f5aee474c"
    end
    on_intel do
      url "https://github.com/arthurdaquinosilva/pulse/releases/download/v0.6.1/pulse-darwin-amd64"
      sha256 "41fa9ee4a71e1e3a7c3c20c388c0ba9d92fa8ebf3a1db0357c82a33e3e25d14f"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/arthurdaquinosilva/pulse/releases/download/v0.6.1/pulse-linux-arm64"
      sha256 "2b048982dd9f41737a16510a3473d41225ca144224b1b25a9053ab54d357539b"
    end
    on_intel do
      url "https://github.com/arthurdaquinosilva/pulse/releases/download/v0.6.1/pulse-linux-amd64"
      sha256 "3061c8c274dd895e86c31024a68ee01d2b6b502f55c21cf9a845d45b1b47e2dd"
    end
  end

  resource "man" do
    url "https://raw.githubusercontent.com/arthurdaquinosilva/pulse/v0.6.1/docs/pulse.1"
    sha256 "2db226b5b2bbf1bf9033a02f1ba5447c07af5c0f23befbf9199e039cc083b866"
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
