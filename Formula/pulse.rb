# pulse: a system monitor for macOS and Linux that explains what it shows.
# https://github.com/arthurdaquinosilva/pulse
class Pulse < Formula
  desc "System monitor for the terminal that explains what it shows"
  homepage "https://github.com/arthurdaquinosilva/pulse"
  license "MIT"

  on_macos do
    depends_on macos: :ventura

    on_arm do
      url "https://github.com/arthurdaquinosilva/pulse/releases/download/v0.7.1/pulse-darwin-arm64"
      sha256 "0880f7295c78291fbfb48a6843a3b0a137c9afe905e48fc6bfdcacf91e4b002c"
    end
    on_intel do
      url "https://github.com/arthurdaquinosilva/pulse/releases/download/v0.7.1/pulse-darwin-amd64"
      sha256 "7e2293338139e1db257459f82fd083dfeca30636409552fbd9fec97570974b32"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/arthurdaquinosilva/pulse/releases/download/v0.7.1/pulse-linux-arm64"
      sha256 "252c653f2c9cbc83b59a3ebf60157e49dbcc54b6502308db77743186fe30f25b"
    end
    on_intel do
      url "https://github.com/arthurdaquinosilva/pulse/releases/download/v0.7.1/pulse-linux-amd64"
      sha256 "8708c5928a2ba04ab31b3f5f1a0b45aeeeaa4abbd62f257ef14ee902b05088bd"
    end
  end

  resource "man" do
    url "https://raw.githubusercontent.com/arthurdaquinosilva/pulse/v0.7.1/docs/pulse.1"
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
