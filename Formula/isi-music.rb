class IsiMusic < Formula
  desc "Terminal music player for Spotify streaming and local file playback"
  homepage "https://github.com/glrmrissi/isi_music"
  version "3.0.0"

  on_linux do
    on_arm do
      url "https://github.com/glrmrissi/isi_music/releases/download/v3.0.0/isi-music-linux-arm64.tar.gz"
      sha256 ""
    end
    on_intel do
      url "https://github.com/glrmrissi/isi_music/releases/download/v3.0.0/isi-music-linux-x86_64.tar.gz"
      sha256 ""
    end
  end

  def install
    bin.install "isi-music"
  end

  test do
    assert_match "isi-music v", shell_output("#{bin}/isi-music --version")
  end
end
