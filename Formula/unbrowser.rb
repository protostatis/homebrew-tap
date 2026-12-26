class Unbrowser < Formula
  desc "Web access for LLM agents. One static binary. No Chrome"
  homepage "https://github.com/protostatis/unbrowser"
  license "Apache-2.0"

  # Per-arch native binaries pulled from the GitHub Release. The shas are
  # filled in by ./bin/update-shas.sh after each release tag is pushed and
  # CI has finished publishing tarballs. Until then this formula won't
  # install — that's intentional, brew will refuse rather than silently
  # downloading something that doesn't match.
  on_macos do
    on_arm do
      url "https://github.com/protostatis/unbrowser/releases/download/v0.0.22/unbrowser-aarch64-apple-darwin.tar.gz"
      sha256 "5e4bf18bc24f9ef5db0ad2fbed84adda39a15f7d12c0d91bf000f50382e8e2fc"
    end
    on_intel do
      url "https://github.com/protostatis/unbrowser/releases/download/v0.0.22/unbrowser-x86_64-apple-darwin.tar.gz"
      sha256 "fdea681acbe62936883e9d6f0cad2d84b0c5ea2d7fb518fe8bb51eb2b2c9431d"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/protostatis/unbrowser/releases/download/v0.0.22/unbrowser-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "09bbba549f885fc475cfa106df7f3463cc56bec3c4e0b64f5c35c0b5e1a234cd"
    end
    on_arm do
      url "https://github.com/protostatis/unbrowser/releases/download/v0.0.22/unbrowser-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "1b434b9e330b50e3216366f8a93220fc2c614736000095292daba31b3d5056ae"
    end
  end

  def install
    bin.install "unbrowser"
  end

  test do
    # The standard "process starts, JSON-RPC works, exits cleanly" smoke
    # test — no network, just verifies the binary loads and the loop runs.
    output = pipe_output(bin/"unbrowser", '{"id":1,"method":"close"}')
    assert_match '"result":"bye"', output
  end
end
