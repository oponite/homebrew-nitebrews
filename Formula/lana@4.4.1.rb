class LanaAT441 < Formula
  desc "Verified register-based language with explicit uncertainty"
  homepage "https://github.com/oponite/lana"
  url "https://github.com/oponite/lana/releases/download/v4.4.1/lana-4.4.1-source.tar.gz"
  sha256 "4e70e66d689f0d4feef201318d601215470dcc936afd442bc8f84ef6e1d70449"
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
