class Bws < Formula
  desc "Bitwarden Secrets Manager CLI"
  homepage "https://bitwarden.com/help/secrets-manager-cli/"
  version "2.0.0"
  license "GPL-3.0-only"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/bitwarden/sdk-sm/releases/download/bws-v#{version}/bws-aarch64-apple-darwin-#{version}.zip"
      sha256 "5bbb43fcec75528c5d78e4dfdb22b6b368ecdff7020bcd853911564587f61f8a"
    else
      url "https://github.com/bitwarden/sdk-sm/releases/download/bws-v#{version}/bws-x86_64-apple-darwin-#{version}.zip"
      sha256 "2f33fa7da3d7c3ee1838f3c5f3e8a47051e3fdb01c45701f6844fa0b344e92d1"
    end
  end

  def install
    bin.install "bws"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/bws --version")
  end
end
