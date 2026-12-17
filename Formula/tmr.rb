# tmr: a time tracker for the terminal.
# https://github.com/arthurdaquinosilva/tmr
class Tmr < Formula
  desc "Time tracker for the terminal, with reports, timesheets and deadlines"
  homepage "https://github.com/arthurdaquinosilva/tmr"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/arthurdaquinosilva/tmr/releases/download/v2.0.0/tmr-darwin-arm64"
      sha256 "9b7294f0b17d74ed4be53d3a65155ab0ce7a574d3a0e1792897c529ad0e47003"
    end
    on_intel do
      url "https://github.com/arthurdaquinosilva/tmr/releases/download/v2.0.0/tmr-darwin-amd64"
      sha256 "6ae65f43f2b7b2df9cbe19070578318358564d2495c30d5315a571ac499d7175"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/arthurdaquinosilva/tmr/releases/download/v2.0.0/tmr-linux-arm64"
      sha256 "db68e2d5f5226a3a277e711296eb7b0465c04f949a57c9daa1cc6dcae6e73dbe"
    end
    on_intel do
      url "https://github.com/arthurdaquinosilva/tmr/releases/download/v2.0.0/tmr-linux-amd64"
      sha256 "445b2108b354ab607acc105526862deb8484165b8d3d79862bab2db4d8a260a7"
    end
  end

  resource "man" do
    url "https://raw.githubusercontent.com/arthurdaquinosilva/tmr/v2.0.0/docs/tmr.1"
    sha256 "70d071fb6377f2cf01a1dc3f70ebc8e7887ff844f327610d54d0bc9f23b70a71"
  end

  def install
    bin.install Dir["tmr-*"].first => "tmr"
    resource("man").stage { man1.install "tmr.1" }
    chmod 0755, bin/"tmr" # a download is not executable, and the next line runs it
    generate_completions_from_executable(bin/"tmr", "completion")
  end

  test do
    ENV["TMR_HOME"] = testpath
    assert_match version.to_s, shell_output("#{bin}/tmr --version")
    system bin/"tmr", "start", "brew test"
    assert_match "brew test", shell_output("#{bin}/tmr status --short")
  end
end
