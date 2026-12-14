# grove: a terminal UI for git that explains what it shows.
# https://github.com/arthurdaquinosilva/grove
class Grove < Formula
  desc "Terminal UI for git that explains what it shows"
  homepage "https://github.com/arthurdaquinosilva/grove"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/arthurdaquinosilva/grove/releases/download/v0.5.1/grove-darwin-arm64"
      sha256 "34e1ad6f3e512ed748ae7bb757b91ca93412623a3405cbb79e8540e268e2f7e6"
    end
    on_intel do
      url "https://github.com/arthurdaquinosilva/grove/releases/download/v0.5.1/grove-darwin-amd64"
      sha256 "8cf46731b5cbfb4a26f9b30dda113c5df77a0fc8a2a7e474849f56f6d38469db"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/arthurdaquinosilva/grove/releases/download/v0.5.1/grove-linux-arm64"
      sha256 "4d4690d2c9f1da370a24c86e5f6fbe98a9f81e73a1e8a980c97324324651fb47"
    end
    on_intel do
      url "https://github.com/arthurdaquinosilva/grove/releases/download/v0.5.1/grove-linux-amd64"
      sha256 "4bec6e2dae1df1dc97589dd2b41d800503bc5542ee8cb81515c3baefe9b16a41"
    end
  end

  resource "man" do
    url "https://raw.githubusercontent.com/arthurdaquinosilva/grove/v0.5.1/docs/grove.1"
    sha256 "8cf2fee94ac68c198f2cf5c48cde04a44a4c3c77672205f3226d10217e61f4ab"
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
