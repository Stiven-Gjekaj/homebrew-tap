# scripts/homebrew-formula.sh in the AllTheOddities repository writes this
# file from the SHA256SUMS of the release. Change the script, and not this file.
class Alltheoddities < Formula
  desc "Niche fixes in one command, odd, for Windows, macOS and Linux"
  homepage "https://github.com/Stiven-Gjekaj/AllTheOddities"
  version "2026.11.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/Stiven-Gjekaj/AllTheOddities/releases/download/v2026.11.0/odd-aarch64-apple-darwin"
      sha256 "3438a2b1f141da6f9750430f705bbb4e4207b42df307a4fad44a701634de4e51"
    end
    on_intel do
      url "https://github.com/Stiven-Gjekaj/AllTheOddities/releases/download/v2026.11.0/odd-x86_64-apple-darwin"
      sha256 "650435ae96e1e9f03bc0e74a4c9937f6cb95baf7a69e365af74833fbc8ce2b62"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/Stiven-Gjekaj/AllTheOddities/releases/download/v2026.11.0/odd-aarch64-unknown-linux-musl"
      sha256 "414fd327e157e6ac3210a3545ce0776e274fe01a17caf57d5bd1df688cb9df02"
    end
    on_intel do
      url "https://github.com/Stiven-Gjekaj/AllTheOddities/releases/download/v2026.11.0/odd-x86_64-unknown-linux-musl"
      sha256 "2668c3e9662943daa67382c8fa874e1d09c914f095ed1d0223623ac73c8c29e9"
    end
  end

  def install
    binary = Dir["odd-*"].first
    chmod 0755, binary
    bin.install binary => "odd"
  end

  def caveats
    <<~EOS
      Homebrew updates odd. Use brew upgrade alltheoddities, and not odd update.
    EOS
  end

  test do
    assert_match "odd #{version}", shell_output("#{bin}/odd --version")
  end
end
