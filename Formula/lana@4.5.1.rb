class LanaAT451 < Formula
  desc "Verified register-based language with explicit uncertainty"
  homepage "https://github.com/oponite/lana"
  url "https://github.com/oponite/lana/releases/download/v4.5.1/lana-4.5.1-source.tar.gz"
  sha256 "b7fd7fcd60a33fc023a3881bec81ea40f2cdb0c050eb5265781351e09845fb63"
  license "Apache-2.0"

  keg_only "exact releases must not replace the default lana command"

  depends_on "python@3.14" => :build
  depends_on "rust" => :build

  def install
    system "python3", "tools/build.py", "install", "--prefix", prefix
  end

  test do
    assert_match "Lana #{version} (LABC v2,", shell_output("#{bin}/lana version")
    system bin/"lana", "new", "hello-lana"
    Dir.chdir("hello-lana") do
      system bin/"lana", "build"
      system bin/"lana", "run"
    end
  end
end
