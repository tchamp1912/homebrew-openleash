# typed: false
# frozen_string_literal: true

class Openleash < Formula
  desc "Security-first privilege and access management system for AI agents"
  homepage "https://github.com/tchamp1912/openleash"
  version "0.1.0"
  license "Apache-2.0"
  head "https://github.com/tchamp1912/openleash.git", branch: "main"

  depends_on "rust" => :build
  depends_on "protobuf" => :build

  def install
    system "cargo", "build", "--release", "--locked"
    bin.install "target/release/openleashd"
    bin.install "target/release/openleash"
  end

  test do
    assert_match "openleash", shell_output("#{bin}/openleash --help", 1)
    assert_match "openleashd", shell_output("#{bin}/openleashd --help", 1)
  end
end
