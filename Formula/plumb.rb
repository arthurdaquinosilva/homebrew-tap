# plumb: follow a connection through every layer, and say what is wrong.
# https://github.com/arthurdaquinosilva/plumb
class Plumb < Formula
  desc "Terminal UI that follows a connection through every layer and explains it"
  homepage "https://github.com/arthurdaquinosilva/plumb"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/arthurdaquinosilva/plumb/releases/download/v0.2.0/plumb-darwin-arm64"
      sha256 "ed342c1f0ce56ddd71bd6f2ab175af00cadafde1c9e62216df5fb08b0c6c0c02"
    end
    on_intel do
      url "https://github.com/arthurdaquinosilva/plumb/releases/download/v0.2.0/plumb-darwin-amd64"
      sha256 "e0cf8cbd354f84e1e8f1e970f6abb5bee6b0faa40b46197e7f97fa107caff219"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/arthurdaquinosilva/plumb/releases/download/v0.2.0/plumb-linux-arm64"
      sha256 "59feef2a682260576e6cb374a6ebf470079e135b128d7d0355663615fbdc1d4b"
    end
    on_intel do
      url "https://github.com/arthurdaquinosilva/plumb/releases/download/v0.2.0/plumb-linux-amd64"
      sha256 "5735b903f932e7a9c7c4fea55e756022a0d4d1316632d812625de1c70d1102c2"
    end
  end

  resource "man" do
    url "https://raw.githubusercontent.com/arthurdaquinosilva/plumb/v0.2.0/docs/plumb.1"
    sha256 "de89e3006b97dbcf72050223254fc1ee787690cbb118a4d76b78657610e2442a"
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
