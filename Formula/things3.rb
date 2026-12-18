# typed: strict
# frozen_string_literal: true

class Things3 < Formula
  desc "MCP server and CLI for Things 3, on a Mac or through Things Cloud"
  homepage "https://github.com/moonD4rk/things3"
  url "https://registry.npmjs.org/@moond4rk/things3/-/things3-1.0.0.tgz"
  sha256 "03dc465b1cd362512d1d097419aa5479179888775b7ad0aeae86e5f2ca260848"
  license "Apache-2.0"

  depends_on "node"

  def install
    system "npm", "install", *std_npm_args
    bin.install_symlink libexec.glob("bin/*")
    generate_completions_from_executable(bin/"things3", "completion")
  end

  test do
    assert_equal version.to_s, shell_output("#{bin}/things3 --version").strip
  end
end
