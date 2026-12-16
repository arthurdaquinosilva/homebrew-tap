# grove: a terminal UI for git that explains what it shows.
# https://github.com/arthurdaquinosilva/grove
class Grove < Formula
  desc "Terminal UI for git that explains what it shows"
  homepage "https://github.com/arthurdaquinosilva/grove"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/arthurdaquinosilva/grove/releases/download/v0.7.0/grove-darwin-arm64"
      sha256 "59a4fa0bfeb00d8f8003399215e7be5842080eea3ad9ce0065a5995814c37ac6"
    end
    on_intel do
      url "https://github.com/arthurdaquinosilva/grove/releases/download/v0.7.0/grove-darwin-amd64"
      sha256 "036f08140c6c83d3434ce86952c5eeabcf21ccc51fc680d3af33120142940e6e"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/arthurdaquinosilva/grove/releases/download/v0.7.0/grove-linux-arm64"
      sha256 "182adc449fcb662ecf60502068ca0fe01fdab198d6850bffef26963ebd38cbea"
    end
    on_intel do
      url "https://github.com/arthurdaquinosilva/grove/releases/download/v0.7.0/grove-linux-amd64"
      sha256 "f9d61a28ce34af459a32fd723ad486345bb529f1c55030c64431cf80284af8f8"
    end
  end

  resource "man" do
    url "https://raw.githubusercontent.com/arthurdaquinosilva/grove/v0.7.0/docs/grove.1"
    sha256 "ebf71b7b6ec0d5065ba1d9a5223d7700af69e704b410d478ff9ecb2fa3f7e1ed"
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
