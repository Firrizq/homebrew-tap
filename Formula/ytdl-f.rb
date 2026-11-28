class YtdlF < Formula
  desc "Fast local YouTube video & audio downloader CLI"
  homepage "https://github.com/Firrizq/yt-downloader"
  version "1.0.0"

  depends_on "ffmpeg"
  depends_on "deno"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/Firrizq/yt-downloader/releases/download/v1.0.0/ytdl-f-macos-arm64.tar.gz"
      sha256 "679790991931bec56a99a0b73397d4dda053a3d20f8c89cb05016d176a6529c4"
    else
      url "https://github.com/Firrizq/yt-downloader/releases/download/v1.0.0/ytdl-f-macos-x64.tar.gz"
      sha256 "683c96c09f339aae63a53a5a2a6ddf726ceae86b973a9dc7a81cca09e75ecfb7"
    end
  end

  on_linux do
    url "https://github.com/Firrizq/yt-downloader/releases/download/v1.0.0/ytdl-f-linux-x64.tar.gz"
    sha256 "42c4e694e65a79c01f75df9fda6cfa7da99718f4e9ba76fd868d1972ed07c811"
  end

  def install
    bin.install "ytdl-f"
  end

  test do
    assert_match "ytdl-f", shell_output("#{bin}/ytdl-f --version")
  end
end
