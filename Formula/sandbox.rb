class Sandbox < Formula
  desc "Container sandbox CLI for coding agents"
  homepage "https://github.com/MaibornWolff/sandbox"
  version "0.77.0"
  license "BSD-3-Clause"

  on_macos do
    on_arm do
      url "https://github.com/MaibornWolff/sandbox/releases/download/v0.77.0/sandbox-0.77.0-darwin-arm64.zip"
      sha256 "026c2aa640a72f4bd90474c12414cd04e8ec9621343fa9b9685a59d04642f0f3"
    end

    on_intel do
      url "https://github.com/MaibornWolff/sandbox/releases/download/v0.77.0/sandbox-0.77.0-darwin-x64.zip"
      sha256 "b9c38f0199b2ccd4314b98e2c93c0685515e0c8dddf99226f0db692604407dfd"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/MaibornWolff/sandbox/releases/download/v0.77.0/sandbox-0.77.0-linux-arm64.tar.gz"
      sha256 "4e3fb6392a609a59653abfc0e164ea9723fc1e93c454fa3f6bb6835ea4f853c7"
    end

    on_intel do
      url "https://github.com/MaibornWolff/sandbox/releases/download/v0.77.0/sandbox-0.77.0-linux-x64.tar.gz"
      sha256 "3e1b9ed32970120cd97630158a6952003c73a9e595c9812a63d67f1fa4920114"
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
