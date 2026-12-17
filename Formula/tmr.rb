# tmr: a time tracker for the terminal.
# https://github.com/arthurdaquinosilva/tmr
class Tmr < Formula
  desc "Time tracker for the terminal, with reports, timesheets and deadlines"
  homepage "https://github.com/arthurdaquinosilva/tmr"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/arthurdaquinosilva/tmr/releases/download/v2.0.1/tmr-darwin-arm64"
      sha256 "1767ac71e45e80b6b966ef93f75f2b7e075f7e6b899405354c06167f2a74166b"
    end
    on_intel do
      url "https://github.com/arthurdaquinosilva/tmr/releases/download/v2.0.1/tmr-darwin-amd64"
      sha256 "a126aa8f5b1d8eda483d8951a927c727886c5deec0f2127deab78349253afcc9"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/arthurdaquinosilva/tmr/releases/download/v2.0.1/tmr-linux-arm64"
      sha256 "a2d8eefe32255144d433988aad0b520df6a04fee13a64933c6b7ee0e74ec32a3"
    end
    on_intel do
      url "https://github.com/arthurdaquinosilva/tmr/releases/download/v2.0.1/tmr-linux-amd64"
      sha256 "b200f08557beedea6a9a164173635de63c0c958331fcbbbe49f3b1686f2f8834"
    end
  end

  resource "man" do
    url "https://raw.githubusercontent.com/arthurdaquinosilva/tmr/v2.0.1/docs/tmr.1"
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
