# grove: a terminal UI for git that explains what it shows.
# https://github.com/arthurdaquinosilva/grove
class Grove < Formula
  desc "Terminal UI for git that explains what it shows"
  homepage "https://github.com/arthurdaquinosilva/grove"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/arthurdaquinosilva/grove/releases/download/v0.8.0/grove-darwin-arm64"
      sha256 "27a0ef36ff855e3363133184c3bc14a225eab01c92f31320f72c42524c0c28f1"
    end
    on_intel do
      url "https://github.com/arthurdaquinosilva/grove/releases/download/v0.8.0/grove-darwin-amd64"
      sha256 "664486e32c40bf01d76e6b6ad00cc7f506b88cc62ba6f69d6ddbbc3a22dcb4d9"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/arthurdaquinosilva/grove/releases/download/v0.8.0/grove-linux-arm64"
      sha256 "35b6e3f727ba8760dcc942036a01cd1f84043c933ed7e0b4b2cdd498250e6af3"
    end
    on_intel do
      url "https://github.com/arthurdaquinosilva/grove/releases/download/v0.8.0/grove-linux-amd64"
      sha256 "17bdfa433a2b8b932ca5a5825ba11ce4e78df7280d9f9676626ca5fba952d203"
    end
  end

  resource "man" do
    url "https://raw.githubusercontent.com/arthurdaquinosilva/grove/v0.8.0/docs/grove.1"
    sha256 "20ba7484307fdaf50ae836f5620feab43fb1926ceb65424b4683afa09bc212ac"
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
