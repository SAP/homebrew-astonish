# typed: false
# frozen_string_literal: true

class Astonish < Formula
  desc "AI-powered terminal assistant"
  homepage "https://github.com/SAP/astonish"
  version "3.9.4"
  license "MIT"

  on_macos do
    on_intel do
      url "https://github.com/SAP/astonish/releases/download/v3.9.4/astonish-darwin-amd64"
      sha256 "7ebe5a5f50fd4404eaddd93ead8d2adaf331866d7b21683909432d70802d2aa6"
    end

    on_arm do
      url "https://github.com/SAP/astonish/releases/download/v3.9.4/astonish-darwin-arm64"
      sha256 "2d3c1c70630c6a7531384324a3475bc2f0c5b1328727eb2557397c8789ba001b"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/SAP/astonish/releases/download/v3.9.4/astonish-linux-amd64"
      sha256 "d7265a508af278420712c9d127eab1083f9da0e7d9536c3a4e50f477d5eab584"
    end

    on_arm do
      url "https://github.com/SAP/astonish/releases/download/v3.9.4/astonish-linux-arm64"
      sha256 "1180dc619aa3c074b26bdd0af5c0ea7f403067bf326602a884b7283dc8ea5e32"
    end
  end

  def install
    binary_name = "astonish"
    downloaded_file = Dir["astonish-*"].first || "astonish"
    
    if File.exist?(downloaded_file)
      bin.install downloaded_file => binary_name
    else
      bin.install binary_name
    end
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/astonish --version", 2)
  end
end
