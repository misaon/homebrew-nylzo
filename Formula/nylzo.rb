class Nylzo < Formula
  desc "Send secrets and files through encrypted links that expire"
  homepage "https://nylzo.com"
  version "0.16.1"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/misaon/nylzo/releases/download/v0.16.1/nylzo_0.16.1_darwin_arm64.tar.gz"
      sha256 "af4f5b36069b9cb39718df1e1873a746e9840b31ddaf0f6e5464704a440722d0"
    end
    on_intel do
      url "https://github.com/misaon/nylzo/releases/download/v0.16.1/nylzo_0.16.1_darwin_amd64.tar.gz"
      sha256 "b1fed9954ee3d17a6a17751a676d140869d31be9a3a542ee7d87b79469f2163b"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/misaon/nylzo/releases/download/v0.16.1/nylzo_0.16.1_linux_arm64.tar.gz"
      sha256 "46f8683b22849494b06b9c9e3c838e25eeab288cffb3ce3d67b88e69125a622a"
    end
    on_intel do
      url "https://github.com/misaon/nylzo/releases/download/v0.16.1/nylzo_0.16.1_linux_amd64.tar.gz"
      sha256 "65cf886ab763d4125b42f711b2f321c9cd8c2af5fd5c2ece1e721421e2a13f81"
    end
  end

  def install
    bin.install "nylzo"
  end

  test do
    assert_equal version.to_s, shell_output("#{bin}/nylzo version").strip
  end
end
