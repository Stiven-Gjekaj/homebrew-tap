# scripts/homebrew-formula.sh in the AllTheOddities repository writes this
# file from the SHA256SUMS of the release. Change the script, and not this file.
class Alltheoddities < Formula
  desc "Niche fixes in one command, odd, for Windows, macOS and Linux"
  homepage "https://github.com/Stiven-Gjekaj/AllTheOddities"
  version "2026.11.1"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/Stiven-Gjekaj/AllTheOddities/releases/download/v2026.11.1/odd-aarch64-apple-darwin"
      sha256 "86e794a3f1b14c265db9402bf04bbfb986819dcf251cc1a684b9ee280bd92f7f"
    end
    on_intel do
      url "https://github.com/Stiven-Gjekaj/AllTheOddities/releases/download/v2026.11.1/odd-x86_64-apple-darwin"
      sha256 "27a03ee3f23269c886d11f85063935e8c087c2b0aec87798a8fdcffdc8e5e7cc"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/Stiven-Gjekaj/AllTheOddities/releases/download/v2026.11.1/odd-aarch64-unknown-linux-musl"
      sha256 "b07b019a38e23e88c07668142ef35587636117691433c00d0bdcfdf29e6c5b1d"
    end
    on_intel do
      url "https://github.com/Stiven-Gjekaj/AllTheOddities/releases/download/v2026.11.1/odd-x86_64-unknown-linux-musl"
      sha256 "906b840522860bc4ed828219911e96bf89d8804f1d79007278976d604e5996fe"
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
