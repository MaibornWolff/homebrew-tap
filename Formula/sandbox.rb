class Sandbox < Formula
  desc "Container sandbox CLI for coding agents"
  homepage "https://github.com/MaibornWolff/sandbox"
  version "0.76.0"
  license "BSD-3-Clause"

  on_macos do
    on_arm do
      url "https://github.com/MaibornWolff/sandbox/releases/download/v0.76.0/sandbox-0.76.0-darwin-arm64.zip"
      sha256 "5380162870b9bb9d3d3311607e1a8f64cc591a4dc7175c855d64cb599de755f6"
    end

    on_intel do
      url "https://github.com/MaibornWolff/sandbox/releases/download/v0.76.0/sandbox-0.76.0-darwin-x64.zip"
      sha256 "fac896894bd7bc12eeef7e2d5f1e619da6950618cf5346bcd17bc00d6edaa1b3"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/MaibornWolff/sandbox/releases/download/v0.76.0/sandbox-0.76.0-linux-arm64.tar.gz"
      sha256 "070f227621c97234bfb2cd0f5599c34a90791e1f9179b1d9590227abe73e3cc0"
    end

    on_intel do
      url "https://github.com/MaibornWolff/sandbox/releases/download/v0.76.0/sandbox-0.76.0-linux-x64.tar.gz"
      sha256 "805b30174341b1dc251c2e9156c0a315e4c8c5dbf722ebf459be158873a4211f"
    end
  end

  def install
    libexec.install Dir["*"]
    bin.install_symlink libexec/"bin/sandbox"
  end

  def caveats
    "Sandbox needs a running Docker, Podman, or Apple container engine."
  end

  test do
    assert_equal version.to_s, shell_output("#{bin}/sandbox --version").strip
    system bin/"sandbox", "init", "--project", "--tools", "python"
    assert_path_exists testpath/".sandbox/config.toml"
    assert_path_exists testpath/".sandbox/docker/Dockerfile"
  end
end
