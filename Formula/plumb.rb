# plumb: follow a connection through every layer, and say what is wrong.
# https://github.com/arthurdaquinosilva/plumb
class Plumb < Formula
  desc "Terminal UI that follows a connection through every layer and explains it"
  homepage "https://github.com/arthurdaquinosilva/plumb"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/arthurdaquinosilva/plumb/releases/download/v0.1.3/plumb-darwin-arm64"
      sha256 "3c56ecbe39db6b54cc0e95a1a3b8631f6158fd93cea26a11a5e07232cd9103c7"
    end
    on_intel do
      url "https://github.com/arthurdaquinosilva/plumb/releases/download/v0.1.3/plumb-darwin-amd64"
      sha256 "5d64a058b4013c73f637e2a741e867061842c25845b40fc394011fc668722215"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/arthurdaquinosilva/plumb/releases/download/v0.1.3/plumb-linux-arm64"
      sha256 "2e8d506e2a4d9019ae1d15857483008fc498eacaf66425dd28415acfa5c87b1e"
    end
    on_intel do
      url "https://github.com/arthurdaquinosilva/plumb/releases/download/v0.1.3/plumb-linux-amd64"
      sha256 "3f8d867623edfb901655ef56ee08120ada7e86d39e96a3c2725b51f8bacf3061"
    end
  end

  resource "man" do
    url "https://raw.githubusercontent.com/arthurdaquinosilva/plumb/v0.1.3/docs/plumb.1"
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
