class Mdex < Formula
  desc "Render Markdown in the terminal or convert it to HTML, JSON and more"
  homepage "https://mdelixir.dev"
  version "0.1.1"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/leandrocp/mdex_cli/releases/download/v0.1.1/mdex-aarch64-darwin.tar.gz"
      sha256 "c459a886a699cee8eed8bf93b29bc1414e4873de5740b660976c66ebdc0599f8"
    else
      url "https://github.com/leandrocp/mdex_cli/releases/download/v0.1.1/mdex-x86_64-darwin.tar.gz"
      sha256 "ef5d79d9cb3c105d967b97c07d19ce97b5a2178bc0b3f998766ff6df0be02b8f"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/leandrocp/mdex_cli/releases/download/v0.1.1/mdex-aarch64-linux.tar.gz"
      sha256 "b84bcb2a6f88be4ba68db42502277841f92236546840a5b9a83ab54161fda304"
    else
      url "https://github.com/leandrocp/mdex_cli/releases/download/v0.1.1/mdex-x86_64-linux.tar.gz"
      sha256 "e9d4d70818988b360c7f76bf554425ffaa520ee058fc91a785f773c990fccf19"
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
