class LanaAT450 < Formula
  desc "Verified register-based language with explicit uncertainty"
  homepage "https://github.com/oponite/lana"
  url "https://github.com/oponite/lana/releases/download/v4.5.0/lana-4.5.0-source.tar.gz"
  sha256 "a788b144998544e5c9a89f02ce4192b56f83b5a8e33b615e8effd658e36cb4d3"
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
