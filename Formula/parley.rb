# parley: send a request, see the response, and why it was slow or wrong.
# https://github.com/arthurdaquinosilva/parley
class Parley < Formula
  desc "Terminal HTTP client that sends requests and explains the responses"
  homepage "https://github.com/arthurdaquinosilva/parley"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/arthurdaquinosilva/parley/releases/download/v1.0.0/parley-darwin-arm64"
      sha256 "abfe4335a3ec5367a27fa0e5b85bfef123f35e093744bd60f1cd20308cd2fb73"
    end
    on_intel do
      url "https://github.com/arthurdaquinosilva/parley/releases/download/v1.0.0/parley-darwin-amd64"
      sha256 "4b37c10ddde8d54dbc679c3c3f7f81c8c1d13eec7a7c5c5796dcb862659e6a03"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/arthurdaquinosilva/parley/releases/download/v1.0.0/parley-linux-arm64"
      sha256 "11c309e705ff7a40879b456b34162706796dae4d34fcaa10a5613380c4da830b"
    end
    on_intel do
      url "https://github.com/arthurdaquinosilva/parley/releases/download/v1.0.0/parley-linux-amd64"
      sha256 "6a1e16672027ea019d17dcfa8357bac41781debfd24ff7379f53d97ad343b457"
    end
  end

  resource "man" do
    url "https://raw.githubusercontent.com/arthurdaquinosilva/parley/v1.0.0/docs/parley.1"
    sha256 "dbf86cca1d55d4138adafd789b8b674d1163b0c016bd37ba5a10e565cf892b47"
  end

  def install
    bin.install Dir["parley-*"].first => "parley"
    chmod 0755, bin/"parley"
    generate_completions_from_executable(bin/"parley", "completion")
    resource("man").stage { man1.install "parley.1" }
  end

  test do
    assert_match "parley v#{version}", shell_output("#{bin}/parley --version")
    assert_match "complete", shell_output("#{bin}/parley completion bash")
  end
end
