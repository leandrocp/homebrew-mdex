class Mdex < Formula
  desc "Render Markdown in the terminal or convert it to HTML, JSON and more"
  homepage "https://mdelixir.dev"
  version "0.1.0"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/leandrocp/mdex_cli/releases/download/v0.1.0/mdex-aarch64-darwin.tar.gz"
      sha256 "9aaf2c9c852950c985438e4389d497c2924c9c90cda257f01995de60be655229"
    else
      url "https://github.com/leandrocp/mdex_cli/releases/download/v0.1.0/mdex-x86_64-darwin.tar.gz"
      sha256 "24fea7e70df47f9d5f7949a84dab1df54228bc61ff97d746603badc256951c50"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/leandrocp/mdex_cli/releases/download/v0.1.0/mdex-aarch64-linux.tar.gz"
      sha256 "5805b0d28964a46e53187366c88d5718725867010ce2587783708e2ca931f489"
    else
      url "https://github.com/leandrocp/mdex_cli/releases/download/v0.1.0/mdex-x86_64-linux.tar.gz"
      sha256 "491ff423d6143aad2cfd3d6666e6ab79a292a957b72881d4beb1db2fa0174734"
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
