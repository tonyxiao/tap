class RampCli < Formula
  desc "CLI for Ramp's Developer API"
  homepage "https://github.com/ramp-public/ramp-cli"
  version "0.1.2"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/ramp-public/ramp-cli/releases/download/v#{version}/ramp-darwin-arm64.tar.gz"
      sha256 "af2282d83321c5a6b0e76c6fc25fdf12b66b6523846f4a3d11345180358d9034"
    else
      url "https://github.com/ramp-public/ramp-cli/releases/download/v#{version}/ramp-darwin-amd64.tar.gz"
      sha256 "f635b41410cf2e0e6a41b2e7a891cbcb9ba720e7b4229ce533f86bc018112016"
    end
  end

  def install
    dist_dir = Pathname(Dir["**/Python"].fetch(0)).dirname

    libexec.install dist_dir.children

    if Hardware::CPU.arm?
      bin.install_symlink libexec/"ramp-darwin-arm64" => "ramp"
    else
      bin.install_symlink libexec/"ramp-darwin-amd64" => "ramp"
    end
  end

  test do
    assert_match "ramp-cli, version #{version}", shell_output("#{bin}/ramp --version")
  end
end
