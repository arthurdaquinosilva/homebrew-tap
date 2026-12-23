# pulse: a system monitor for macOS and Linux that explains what it shows.
# https://github.com/arthurdaquinosilva/pulse
class Pulse < Formula
  desc "System monitor for the terminal that explains what it shows"
  homepage "https://github.com/arthurdaquinosilva/pulse"
  license "MIT"

  on_macos do
    depends_on macos: :ventura

    on_arm do
      url "https://github.com/arthurdaquinosilva/pulse/releases/download/v0.8.0/pulse-darwin-arm64"
      sha256 "987146f7093b8095578ec6ddeabe417e9aa14a15431d1d5d5b59bfbab50caecc"
    end
    on_intel do
      url "https://github.com/arthurdaquinosilva/pulse/releases/download/v0.8.0/pulse-darwin-amd64"
      sha256 "c98075056cdfcf6087b8b153f91a9a112d318a67ab2831044849ae88c4346d7c"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/arthurdaquinosilva/pulse/releases/download/v0.8.0/pulse-linux-arm64"
      sha256 "01834db344b1a8ef5d2e4c5d9b9c656e4f07d8cde7210409f906c3710189fb92"
    end
    on_intel do
      url "https://github.com/arthurdaquinosilva/pulse/releases/download/v0.8.0/pulse-linux-amd64"
      sha256 "88c517298dc7cb3c20e7b296c2d8e85ecefd2d38fec95c809c2d4d86290ebeec"
    end
  end

  resource "man" do
    url "https://raw.githubusercontent.com/arthurdaquinosilva/pulse/v0.8.0/docs/pulse.1"
    sha256 "8d4470bc58426f753270a8bc60f5da75197999bf1ded17e11458e0eaaeb93b83"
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
