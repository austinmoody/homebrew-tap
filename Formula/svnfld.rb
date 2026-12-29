class Svnfld < Formula
  desc "Sevenfold — an HL7v2 viewer, editor, and query tool for the terminal"
  homepage "https://github.com/austinmoody/svnfld"
  license "Apache-2.0"

  version "0.1.0"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/austinmoody/svnfld/releases/download/v0.1.0/svnfld_0.1.0_darwin_arm64.tar.gz"
      sha256 "cd265bb24bacbbf3028fc94cb982dedd040b6adb1db1d7d4027fee9d3be680aa"
    else
      url "https://github.com/austinmoody/svnfld/releases/download/v0.1.0/svnfld_0.1.0_darwin_amd64.tar.gz"
      sha256 "1179e195b16bec4991dc041e1cf71ae56e70b50d4699026c042b6bd88bdacf12"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/austinmoody/svnfld/releases/download/v0.1.0/svnfld_0.1.0_linux_arm64.tar.gz"
      sha256 "5c2de9d77b1e235d2402b205e463fa57bc233c88f5a8ea728c876308c3e69c3e"
    else
      url "https://github.com/austinmoody/svnfld/releases/download/v0.1.0/svnfld_0.1.0_linux_amd64.tar.gz"
      sha256 "7823d0c3cbc894fc78bceeb334371ec0ce729e26af7fb60543282543e390bff2"
    end
  end

  def install
    bin.install "svnfld"
  end

  test do
    assert_equal "0.1.0", shell_output("#{bin}/svnfld --version").strip
  end
end
