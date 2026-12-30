class Hound < Formula (an older one, to try the workflow)
  desc "Intends to become the standard filesystem maintenance tool for autonomous agents"
  homepage "https://github.com/bloody-productive/bloody-productive/blob/main/Hound.md"

  license "MIT"

  on_macos do
    url "https://github.com/bloody-productive/bloody-productive/releases/download/hound-v0.1.0/hound-Darwin-arm64"
    sha256 "d368193eb8c237ac2a7e4af89b014d17841e3504e48cacd42306b5f25156136b"
    depends_on arch: :arm64
    depends_on macos: :sequoia
  end

  on_linux do
    on_intel do
      url "https://github.com/bloody-productive/bloody-productive/releases/download/hound-v0.1.0/hound-Linux-x86_64"
      sha256 "eabeed78c3df5843ca1bc35bbe04e4e7d6e32709dade6437aec29cedd05a99b0"
    end
    on_arm do
      url "https://github.com/bloody-productive/bloody-productive/releases/download/hound-v0.1.0/hound-Linux-aarch64"
      sha256 "bc7fc60a0b0ccd650e0c25aacc645366b92da5e4990a9643be851a65f5a2e75f"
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
