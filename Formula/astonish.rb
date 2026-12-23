# typed: false
# frozen_string_literal: true

class Astonish < Formula
  desc "AI-powered terminal assistant"
  homepage "https://github.com/SAP/astonish"
  version "3.9.7"
  license "MIT"

  on_macos do
    on_intel do
      url "https://github.com/SAP/astonish/releases/download/v3.9.7/astonish-darwin-amd64"
      sha256 "5f72900d1ca0f1a03d9c0536c851b0c76e1833709fb8236c7f113e2606198f39"
    end

    on_arm do
      url "https://github.com/SAP/astonish/releases/download/v3.9.7/astonish-darwin-arm64"
      sha256 "a842ebfd283e2048caf1c3c687650303e65e96733cf729becbd742446e0a2df9"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/SAP/astonish/releases/download/v3.9.7/astonish-linux-amd64"
      sha256 "84b90cdfb7e6334bcc37880d811ab2de5812da881d4d6d1796bf1ba19e599937"
    end

    on_arm do
      url "https://github.com/SAP/astonish/releases/download/v3.9.7/astonish-linux-arm64"
      sha256 "94fa566869d4280cf9143a83d325cc7f85f0440bdf3ad8dd88bb8e45b54a1e6e"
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
