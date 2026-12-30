class Hound < Formula
  desc "Intends to become the standard filesystem maintenance tool for autonomous agents"
  homepage "https://github.com/bloody-productive/bloody-productive/blob/main/Hound.md"
  version "0.1.1"
  license "MIT"

  on_macos do
    url "https://github.com/bloody-productive/bloody-productive/releases/download/hound-v0.1.1/hound-Darwin-arm64"
    sha256 "0dd0a9b941f9720e97c094de726e06e935d4e9116dce491eb7ca246ef2a098af"
    depends_on arch: :arm64
    depends_on macos: :sequoia
  end

  on_linux do
    on_intel do
      url "https://github.com/bloody-productive/bloody-productive/releases/download/hound-v0.1.1/hound-Linux-x86_64"
      sha256 "0097a81e0dba7e19b0f3c4dd5fb4a9f4344a50a14f557be8502faddf78b29aa4"
    end
    on_arm do
      url "https://github.com/bloody-productive/bloody-productive/releases/download/hound-v0.1.1/hound-Linux-aarch64"
      sha256 "4437d9d712e9fc2398d79cd0d8fd6653c66769e71ee500ae29e021d39654b76c"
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
