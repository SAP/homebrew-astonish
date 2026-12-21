# typed: false
# frozen_string_literal: true

class Astonish < Formula
  desc "AI-powered terminal assistant"
  homepage "https://github.com/SAP/astonish"
  version "3.9.6"
  license "MIT"

  on_macos do
    on_intel do
      url "https://github.com/SAP/astonish/releases/download/v3.9.6/astonish-darwin-amd64"
      sha256 "9e8965831834978b7cfac19a56fedb3cf6d7d3024fd654b25bc1064a3a3c36a6"
    end

    on_arm do
      url "https://github.com/SAP/astonish/releases/download/v3.9.6/astonish-darwin-arm64"
      sha256 "29ae7feaaf79c7579b60ecc7eb29b84115ba81d7f344a9a840ab1611a5648a09"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/SAP/astonish/releases/download/v3.9.6/astonish-linux-amd64"
      sha256 "0eabe013cee977645e0fa389bab3beaca43bd9f9c4046566e055fd8b54fe0d95"
    end

    on_arm do
      url "https://github.com/SAP/astonish/releases/download/v3.9.6/astonish-linux-arm64"
      sha256 "1572ecda09e6ef08b2157e430d58ad5341458c56edf0bb228105c6c18e090113"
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
