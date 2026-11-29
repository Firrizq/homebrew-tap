class YtdlF < Formula
      desc "Fast local YouTube video & audio downloader CLI"
      homepage "https://github.com/Firrizq/yt-downloader"
      version "1.0.1"

      depends_on "ffmpeg"
      depends_on "deno"

      on_macos do
        if Hardware::CPU.arm?
          url "https://github.com/Firrizq/yt-downloader/releases/download/v1.0.1/ytdl-f-macos-arm64.tar.gz"
          sha256 "68bd74b9c2d82010a710685d4a2622d5f589907251b29601551a3d4ade29bd8b"
        else
          url "https://github.com/Firrizq/yt-downloader/releases/download/v1.0.1/ytdl-f-macos-x64.tar.gz"
          sha256 "0107f9a71be6eda2f54b790d4fa664a27d184e39c1f64049e5d02fb3b8c3236d"
        end
      end

      on_linux do
        url "https://github.com/Firrizq/yt-downloader/releases/download/v1.0.1/ytdl-f-linux-x64.tar.gz"
        sha256 "6219d69a99bf6c781ac11408d82996d4fa6c52cb487219db55f17fa924e7fbd8"
      end

      def install
        bin.install "ytdl-f"
      end

      test do
        assert_match "ytdl-f", shell_output("#{bin}/ytdl-f --version")
      end
    end
