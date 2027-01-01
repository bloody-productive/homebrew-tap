class Hound < Formula
  desc "Intends to become the standard filesystem maintenance tool for autonomous agents"
  homepage "https://github.com/bloody-productive/bloody-productive/blob/main/Hound.md"
  version "0.4.0"
  license "MIT"

  on_macos do
    url "https://github.com/bloody-productive/bloody-productive/releases/download/hound-v0.4.0/hound-Darwin-arm64"
    sha256 "32c2dcf6a19051de8a97fbb26c9434593bcaa9a9e7a6711ab25ea2e32e1d9301"
    depends_on arch: :arm64
    depends_on macos: :sequoia
  end

  on_linux do
    on_intel do
      url "https://github.com/bloody-productive/bloody-productive/releases/download/hound-v0.4.0/hound-Linux-x86_64"
      sha256 "c980cf4295a4edcbffcdd1f36c46efa68cbc7180192abdbeed37371d934298ea"
    end
    on_arm do
      url "https://github.com/bloody-productive/bloody-productive/releases/download/hound-v0.4.0/hound-Linux-aarch64"
      sha256 "e596fc11a8508cc17405268406caba4510660b2da1b675ed4bb2123a325752d2"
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
