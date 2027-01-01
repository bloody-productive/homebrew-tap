class Hound < Formula
  desc "Intends to become the standard filesystem maintenance tool for autonomous agents"
  homepage "https://github.com/bloody-productive/bloody-productive/blob/main/Hound.md"
  version "0.3.1"
  license "MIT"

  on_macos do
    url "https://github.com/bloody-productive/bloody-productive/releases/download/hound-v0.3.1/hound-Darwin-arm64"
    sha256 "ec031a832323efad32a52b2f0d6d092f0e4e1be238d17e946ca816d6dde465b0"
    depends_on arch: :arm64
    depends_on macos: :sequoia
  end

  on_linux do
    on_intel do
      url "https://github.com/bloody-productive/bloody-productive/releases/download/hound-v0.3.1/hound-Linux-x86_64"
      sha256 "ab38ce971dc14b390be207ed91343f012bfbb2e3549d81939fc8230a12a9afd5"
    end
    on_arm do
      url "https://github.com/bloody-productive/bloody-productive/releases/download/hound-v0.3.1/hound-Linux-aarch64"
      sha256 "579578f8212599a4c65f1e14fe9fe9fbe385d0539ebeba43c651cf1d10f3e3a2"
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
