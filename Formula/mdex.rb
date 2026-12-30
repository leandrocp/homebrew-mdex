class Mdex < Formula
  desc "Render Markdown in the terminal or convert it to HTML, JSON and more"
  homepage "https://mdelixir.dev"
  version "0.1.2"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/leandrocp/mdex_cli/releases/download/v0.1.2/mdex-aarch64-darwin.tar.gz"
      sha256 "964437591fca89ae175910283006020f9cc37a1d8368dee36a28c4ae966c4eb3"
    else
      url "https://github.com/leandrocp/mdex_cli/releases/download/v0.1.2/mdex-x86_64-darwin.tar.gz"
      sha256 "31ecd5bd9c6bb7e2d91be76993c4aab216748135d446e699174b3b3f002d4bc7"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/leandrocp/mdex_cli/releases/download/v0.1.2/mdex-aarch64-linux.tar.gz"
      sha256 "ae8eea054b162769bb5d22adde2900a170c165bcac620b4d7eb9754c40ef8332"
    else
      url "https://github.com/leandrocp/mdex_cli/releases/download/v0.1.2/mdex-x86_64-linux.tar.gz"
      sha256 "35d5dc91061f4f8061cfcd21e8793f6e2846316abea510146568c4d21c28497c"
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
