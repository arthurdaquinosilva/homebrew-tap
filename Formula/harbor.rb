# harbor: a terminal UI for Docker that explains what it shows.
# https://github.com/arthurdaquinosilva/harbor
class Harbor < Formula
  desc "Terminal UI for Docker that explains what it shows"
  homepage "https://github.com/arthurdaquinosilva/harbor"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/arthurdaquinosilva/harbor/releases/download/v0.1.0/harbor-darwin-arm64"
      sha256 "9c8e3f82c65fe97a1645adc0b41975530cd77555d1453ef42d4195b8c957400c"
    end
    on_intel do
      url "https://github.com/arthurdaquinosilva/harbor/releases/download/v0.1.0/harbor-darwin-amd64"
      sha256 "953d803a1d8131a5b81e8dbc90680057437cf0fdc3239fe9ce3fa3fddab4459b"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/arthurdaquinosilva/harbor/releases/download/v0.1.0/harbor-linux-arm64"
      sha256 "0a29ec10dc2417f4ae9f4f4dbf63670aac76da4f968e3fdf610dc1ede68c871c"
    end
    on_intel do
      url "https://github.com/arthurdaquinosilva/harbor/releases/download/v0.1.0/harbor-linux-amd64"
      sha256 "95fa367eb769a6762b335bd8d9230e8318a49ed1bf815f5410c2992d8e9ce602"
    end
  end

  resource "man" do
    url "https://raw.githubusercontent.com/arthurdaquinosilva/harbor/v0.1.0/docs/harbor.1"
    sha256 "6f0f035e8b996f4abdc4fcde502f1575f414ffd2a500a0abf366ca50521daa0d"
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
