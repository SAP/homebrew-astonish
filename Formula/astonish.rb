# typed: false
# frozen_string_literal: true

class Astonish < Formula
  desc "AI-powered terminal assistant"
  homepage "https://github.com/SAP/astonish"
  version "3.9.2"
  license "MIT"

  on_macos do
    on_intel do
      url "https://github.com/SAP/astonish/releases/download/v3.9.2/astonish-darwin-amd64"
      sha256 "342886973aaa8922e7b884103cde7a111cefdcb1a8695fcc055cefd8d795fc59"
    end

    on_arm do
      url "https://github.com/SAP/astonish/releases/download/v3.9.2/astonish-darwin-arm64"
      sha256 "291d78fbd5757dcb5439ad77fc755dec128bde05e5ab7bc72d664622b37b217c"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/SAP/astonish/releases/download/v3.9.2/astonish-linux-amd64"
      sha256 "423c2347bcd4ee7c09294e8c6e5d3c9d241625b61926defcd52ada0ada5eb644"
    end

    on_arm do
      url "https://github.com/SAP/astonish/releases/download/v3.9.2/astonish-linux-arm64"
      sha256 "5ce0db0450df3309fdb0bbaf2d9dd3a3aa1f240ce3d0c6016a78c300a38b5672"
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
