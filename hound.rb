class Hound < Formula
  desc "Intends to become the standard filesystem maintenance tool for autonomous agents"
  homepage "https://github.com/bloody-productive/bloody-productive/blob/main/Hound.md"
  version "0.2.0"
  license "MIT"

  on_macos do
    url "https://github.com/bloody-productive/bloody-productive/releases/download/hound-v0.2.0/hound-Darwin-arm64"
    sha256 "c38d1a5f720ca5d90844bba87909efae5e492c01280c4a48d520bb4c3e02fed9"
    depends_on arch: :arm64
    depends_on macos: :sequoia
  end

  on_linux do
    on_intel do
      url "https://github.com/bloody-productive/bloody-productive/releases/download/hound-v0.2.0/hound-Linux-x86_64"
      sha256 "fd242517c09201dd49ce6c25fb5fccaa6fd389eb640f47ba6d7013acd7877a64"
    end
    on_arm do
      url "https://github.com/bloody-productive/bloody-productive/releases/download/hound-v0.2.0/hound-Linux-aarch64"
      sha256 "ae90a8fbe861d59381b3477117a14489ac19e41d73b468b5cab98dd87b52fc57"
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
