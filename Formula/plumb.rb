# plumb: follow a connection through every layer, and say what is wrong.
# https://github.com/arthurdaquinosilva/plumb
class Plumb < Formula
  desc "Terminal UI that follows a connection through every layer and explains it"
  homepage "https://github.com/arthurdaquinosilva/plumb"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/arthurdaquinosilva/plumb/releases/download/v0.1.1/plumb-darwin-arm64"
      sha256 "308e866bed2cc130e1c6e0379408144db9e36f25c754ab8d17e44c4d8b9e76f9"
    end
    on_intel do
      url "https://github.com/arthurdaquinosilva/plumb/releases/download/v0.1.1/plumb-darwin-amd64"
      sha256 "b0ffdca33d5c702bda2a35bac7ed2c88ca60e515d9c44964a2815215414c828b"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/arthurdaquinosilva/plumb/releases/download/v0.1.1/plumb-linux-arm64"
      sha256 "7a2d1e5ff9d778dbffd841ebe94aac37b268c476032e32e02e3f25a5b9fb3257"
    end
    on_intel do
      url "https://github.com/arthurdaquinosilva/plumb/releases/download/v0.1.1/plumb-linux-amd64"
      sha256 "2dd14c51cdf02de5c5c13164fdca6b01790e2de5bbb74f4ba8050677716d26e4"
    end
  end

  resource "man" do
    url "https://raw.githubusercontent.com/arthurdaquinosilva/plumb/v0.1.1/docs/plumb.1"
    sha256 "9a9952112b6550b00868be92df7b91c4b2c0330bebc61d68a894e5e564765ba3"
  end

  def install
    bin.install Dir["plumb-*"].first => "plumb"
    chmod 0755, bin/"plumb"
    generate_completions_from_executable(bin/"plumb", "completion")
    resource("man").stage { man1.install "plumb.1" }
  end

  test do
    assert_match "plumb v#{version}", shell_output("#{bin}/plumb --version")
    assert_match "complete", shell_output("#{bin}/plumb completion bash")
  end
end
