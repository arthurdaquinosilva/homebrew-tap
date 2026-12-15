# pulse: a system monitor for macOS and Linux that explains what it shows.
# https://github.com/arthurdaquinosilva/pulse
class Pulse < Formula
  desc "System monitor for the terminal that explains what it shows"
  homepage "https://github.com/arthurdaquinosilva/pulse"
  license "MIT"

  on_macos do
    depends_on macos: :ventura

    on_arm do
      url "https://github.com/arthurdaquinosilva/pulse/releases/download/v0.6.0/pulse-darwin-arm64"
      sha256 "945a72479e05f52b509ee2eaa13f9b6ba2c47a51b417a257bd61a9c2cfeb9164"
    end
    on_intel do
      url "https://github.com/arthurdaquinosilva/pulse/releases/download/v0.6.0/pulse-darwin-amd64"
      sha256 "571204dca535ad9366763df8bf9a980c17078d6af789be25dc4df934419b06b3"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/arthurdaquinosilva/pulse/releases/download/v0.6.0/pulse-linux-arm64"
      sha256 "ef93cd5c92138bb24eb36dbc29eff197772d8805bdc8f0503f0b7d0e2bc2c6bb"
    end
    on_intel do
      url "https://github.com/arthurdaquinosilva/pulse/releases/download/v0.6.0/pulse-linux-amd64"
      sha256 "323e2343e2e8a4b7e417840de2ae629d5ae92c87ade2c5e2594c6f840bbee4a7"
    end
  end

  resource "man" do
    url "https://raw.githubusercontent.com/arthurdaquinosilva/pulse/v0.6.0/docs/pulse.1"
    sha256 "2db226b5b2bbf1bf9033a02f1ba5447c07af5c0f23befbf9199e039cc083b866"
  end

  def install
    bin.install Dir["pulse-*"].first => "pulse"
    chmod 0755, bin/"pulse"
    generate_completions_from_executable(bin/"pulse", "completion")
    resource("man").stage { man1.install "pulse.1" }
  end

  test do
    assert_match "pulse v#{version}", shell_output("#{bin}/pulse --version")
    assert_match "complete", shell_output("#{bin}/pulse completion bash")
  end
end
