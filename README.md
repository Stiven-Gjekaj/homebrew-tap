# The Homebrew tap of Burnout, mimikr, HotDogStand, AllTheTools, AllTheOddities, OnyxDiskInfo, IOloom, Stenos and Verdikt

Homebrew 7 loads a formula or a cask of another tap only when you trust that
tap. Trust this tap once before you install from it:

    brew trust stiven-gjekaj/tap

[Burnout](https://github.com/Stiven-Gjekaj/burnout) writes a bootable USB
drive from the command line. The commands are the same on Windows, on macOS
and on Linux.

## Install

    brew install stiven-gjekaj/tap/burnout

The formula installs the binary of the release: for macOS on Apple silicon
and on Intel, and for Linux on arm64 and on x86_64. Homebrew checks each
download against its SHA-256.

Burnout erases the drive that you give it, and nothing undoes that. Read
[TERMS.md](https://github.com/Stiven-Gjekaj/burnout/blob/main/TERMS.md)
before you run it.

## mimikr

[mimikr](https://github.com/Stiven-Gjekaj/mimikr) is a chatbot that writes
like a person you know, with a language model on your own computer.

    brew install --cask stiven-gjekaj/tap/mimikr

The cask installs the macOS application of the release, for Apple silicon and
macOS 13 or later. No paid certificate signs it, so macOS asks before it opens
it the first time: open System Settings, then Privacy & Security, and choose
Open Anyway. `scripts/homebrew-cask.sh` in the mimikr repository writes
`Casks/mimikr.rb` from the zip of each release.

## HotDogStand

[HotDogStand](https://github.com/Stiven-Gjekaj/HotDogStand) is a ticket
manager on your own computer, with the look of Windows 7.

    brew install --cask stiven-gjekaj/tap/hotdogstand

The cask installs the macOS application of the release, for Apple silicon and
for Intel. No paid certificate signs it, so macOS asks before it opens it the
first time: open System Settings, then Privacy & Security, and choose Open
Anyway. `scripts/homebrew-cask.sh` in the HotDogStand repository writes
`Casks/hotdogstand.rb` from the `SHA256SUMS` of each release.

## AllTheTools

[AllTheTools](https://github.com/Stiven-Gjekaj/AllTheTools) is one command,
`att`, with twenty tools that one system has and the other two do not, such
as lsusb, f3probe and caffeinate.

    brew install stiven-gjekaj/tap/allthetools

The formula installs the binary of the release: for macOS on Apple silicon
and on Intel, and for Linux on arm64 and on x86_64. `scripts/homebrew-formula.sh`
in the AllTheTools repository writes `Formula/allthetools.rb` from the
`SHA256SUMS` of each release.

## AllTheOddities

[AllTheOddities](https://github.com/Stiven-Gjekaj/AllTheOddities) is one
command, `odd`, with niche fixes that helped once, such as the SSH setup of a
new computer, a trusted HTTPS certificate for localhost, and the password of
the Wi-Fi network.

    brew install stiven-gjekaj/tap/alltheoddities

The formula installs the binary of the release: for macOS on Apple silicon
and on Intel, and for Linux on arm64 and on x86_64. `scripts/homebrew-formula.sh`
in the AllTheOddities repository writes `Formula/alltheoddities.rb` from the
`SHA256SUMS` of each release.

## OnyxDiskInfo

[OnyxDiskInfo](https://github.com/Stiven-Gjekaj/OnyxDiskInfo) reads the
health of every disk, and tests, formats and erases it. The command line is
`onyx`, and the app is in the style of CrystalDiskInfo.

    brew install stiven-gjekaj/tap/onyxdiskinfo
    brew install --cask stiven-gjekaj/tap/onyxdiskinfo

The formula installs the command line of the release: for macOS on Apple
silicon and on Intel, and for Linux on arm64 and on x86_64. The cask installs
the macOS app, for Apple silicon and for Intel. The formula and the cask have
the same name, so the app takes `--cask`. No paid certificate signs the app,
so macOS asks before it opens the app the first time.
`scripts/homebrew-formula.sh` and `scripts/homebrew-cask.sh` in the
OnyxDiskInfo repository write `Formula/onyxdiskinfo.rb` and
`Casks/onyxdiskinfo.rb` from the `SHA256SUMS` of each release.

## Where the formula comes from

`scripts/homebrew-formula.sh` in the Burnout repository writes
`Formula/burnout.rb` from the `SHA256SUMS` of each release. Change the
script, and not the formula. A person writes each commit here. No bot pushes
to this tap.

Report a problem in the
[issues of Burnout](https://github.com/Stiven-Gjekaj/burnout/issues).

## IOloom

[IOloom](https://github.com/Stiven-Gjekaj/IOloom) is a PLC editor and
simulator for courses, with electrical schematics.

    brew install --cask stiven-gjekaj/tap/ioloom

The cask installs the macOS application of the release, for Apple silicon and
Intel, and macOS 12 or later. No paid certificate signs it, so macOS asks
before it opens it the first time: open System Settings, then Privacy &
Security, and choose Open Anyway. `scripts/packaging/manifests.js` in the
IOloom repository writes `Casks/ioloom.rb` from the `SHA256SUMS` of each
release.

## Stenos

[Stenos](https://github.com/Stiven-Gjekaj/stenos) is a Discord bot that
records each person in a voice call on a separate stream and transcribes the
call on your own computer.

    brew install stiven-gjekaj/tap/stenos

The formula installs the executable of the release: for macOS on Apple silicon
and for Linux on arm64 and on x86_64. There is no executable for Intel macOS.
`scripts/package_manifests.py` in the Stenos repository writes
`Formula/stenos.rb` from the `SHA256SUMS` of each release.

## Verdikt

[Verdikt](https://github.com/Stiven-Gjekaj/Verdikt) finds the files that your
game mods overwrite, before you start the game. It reads zip, 7z, BSA and BA2
archives and mod folders.

    brew install stiven-gjekaj/tap/verdikt

The formula installs the binary of the release: for macOS on Apple silicon
and on Intel, and for Linux on arm64 and on x86_64. `scripts/homebrew-formula.sh`
in the Verdikt repository writes `Formula/verdikt.rb` from the `SHA256SUMS`
of each release.
