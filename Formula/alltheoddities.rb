# scripts/homebrew-formula.sh in the AllTheOddities repository writes this
# file from the SHA256SUMS of the release. Change the script, and not this file.
class Alltheoddities < Formula
  desc "Niche fixes in one command, odd, for Windows, macOS and Linux"
  homepage "https://github.com/Stiven-Gjekaj/AllTheOddities"
  version "2026.12.0"
  license "GPL-3.0-or-later"

  on_macos do
    on_arm do
      url "https://github.com/Stiven-Gjekaj/AllTheOddities/releases/download/v2026.12.0/odd-aarch64-apple-darwin"
      sha256 "c32788421a9f48285e28235a6f07341a1bfb2a39465e42cb55f8f21556662dcb"
    end
    on_intel do
      url "https://github.com/Stiven-Gjekaj/AllTheOddities/releases/download/v2026.12.0/odd-x86_64-apple-darwin"
      sha256 "2d2285d03fa2a23684a12995aef0d4272189de90886fb54d37fdf28630e340f7"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/Stiven-Gjekaj/AllTheOddities/releases/download/v2026.12.0/odd-aarch64-unknown-linux-musl"
      sha256 "602c36252319a9cc33321ff63ac64a59520de28a46ab10253fc1a9d67572d2d4"
    end
    on_intel do
      url "https://github.com/Stiven-Gjekaj/AllTheOddities/releases/download/v2026.12.0/odd-x86_64-unknown-linux-musl"
      sha256 "9b984eb3bcaaaaeed7105715a20c62eca4fdc34b6202ec6af96dc2e3070b80ee"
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
