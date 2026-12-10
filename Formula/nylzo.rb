class Nylzo < Formula
  desc "Send secrets and files through encrypted links that expire"
  homepage "https://nylzo.com"
  version "0.16.3"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/misaon/nylzo/releases/download/v0.16.3/nylzo_0.16.3_darwin_arm64.tar.gz"
      sha256 "6f602610ba81706b2ad4b6bfe100e08ab8598a6a57fcb8b2a06cf71f5e733d73"
    end
    on_intel do
      url "https://github.com/misaon/nylzo/releases/download/v0.16.3/nylzo_0.16.3_darwin_amd64.tar.gz"
      sha256 "4be3ccc95c6431e2327284e309e810a6971e7092cd7e7e1298ce493c84c41b9e"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/misaon/nylzo/releases/download/v0.16.3/nylzo_0.16.3_linux_arm64.tar.gz"
      sha256 "4e05f3aa3022391bbedabf33b166e0218ecc9d18231a11ecf9dd0e69975f8893"
    end
    on_intel do
      url "https://github.com/misaon/nylzo/releases/download/v0.16.3/nylzo_0.16.3_linux_amd64.tar.gz"
      sha256 "1cb7307ca3f84acad49c25a1c790c88905d5ca9f12b18c55f60de74c990e20d1"
    end
  end

  def install
    bin.install "nylzo"
  end

  test do
    assert_equal version.to_s, shell_output("#{bin}/nylzo version").strip
  end
end
