# plumb: follow a connection through every layer, and say what is wrong.
# https://github.com/arthurdaquinosilva/plumb
class Plumb < Formula
  desc "Terminal UI that follows a connection through every layer and explains it"
  homepage "https://github.com/arthurdaquinosilva/plumb"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/arthurdaquinosilva/plumb/releases/download/v0.1.2/plumb-darwin-arm64"
      sha256 "2406a1100d38283bc4a622c177eaee39dfae341a65bc3400a3d3f407da80f58c"
    end
    on_intel do
      url "https://github.com/arthurdaquinosilva/plumb/releases/download/v0.1.2/plumb-darwin-amd64"
      sha256 "d591e15ba0bd21117c41096ccc442b988f0744c6c55c81233444ca5cba74fa33"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/arthurdaquinosilva/plumb/releases/download/v0.1.2/plumb-linux-arm64"
      sha256 "0a168658c13895b23bc313417c6f3098ad06018cfade8f5cae66bb182551f9c0"
    end
    on_intel do
      url "https://github.com/arthurdaquinosilva/plumb/releases/download/v0.1.2/plumb-linux-amd64"
      sha256 "443e81999d3ed87bc3ac20b495e69e90d740f59a4570c81a7a0daf15ce93f25d"
    end
  end

  resource "man" do
    url "https://raw.githubusercontent.com/arthurdaquinosilva/plumb/v0.1.2/docs/plumb.1"
    sha256 "9a9952112b6550b00868be92df7b91c4b2c0330bebc61d68a894e5e564765ba3"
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
