# scripts/homebrew-formula.sh in the Verdikt repository writes this file from
# the SHA256SUMS of the release. Change the script, and not this file.
class Verdikt < Formula
  desc "Find file conflicts between game mods before you load them"
  homepage "https://github.com/Stiven-Gjekaj/Verdikt"
  version "1.0.0"
  license "GPL-3.0-or-later"

  on_macos do
    on_arm do
      url "https://github.com/Stiven-Gjekaj/Verdikt/releases/download/v1.0.0/verdikt-macos-arm64.tar.gz"
      sha256 "63d4e21be62e6099b4b2efeb4e5b2baee1a1615a6b035a5b7a34de5364852632"
    end
    on_intel do
      url "https://github.com/Stiven-Gjekaj/Verdikt/releases/download/v1.0.0/verdikt-macos-x64.tar.gz"
      sha256 "2e57f6374e439cf8f46cc338c1bb6564999c74c6ab82b97c3ca88e92109255d9"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/Stiven-Gjekaj/Verdikt/releases/download/v1.0.0/verdikt-linux-arm64.tar.gz"
      sha256 "9f5bb481cd00cfc945f4a4420f032f2dac6b0aa3eb596ba7fceed738e9b5e5dd"
    end
    on_intel do
      url "https://github.com/Stiven-Gjekaj/Verdikt/releases/download/v1.0.0/verdikt-linux-x64.tar.gz"
      sha256 "a9043455c895b89e3f147f2bf0b788bd13294fb643b10f03807b7d044af6aa0c"
    end
  end

  def install
    bin.install "verdikt"
  end

  test do
    assert_match "verdikt #{version}", shell_output("#{bin}/verdikt --version")
  end
end
