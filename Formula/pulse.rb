# pulse: a system monitor for macOS and Linux that explains what it shows.
# https://github.com/arthurdaquinosilva/pulse
class Pulse < Formula
  desc "System monitor for the terminal that explains what it shows"
  homepage "https://github.com/arthurdaquinosilva/pulse"
  license "MIT"

  on_macos do
    depends_on macos: :ventura

    on_arm do
      url "https://github.com/arthurdaquinosilva/pulse/releases/download/v0.7.0/pulse-darwin-arm64"
      sha256 "0c4db473c40461b17bd5e521ae844cc2086e7d3f7e0209822a3e126f7577d4cf"
    end
    on_intel do
      url "https://github.com/arthurdaquinosilva/pulse/releases/download/v0.7.0/pulse-darwin-amd64"
      sha256 "2199309f25198a6c27820d68b2fb48124323691e4d078bd849a33e06dab9c8e5"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/arthurdaquinosilva/pulse/releases/download/v0.7.0/pulse-linux-arm64"
      sha256 "17a89eb0ef457ca0adc081f9a4ae7d8d0ca6bf305046277b27c1920e7bc13594"
    end
    on_intel do
      url "https://github.com/arthurdaquinosilva/pulse/releases/download/v0.7.0/pulse-linux-amd64"
      sha256 "c835cabcb7368fe60b2e4abc6c6a05bea0fc71f336250160c6eda3cd9324f2e4"
    end
  end

  resource "man" do
    url "https://raw.githubusercontent.com/arthurdaquinosilva/pulse/v0.7.0/docs/pulse.1"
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
