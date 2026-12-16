# plumb: follow a connection through every layer, and say what is wrong.
# https://github.com/arthurdaquinosilva/plumb
class Plumb < Formula
  desc "Terminal UI that follows a connection through every layer and explains it"
  homepage "https://github.com/arthurdaquinosilva/plumb"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/arthurdaquinosilva/plumb/releases/download/v0.1.4/plumb-darwin-arm64"
      sha256 "5021629c696bca9435d8947393f8329bb5eec7c5be873b166b799ee835127d64"
    end
    on_intel do
      url "https://github.com/arthurdaquinosilva/plumb/releases/download/v0.1.4/plumb-darwin-amd64"
      sha256 "32b345132d087e6a949eb385c5b9c0b28307b70b9a791d5d9f84a9ae3574718b"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/arthurdaquinosilva/plumb/releases/download/v0.1.4/plumb-linux-arm64"
      sha256 "4ec3b2aac5c1ad75d71d4021e6da4dd8eba7ce4a2682c7a7ecd2e8842d6d0461"
    end
    on_intel do
      url "https://github.com/arthurdaquinosilva/plumb/releases/download/v0.1.4/plumb-linux-amd64"
      sha256 "262a05cacba5c16f81ef2439635e2f0a8d327d35a30c763756e62981fd24cf4d"
    end
  end

  resource "man" do
    url "https://raw.githubusercontent.com/arthurdaquinosilva/plumb/v0.1.4/docs/plumb.1"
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
