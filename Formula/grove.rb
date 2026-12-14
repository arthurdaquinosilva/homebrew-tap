# grove: a terminal UI for git that explains what it shows.
# https://github.com/arthurdaquinosilva/grove
class Grove < Formula
  desc "Terminal UI for git that explains what it shows"
  homepage "https://github.com/arthurdaquinosilva/grove"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/arthurdaquinosilva/grove/releases/download/v0.6.0/grove-darwin-arm64"
      sha256 "c9b220e9b0023a93b548286079ce13b45cf844c19f81d8a142a798670af37b36"
    end
    on_intel do
      url "https://github.com/arthurdaquinosilva/grove/releases/download/v0.6.0/grove-darwin-amd64"
      sha256 "f2f60eba10a1940b58fe3e56756a347057a1e229329f7f5d2b7b0864beffae4e"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/arthurdaquinosilva/grove/releases/download/v0.6.0/grove-linux-arm64"
      sha256 "c07fb821d9b06ce7beec3bd03c1be8d1299c80f3deb4673c36bf62d9d70fc16f"
    end
    on_intel do
      url "https://github.com/arthurdaquinosilva/grove/releases/download/v0.6.0/grove-linux-amd64"
      sha256 "34b6772631a09b02f65ca97defb4ddb9a840f0a5686e5d57e77189fb97aef504"
    end
  end

  resource "man" do
    url "https://raw.githubusercontent.com/arthurdaquinosilva/grove/v0.6.0/docs/grove.1"
    sha256 "658adc4234f1e464a0ea5c3f8dfa7f1fee9fbd9f74fd22d6f76036ef733dd35a"
  end

  def install
    bin.install Dir["grove-*"].first => "grove"
    resource("man").stage { man1.install "grove.1" }
  end

  test do
    assert_match "grove v#{version}", shell_output("#{bin}/grove --version")
    system "git", "init", "-q", testpath/"r"
    assert_match "git", shell_output("#{bin}/grove doctor #{testpath}/r")
  end
end
