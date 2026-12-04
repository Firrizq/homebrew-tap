class YtdlF < Formula
  desc "Fast local YouTube video & audio downloader CLI"
  homepage "https://github.com/Firrizq/yt-downloader"
  version "1.1.0"

  depends_on "ffmpeg"
  depends_on "deno"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/Firrizq/yt-downloader/releases/download/v1.1.0/ytdl-f-macos-arm64.tar.gz"
      sha256 "9a650740257a7af236903c4bb23920b4cc4e4950b0b5e7f6539bda67760d2c40"
    else
      url "https://github.com/Firrizq/yt-downloader/releases/download/v1.1.0/ytdl-f-macos-x64.tar.gz"
      sha256 "c94d5789ef1321c370e93e0ffaadbd61c7566caeb7f1cba3f06cbd9e4650ff5e"
    end
  end

  on_linux do
    url "https://github.com/Firrizq/yt-downloader/releases/download/v1.1.0/ytdl-f-linux-x64.tar.gz"
    sha256 "ba2e455a45d5a68db34a7a82ea89418e79f91bf66cb77cd772aca1fb78b7fc0b"
  end

  def install
    bin.install "ytdl-f"
  end

  test do
    assert_match "ytdl-f", shell_output("#{bin}/ytdl-f --version")
  end
end
