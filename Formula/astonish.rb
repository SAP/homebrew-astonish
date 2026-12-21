# typed: false
# frozen_string_literal: true

class Astonish < Formula
  desc "AI-powered terminal assistant"
  homepage "https://github.com/SAP/astonish"
  version "3.9.5"
  license "MIT"

  on_macos do
    on_intel do
      url "https://github.com/SAP/astonish/releases/download/v3.9.5/astonish-darwin-amd64"
      sha256 "8a678381f6cacf3f00ef6f58528da7cda12dba076ec339d748505291c33748d2"
    end

    on_arm do
      url "https://github.com/SAP/astonish/releases/download/v3.9.5/astonish-darwin-arm64"
      sha256 "2b71ba29d3bf87173a1991db04a8a3591b4d0b18b5fd613987805f135a03fc30"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/SAP/astonish/releases/download/v3.9.5/astonish-linux-amd64"
      sha256 "468f2605052d8440669448f5b32d18d32d1215f09605cefac14cedb349fbc4d0"
    end

    on_arm do
      url "https://github.com/SAP/astonish/releases/download/v3.9.5/astonish-linux-arm64"
      sha256 "e5563fa23f35549200af3909a69711c69c4f49dacc365ec23b9f8f8e594f0b90"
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
