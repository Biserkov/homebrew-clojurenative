class ClojureNative < Formula
  desc "The native Clojure dialect hosted on LLVM with seamless C++ interop."
  homepage "https://jank-lang.org"
  url "https://cache.jank-lang.org/jank_0.1-1_aarch64.tar.gz"
  version "0.1"
  license "MPL-2.0"

  depends_on "boost"
  depends_on "libzip"
  depends_on "zlib"

  skip_clean "bin/jank"

  def install
    (buildpath/"usr/local").cd do
      cp_r Dir["*"], prefix
    end
  end

  test do
    cljn = bin/"jank"

    assert_predicate cljn, :exist?, "jank must exist"
    assert_predicate cljn, :executable?, "jank must be executable"

    health_check = pipe_output("#{cljn} check-health")
    assert_match "ClojureNative can aot compile working binaries", health_check
  end
end
