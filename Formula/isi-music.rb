class IsiMusic < Formula
  desc "Terminal music player for Spotify streaming and local file playback"
  homepage "https://github.com/glrmrissi/isi_music"
  version "2.3.0"

  on_linux do
    on_arm do
      url "https://github.com/glrmrissi/isi_music/releases/download/v2.3.0/isi-music-linux-arm64.tar.gz"
      sha256 "2a6ed9066a11cec7e9f0916969b864c62cefa897fc4098cd144af25eea418ce0"
    end
    on_intel do
      url "https://github.com/glrmrissi/isi_music/releases/download/v2.3.0/isi-music-linux-x86_64.tar.gz"
      sha256 "d6aef411a4e6a50cf5aff9956e737d6191040ae84c6dc182ead7843ae7438203"
    end
  end

  def install
    bin.install "isi-music"
  end

  test do
    assert_match "isi-music v", shell_output("#{bin}/isi-music --version")
  end
end
