# harbor: a terminal UI for Docker that explains what it shows.
# https://github.com/arthurdaquinosilva/harbor
class Harbor < Formula
  desc "Terminal UI for Docker that explains what it shows"
  homepage "https://github.com/arthurdaquinosilva/harbor"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/arthurdaquinosilva/harbor/releases/download/v0.3.0/harbor-darwin-arm64"
      sha256 "478e8aa07c9da6786d5aa22f687f0b5d54dd96803ac248346bc719b8dd990344"
    end
    on_intel do
      url "https://github.com/arthurdaquinosilva/harbor/releases/download/v0.3.0/harbor-darwin-amd64"
      sha256 "620f3d7ff88a79f4efb66535940305ef68c46a338bd4a84b20b5118214336338"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/arthurdaquinosilva/harbor/releases/download/v0.3.0/harbor-linux-arm64"
      sha256 "86a1efb28b3d27e16ad50d33a211bb52e7bec4f3e357c8bf1024bc4b760c04b4"
    end
    on_intel do
      url "https://github.com/arthurdaquinosilva/harbor/releases/download/v0.3.0/harbor-linux-amd64"
      sha256 "099fb3d9ab92c289cff5854e8f3f8179f385bcf59f4eb349f925b7793513f4ae"
    end
  end

  resource "man" do
    url "https://raw.githubusercontent.com/arthurdaquinosilva/harbor/v0.3.0/docs/harbor.1"
    sha256 "cfcf80277b91180213ee405778caebf4ff1f2a488bd487a04aca0f82fdd2f0e8"
  end

  def install
    bin.install Dir["harbor-*"].first => "harbor"
    chmod 0755, bin/"harbor"
    generate_completions_from_executable(bin/"harbor", "completion")
    resource("man").stage { man1.install "harbor.1" }
  end

  test do
    assert_match "harbor v#{version}", shell_output("#{bin}/harbor --version")
    assert_match "complete", shell_output("#{bin}/harbor completion bash")
  end
end
