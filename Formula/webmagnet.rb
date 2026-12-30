class Webmagnet < Formula
  desc "Website downloader: save an entire site and read it offline (CLI and Mac app)"
  homepage "https://github.com/holographe/WebMagnet"
  url "https://github.com/holographe/WebMagnet/releases/download/v1.0/WebMagnet-1.0.tar.gz"
  sha256 "fc8963b85506646e384c2be065307fc011b954e6d7177953ff82a54d96eebb2b"
  license "MIT"
  revision 1
  head "https://github.com/holographe/WebMagnet.git", branch: "main"

  depends_on xcode: ["26.0", :build]
  depends_on macos: :sequoia

  def install
    system "swift", "build", "--disable-sandbox", "--configuration", "release"
    system "packaging/make-app.sh", ".build/release", "WebMagnet.app"
    prefix.install "WebMagnet.app"
    bin.install_symlink prefix/"WebMagnet.app/Contents/MacOS/webmagnet"
  end

  def caveats
    <<~EOS
      The app is here:
        #{opt_prefix}/WebMagnet.app
      To find it in Launchpad and Spotlight:
        ln -sfn #{opt_prefix}/WebMagnet.app /Applications/WebMagnet.app
      Your copies go to ~/webmagnet/miroir. Manual: webmagnet --guide
    EOS
  end

  test do
    assert_equal version.to_s, shell_output("#{bin}/webmagnet --version").strip
    # Neither the network nor the Keychain is used: this address is refused as it is read (exit code 1).
    assert_match "https://", shell_output("#{bin}/webmagnet ftp://example.com/ -o #{testpath} 2>&1", 1)
  end
end
