class Mdex < Formula
  desc "Render Markdown in the terminal or convert it to HTML, JSON and more"
  homepage "https://mdelixir.dev"
  version "0.0.0"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/leandrocp/mdex_cli/releases/download/v0.0.0/mdex-aarch64-darwin.tar.gz"
      sha256 "0000000000000000000000000000000000000000000000000000000000000000"
    else
      url "https://github.com/leandrocp/mdex_cli/releases/download/v0.0.0/mdex-x86_64-darwin.tar.gz"
      sha256 "0000000000000000000000000000000000000000000000000000000000000000"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/leandrocp/mdex_cli/releases/download/v0.0.0/mdex-aarch64-linux.tar.gz"
      sha256 "0000000000000000000000000000000000000000000000000000000000000000"
    else
      url "https://github.com/leandrocp/mdex_cli/releases/download/v0.0.0/mdex-x86_64-linux.tar.gz"
      sha256 "0000000000000000000000000000000000000000000000000000000000000000"
    end
  end

  def install
    bin.install "mdex"
  end

  test do
    assert_match "mdex #{version} ", shell_output("#{bin}/mdex --version")
    assert_equal "<h1>Hello</h1>\n", pipe_output("#{bin}/mdex --to html", "# Hello\n")
  end
end
