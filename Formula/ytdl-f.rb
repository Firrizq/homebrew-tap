class YtdlF < Formula
  desc "Fast local YouTube video & audio downloader CLI"
  homepage "https://github.com/Firrizq/yt-downloader"
  version "1.0.2"

  depends_on "ffmpeg"
  depends_on "deno"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/Firrizq/yt-downloader/releases/download/v1.0.2/ytdl-f-macos-arm64.tar.gz"
      sha256 "518c5f2249147c0f3d853ef85ebaa37a69a13d28425de2df6fe35c44e4e9f15b"
    else
      url "https://github.com/Firrizq/yt-downloader/releases/download/v1.0.2/ytdl-f-macos-x64.tar.gz"
      sha256 "65118fc53b692752e93424d1e70660526910ac685189e5c0aa859a816c0c09e7"
    end
  end

  on_linux do
    url "https://github.com/Firrizq/yt-downloader/releases/download/v1.0.2/ytdl-f-linux-x64.tar.gz"
    sha256 "fb9a62a7228111fddd6d69fec8581c0957b1b965a6cbb89ddcaa01ec390accc9"
  end

  def install
    bin.install "ytdl-f"
  end

  test do
    assert_match "ytdl-f", shell_output("#{bin}/ytdl-f --version")
  end
end
