class Taskflow < Formula
  desc "開発者の作業記憶を外部化するタスク管理 CLI"
  homepage "https://github.com/imaeda-adeams/taskflow-releases"
  version "0.3.0"
  url "https://github.com/imaeda-adeams/taskflow-releases/releases/download/v#{version}/taskflow-aarch64-apple-darwin"
  sha256 "258a28cdb8a5472d83b1ba253d942cc9c769257b5e2e4d5287a8ccca1a71f7c9"
  license :cannot_represent

  depends_on arch: :arm64
  depends_on :macos

  def install
    bin.install "taskflow-aarch64-apple-darwin" => "taskflow"
  end

  test do
    system bin/"taskflow", "--version"
  end
end
