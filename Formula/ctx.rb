# Homebrew formula template for divagr18/tap/ctx (Phase 5.2).
# Generated from the exact version-pinned release-manifest.json checksums.
class Ctx < Formula
  desc "Three words to move all your context anywhere and everywhere, securely"
  homepage "https://github.com/divagr18/ctx"
  version "0.1.0"
  license any_of: ["MIT", "Apache-2.0"]

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/divagr18/ctx/releases/download/v0.1.0/ctx-aarch64-apple-darwin.tar.gz"
      sha256 "6c3ee36d63a7ad0c96dab9ab55542e146e59f5627da8527b9225634bb40f475f"
    else
      url "https://github.com/divagr18/ctx/releases/download/v0.1.0/ctx-x86_64-apple-darwin.tar.gz"
      sha256 "05a0805090cc1eb7038fafaa2d04b6672eb8a994b66030dc356b52a60f1eba16"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/divagr18/ctx/releases/download/v0.1.0/ctx-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "2dbe361c4a60452c45b686ceccec3e4891b0a89529546f61bc3478c1975373a3"
    else
      url "https://github.com/divagr18/ctx/releases/download/v0.1.0/ctx-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "7a017978524a41d6b6fddd432ee20cc79d312f7349feb3271b3b51220e351b15"
    end
  end

  def install
    bin.install "ctx"
    bin.install "ctx-mcp" if File.exist?("ctx-mcp")
    bin.install "ctx-native-host" if File.exist?("ctx-native-host")
    pkgshare.install "read-ctxpack.mjs" if File.exist?("read-ctxpack.mjs")
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/ctx --version")
  end
end
