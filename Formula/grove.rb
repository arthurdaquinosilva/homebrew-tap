# grove: a terminal UI for git that explains what it shows.
# https://github.com/arthurdaquinosilva/grove
class Grove < Formula
  desc "Terminal UI for git that explains what it shows"
  homepage "https://github.com/arthurdaquinosilva/grove"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/arthurdaquinosilva/grove/releases/download/v0.6.2/grove-darwin-arm64"
      sha256 "71cc1a0fad640e05bcb1720d099e67ca09c01fe695031ca7eee633605ed7af4a"
    end
    on_intel do
      url "https://github.com/arthurdaquinosilva/grove/releases/download/v0.6.2/grove-darwin-amd64"
      sha256 "4356e4f488570a5c07c37eb458aba2c664872fb6f9d887b8cfa089e0b6e68215"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/arthurdaquinosilva/grove/releases/download/v0.6.2/grove-linux-arm64"
      sha256 "7a11dfb9b5761e62eed0de07fabb554c3603872604340ccbfeeb47d0c76ca5b9"
    end
    on_intel do
      url "https://github.com/arthurdaquinosilva/grove/releases/download/v0.6.2/grove-linux-amd64"
      sha256 "e2e7ad2a562cfe34cb4257c7e3f3679f1c0b5834c779ae065d0573f741281243"
    end
  end

  resource "man" do
    url "https://raw.githubusercontent.com/arthurdaquinosilva/grove/v0.6.2/docs/grove.1"
    sha256 "ba36955a57094c2eada2295cb586f70b5505543ccaf27a55765c8e992c35043d"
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
