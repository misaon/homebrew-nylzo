class Nylzo < Formula
  desc "Send secrets and files through encrypted links that expire"
  homepage "https://nylzo.com"
  version "0.16.2"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/misaon/nylzo/releases/download/v0.16.2/nylzo_0.16.2_darwin_arm64.tar.gz"
      sha256 "4b18b743f58f417f4557ad353d6ef1f2f0bfec13b300453529ff95cc60599e09"
    end
    on_intel do
      url "https://github.com/misaon/nylzo/releases/download/v0.16.2/nylzo_0.16.2_darwin_amd64.tar.gz"
      sha256 "370475a95e5995f278f7c30e2c11d632562a3e8293a56caebc4efc7e7c664558"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/misaon/nylzo/releases/download/v0.16.2/nylzo_0.16.2_linux_arm64.tar.gz"
      sha256 "0a3cc55759b594e4a7b708c84478249969f6d38501ddba8cdf2da2cfb053d428"
    end
    on_intel do
      url "https://github.com/misaon/nylzo/releases/download/v0.16.2/nylzo_0.16.2_linux_amd64.tar.gz"
      sha256 "e043a26af7c5a17421eda07bc6de907fe4dd37640ddd4cd88cbf8e11eca65f5d"
    end
  end

  def install
    bin.install "nylzo"
  end

  test do
    assert_equal version.to_s, shell_output("#{bin}/nylzo version").strip
  end
end
