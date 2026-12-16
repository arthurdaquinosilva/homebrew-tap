# plumb: follow a connection through every layer, and say what is wrong.
# https://github.com/arthurdaquinosilva/plumb
class Plumb < Formula
  desc "Terminal UI that follows a connection through every layer and explains it"
  homepage "https://github.com/arthurdaquinosilva/plumb"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/arthurdaquinosilva/plumb/releases/download/v0.1.0/plumb-darwin-arm64"
      sha256 "5f4e11fe144800d8e1c06689f2ab2ef1fa9b57e11265fb01d51bab9c4268e861"
    end
    on_intel do
      url "https://github.com/arthurdaquinosilva/plumb/releases/download/v0.1.0/plumb-darwin-amd64"
      sha256 "a518d8a1e0e0f0f1929bfffded0bf57ffef05526f6fda930c7f72545be2d050e"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/arthurdaquinosilva/plumb/releases/download/v0.1.0/plumb-linux-arm64"
      sha256 "c6bf14cf00d56fe5828ee3015443e0c129b89778b8e21c044f3a2fb4d99ff4f6"
    end
    on_intel do
      url "https://github.com/arthurdaquinosilva/plumb/releases/download/v0.1.0/plumb-linux-amd64"
      sha256 "7e9b8a96db775f6cbdcc958d390271b8e2245a869db8b322c0e82852d64b5ba8"
    end
  end

  resource "man" do
    url "https://raw.githubusercontent.com/arthurdaquinosilva/plumb/v0.1.0/docs/plumb.1"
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
