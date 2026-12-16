# harbor: a terminal UI for Docker that explains what it shows.
# https://github.com/arthurdaquinosilva/harbor
class Harbor < Formula
  desc "Terminal UI for Docker that explains what it shows"
  homepage "https://github.com/arthurdaquinosilva/harbor"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/arthurdaquinosilva/harbor/releases/download/v0.2.1/harbor-darwin-arm64"
      sha256 "f835705d0f9dc3196e2b3fc40f355b3eeb76d4daf9e5a6f4e4c5a124faf5ba19"
    end
    on_intel do
      url "https://github.com/arthurdaquinosilva/harbor/releases/download/v0.2.1/harbor-darwin-amd64"
      sha256 "7c70ceebba15375eb59260e55e80cd5da3a7b93f9f9d93845e30a2c63940875a"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/arthurdaquinosilva/harbor/releases/download/v0.2.1/harbor-linux-arm64"
      sha256 "8f5b7ba92b806d0e3e669555e5fe16498218b37178b542ef39795b7c0c839826"
    end
    on_intel do
      url "https://github.com/arthurdaquinosilva/harbor/releases/download/v0.2.1/harbor-linux-amd64"
      sha256 "3b8c100ed3bfaf8368e5722f948f105b5c0fdf987895f2a2f06f4c53d5ae02bf"
    end
  end

  resource "man" do
    url "https://raw.githubusercontent.com/arthurdaquinosilva/harbor/v0.2.1/docs/harbor.1"
    sha256 "45f08b735441edd96ee0e00c57f4199fbc5ba70f0c64c642b26498ac33377c68"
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
