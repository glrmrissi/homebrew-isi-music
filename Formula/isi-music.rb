class IsiMusic < Formula
  desc "Terminal music player for Spotify streaming and local file playback"
  homepage "https://github.com/glrmrissi/isi_music"
  version "2.3.1"

  on_linux do
    on_arm do
      url "https://github.com/glrmrissi/isi_music/releases/download/v2.3.1/isi-music-linux-arm64.tar.gz"
      sha256 "b0e1aa8303e915d5b4c6709a64226de5cbff76031ded44e8fc1b05ea8be62fa9"
    end
    on_intel do
      url "https://github.com/glrmrissi/isi_music/releases/download/v2.3.1/isi-music-linux-x86_64.tar.gz"
      sha256 "b7b35b0680b348b5cbd8fefaba1bf9127b0f0e5278c0dc4f68674e44560e11cb"
    end
  end

  def install
    bin.install "isi-music"
  end

  test do
    assert_match "isi-music v", shell_output("#{bin}/isi-music --version")
  end
end
