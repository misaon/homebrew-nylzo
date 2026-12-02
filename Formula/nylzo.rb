class Nylzo < Formula
  desc "Send secrets and files through encrypted links that expire"
  homepage "https://nylzo.com"
  version "0.16.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/misaon/nylzo/releases/download/v0.16.0/nylzo_0.16.0_darwin_arm64.tar.gz"
      sha256 "5c1f14370514bf74960b6d8980e17819c2a8057227be560b802201ea31c8a4e8"
    end
    on_intel do
      url "https://github.com/misaon/nylzo/releases/download/v0.16.0/nylzo_0.16.0_darwin_amd64.tar.gz"
      sha256 "afc200160a0ab701d62ba8c54b53c39f5f61bb2ff9950c80e71e82042f5f45f7"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/misaon/nylzo/releases/download/v0.16.0/nylzo_0.16.0_linux_arm64.tar.gz"
      sha256 "1931b66842afa7e82fa1652be067377eaeb09baabef6854078a4833414add72e"
    end
    on_intel do
      url "https://github.com/misaon/nylzo/releases/download/v0.16.0/nylzo_0.16.0_linux_amd64.tar.gz"
      sha256 "4ba6c4d082d6484c9128d23c8a71a653fedc8c1299378ee44abad6cdfbe8e0d5"
    end
  end

  def install
    bin.install "nylzo"
  end

  test do
    assert_equal version.to_s, shell_output("#{bin}/nylzo version").strip
  end
end
