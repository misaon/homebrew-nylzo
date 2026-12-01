class Nylzo < Formula
  desc "Send secrets and files through encrypted links that expire"
  homepage "https://nylzo.com"
  version "0.14.5"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/misaon/nylzo/releases/download/v0.14.5/nylzo_0.14.5_darwin_arm64.tar.gz"
      sha256 "caf0e129cae933c4f31d5dd68f39a6fe2790515703bc7c2f9ccf5de513959b81"
    end
    on_intel do
      url "https://github.com/misaon/nylzo/releases/download/v0.14.5/nylzo_0.14.5_darwin_amd64.tar.gz"
      sha256 "076c0fa2937c684655d14854dbcd44746e0c3e8ad0e2394a3cfd84bb3908a0a8"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/misaon/nylzo/releases/download/v0.14.5/nylzo_0.14.5_linux_arm64.tar.gz"
      sha256 "bb2ddf788e3e564924516e683856fdf680bd0552ef8d099a4ec07e8e8c67f7f5"
    end
    on_intel do
      url "https://github.com/misaon/nylzo/releases/download/v0.14.5/nylzo_0.14.5_linux_amd64.tar.gz"
      sha256 "4307e87c17ef32e0d01d20410faca03cbdebb958007948191cdb42827c2109c6"
    end
  end

  def install
    bin.install "nylzo"
  end

  test do
    assert_equal version.to_s, shell_output("#{bin}/nylzo version").strip
  end
end
