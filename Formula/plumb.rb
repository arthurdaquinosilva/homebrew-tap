# plumb: follow a connection through every layer, and say what is wrong.
# https://github.com/arthurdaquinosilva/plumb
class Plumb < Formula
  desc "Terminal UI that follows a connection through every layer and explains it"
  homepage "https://github.com/arthurdaquinosilva/plumb"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/arthurdaquinosilva/plumb/releases/download/v0.3.0/plumb-darwin-arm64"
      sha256 "34bcd868121852850a10cbbfe29f531c83d2be0a971a1dc5e61c7153f0375a6d"
    end
    on_intel do
      url "https://github.com/arthurdaquinosilva/plumb/releases/download/v0.3.0/plumb-darwin-amd64"
      sha256 "5d0e95b680898798e797c2d3fb53b748332de651991d590f65093628baa377e5"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/arthurdaquinosilva/plumb/releases/download/v0.3.0/plumb-linux-arm64"
      sha256 "e91bb317c2e43f236ca705a152521f3360312cbb0da880ad75c53b6d770b8893"
    end
    on_intel do
      url "https://github.com/arthurdaquinosilva/plumb/releases/download/v0.3.0/plumb-linux-amd64"
      sha256 "f19f94b06c90376373a8040be753373fd9610e54f877b2552d10c2eea1a57544"
    end
  end

  resource "man" do
    url "https://raw.githubusercontent.com/arthurdaquinosilva/plumb/v0.3.0/docs/plumb.1"
    sha256 "f826229b4f7d694b7c2f07214181892956645138f2633c29457c76e3cd4dc864"
  end

  def install
    bin.install Dir["plumb-*"].first => "plumb"
    chmod 0755, bin/"plumb"
    generate_completions_from_executable(bin/"plumb", "completion")
    resource("man").stage { man1.install "plumb.1" }
  end

  test do
    assert_match "plumb v#{version}", shell_output("#{bin}/plumb --version")
    assert_match "complete", shell_output("#{bin}/plumb completion bash")
  end
end
