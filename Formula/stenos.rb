# scripts/package_manifests.py in the Stenos repository writes this file
# from the SHA256SUMS of the release. Change the script, and not this file.
class Stenos < Formula
  desc "Discord bot that records each voice in a call and transcribes it locally"
  homepage "https://github.com/Stiven-Gjekaj/stenos"
  version "1.0.0"
  license "GPL-3.0-or-later"

  on_macos do
    on_arm do
      url "https://github.com/Stiven-Gjekaj/stenos/releases/download/v1.0.0/stenos-macos-arm64.zip"
      sha256 "81b7177c9ed1e6f5b079d2a74a65de3a0a49846a3d59a19a6cb993b8d6db5d7b"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/Stiven-Gjekaj/stenos/releases/download/v1.0.0/stenos-linux-x86_64.zip"
      sha256 "de4d4f6d8806f54fa2de7a4072d3ace5e1cb829e6896ef14f3312518e7d32fdc"
    end
    on_arm do
      url "https://github.com/Stiven-Gjekaj/stenos/releases/download/v1.0.0/stenos-linux-arm64.zip"
      sha256 "1abf3255d17140482bf45fadcb9b13e5858578b465fc8de193dcdf456c359654"
    end
  end

  def install
    bin.install "stenos"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/stenos --version")
  end
end
