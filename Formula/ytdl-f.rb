class YtdlF < Formula
  desc "Fast local YouTube video & audio downloader CLI"
  homepage "https://github.com/Firrizq/yt-downloader"
  version "1.2.0"

  depends_on "ffmpeg"
  depends_on "deno"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/Firrizq/yt-downloader/releases/download/v1.2.0/ytdl-f-macos-arm64.tar.gz"
      sha256 "84de8bbf585f5841678506ae3c891c9233edf79c74f7ed78c5a7f13943b2148a"
    else
      url "https://github.com/Firrizq/yt-downloader/releases/download/v1.2.0/ytdl-f-macos-x64.tar.gz"
      sha256 "9fa69bb018af449e95357f902358768175f5c28416a928bfb96b13b6def834f2"
    end
  end

  on_linux do
    url "https://github.com/Firrizq/yt-downloader/releases/download/v1.2.0/ytdl-f-linux-x64.tar.gz"
    sha256 "3df2d920605d20120c467c437eef206fb1a3065e7c5bf3fae04f18ed88b63c03"
  end

  def install
    bin.install "ytdl-f"
  end

  test do
    assert_match "ytdl-f", shell_output("#{bin}/ytdl-f --version")
  end
end
