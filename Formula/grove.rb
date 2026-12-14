# grove: a terminal UI for git that explains what it shows.
# https://github.com/arthurdaquinosilva/grove
class Grove < Formula
  desc "Terminal UI for git that explains what it shows"
  homepage "https://github.com/arthurdaquinosilva/grove"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/arthurdaquinosilva/grove/releases/download/v0.5.0/grove-darwin-arm64"
      sha256 "6cb93eaa01e37567589adde85c59ec7b5dbb7201dfd24cef11a58c9930851d8b"
    end
    on_intel do
      url "https://github.com/arthurdaquinosilva/grove/releases/download/v0.5.0/grove-darwin-amd64"
      sha256 "d4ccfad26544d4695bef4fd4ed69d4d041499fc2d57f0fa7af8055ded2e61368"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/arthurdaquinosilva/grove/releases/download/v0.5.0/grove-linux-arm64"
      sha256 "3970495a207747610a747f517f5c13f94568e25b3d579be90acfd8632c82776b"
    end
    on_intel do
      url "https://github.com/arthurdaquinosilva/grove/releases/download/v0.5.0/grove-linux-amd64"
      sha256 "e50ca815acbd87f968c804a1754dfd9e1e04f31408c62a06f5fb8cb474c444c2"
    end
  end

  resource "man" do
    url "https://raw.githubusercontent.com/arthurdaquinosilva/grove/v0.5.0/docs/grove.1"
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
