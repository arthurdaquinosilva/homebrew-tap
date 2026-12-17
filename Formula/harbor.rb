# harbor: a terminal UI for Docker that explains what it shows.
# https://github.com/arthurdaquinosilva/harbor
class Harbor < Formula
  desc "Terminal UI for Docker that explains what it shows"
  homepage "https://github.com/arthurdaquinosilva/harbor"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/arthurdaquinosilva/harbor/releases/download/v0.3.1/harbor-darwin-arm64"
      sha256 "c2708fd08b87739ae8f2e23df01ab0ff21ed301d327531ddd4254d75bffcc9b4"
    end
    on_intel do
      url "https://github.com/arthurdaquinosilva/harbor/releases/download/v0.3.1/harbor-darwin-amd64"
      sha256 "452e5f9d4bd459ab41439ee7c3c78b0d57274799a67110320e0376772cfc2310"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/arthurdaquinosilva/harbor/releases/download/v0.3.1/harbor-linux-arm64"
      sha256 "6bf7c1147e1147ece514b007f36fa06e71ae46324569e88d1226c251e66bcf54"
    end
    on_intel do
      url "https://github.com/arthurdaquinosilva/harbor/releases/download/v0.3.1/harbor-linux-amd64"
      sha256 "d6e7219582a0be8ac14bafb3cfdf1f917b5679048d9aa8c4f4fdc8f6073b677c"
    end
  end

  resource "man" do
    url "https://raw.githubusercontent.com/arthurdaquinosilva/harbor/v0.3.1/docs/harbor.1"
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
