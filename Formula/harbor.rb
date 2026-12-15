# harbor: a terminal UI for Docker that explains what it shows.
# https://github.com/arthurdaquinosilva/harbor
class Harbor < Formula
  desc "Terminal UI for Docker that explains what it shows"
  homepage "https://github.com/arthurdaquinosilva/harbor"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/arthurdaquinosilva/harbor/releases/download/v0.2.0/harbor-darwin-arm64"
      sha256 "7a39cfaf95847d68d7a789938452c698a681b6442a4785339016922b333069c1"
    end
    on_intel do
      url "https://github.com/arthurdaquinosilva/harbor/releases/download/v0.2.0/harbor-darwin-amd64"
      sha256 "65c53249549b85801402fafbe7fc7353d982342b74e65794fe04cf2e49ecfdd6"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/arthurdaquinosilva/harbor/releases/download/v0.2.0/harbor-linux-arm64"
      sha256 "67e3766ae037de914250813bfa184ea2a7ead31a30d3f265ceb972e5d0f37dc1"
    end
    on_intel do
      url "https://github.com/arthurdaquinosilva/harbor/releases/download/v0.2.0/harbor-linux-amd64"
      sha256 "37925f1aacee3ecb7ed1d8a6d3ea3246b637e4f43a15de4b5cd0810338ea3735"
    end
  end

  resource "man" do
    url "https://raw.githubusercontent.com/arthurdaquinosilva/harbor/v0.2.0/docs/harbor.1"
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
