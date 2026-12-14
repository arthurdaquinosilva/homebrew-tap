# grove: a terminal UI for git that explains what it shows.
# https://github.com/arthurdaquinosilva/grove
class Grove < Formula
  desc "Terminal UI for git that explains what it shows"
  homepage "https://github.com/arthurdaquinosilva/grove"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/arthurdaquinosilva/grove/releases/download/v0.6.1/grove-darwin-arm64"
      sha256 "9a0ce412c294e662ddc513d3b746f93613de61427b5647b47dc418a537f97a7d"
    end
    on_intel do
      url "https://github.com/arthurdaquinosilva/grove/releases/download/v0.6.1/grove-darwin-amd64"
      sha256 "d5d068dab1f4a3c4256d59cc357cb25537a241ba80a836e2122e85931639837a"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/arthurdaquinosilva/grove/releases/download/v0.6.1/grove-linux-arm64"
      sha256 "045b5d744b9033ad85871e14d003747838524d8cf7dff55bae7c6aa691dd9542"
    end
    on_intel do
      url "https://github.com/arthurdaquinosilva/grove/releases/download/v0.6.1/grove-linux-amd64"
      sha256 "20952f695b13c5ff5e90236591cba8b3e7aee0b5c93dbfa4cac4992f8f3e63cf"
    end
  end

  resource "man" do
    url "https://raw.githubusercontent.com/arthurdaquinosilva/grove/v0.6.1/docs/grove.1"
    sha256 "dd809109992119b30e762b6ee62e02607586788090d1672dd87b79afa686b736"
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
