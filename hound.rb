class Hound < Formula
  desc "Intends to become the standard filesystem maintenance tool for autonomous agents"
  homepage "https://github.com/bloody-productive/bloody-productive/blob/main/Hound.md"
  version "0.3.0"
  license "MIT"

  on_macos do
    url "https://github.com/bloody-productive/bloody-productive/releases/download/hound-v0.3.0/hound-Darwin-arm64"
    sha256 "2f9b00472ba4c4f6fd968d854d471072106389a98fc9e9b41aa30db53b84fa67"
    depends_on arch: :arm64
    depends_on macos: :sequoia
  end

  on_linux do
    on_intel do
      url "https://github.com/bloody-productive/bloody-productive/releases/download/hound-v0.3.0/hound-Linux-x86_64"
      sha256 "aba3d282e2be26f8bbe4e61168edb0983af8b22adcae7fd1d79daf4956a4c0c5"
    end
    on_arm do
      url "https://github.com/bloody-productive/bloody-productive/releases/download/hound-v0.3.0/hound-Linux-aarch64"
      sha256 "cd3cad1ef07f239b860f0fd8810506fd54fcfdadcab05a9e3ad479435d2f84db"
    end
  end

  def install
    bin.install Dir["hound-*"].first => "hound"
  end

  def caveats
    <<~EOS
      Agents don't notice by themselves that Hound is there.
      Put this line into your AGENTS.md or CLAUDE.md:

      Disk full? Type `hound`. It shows what fills the disk and changes nothing. `hound clean` deletes only what this machine can make again, unless it's in use. Not installed? `npm install -g @bloody-productive/hound`. Ask before you make room any other way.
    EOS
  end

  test do
    system bin/"hound", "--help"
  end
end
