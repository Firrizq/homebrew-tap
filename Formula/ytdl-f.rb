class YtdlF < Formula
      desc "Fast local YouTube video & audio downloader CLI"
      homepage "https://github.com/Firrizq/yt-downloader"
      version "1.0.0"

      depends_on "ffmpeg"
      depends_on "deno"

      on_macos do
        if Hardware::CPU.arm?
          url "https://github.com/Firrizq/yt-downloader/releases/download/v1.0.0/ytdl-f-macos-arm64.tar.gz"
          sha256 "<SHA256_ARM64>"
        else
          url "https://github.com/Firrizq/yt-downloader/releases/download/v1.0.0/ytdl-f-macos-x64.tar.gz"
          sha256 "<SHA256_X64>"
        end
      end

      on_linux do
        url "https://github.com/Firrizq/yt-downloader/releases/download/v1.0.0/ytdl-f-linux-x64.tar.gz"
        sha256 "<SHA256_LINUX>"
      end

      def install
        bin.install "ytdl-f"
      end

      test do
        assert_match "ytdl-f", shell_output("#{bin}/ytdl-f --version")
      end
    end
