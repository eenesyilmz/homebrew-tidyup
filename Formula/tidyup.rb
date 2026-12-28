class Tidyup < Formula
  desc "Sort a folder by file type, with preview and undo"
  homepage "https://github.com/eenesyilmz/tidyup"
  url "https://github.com/eenesyilmz/tidyup/archive/refs/tags/v0.2.1.tar.gz"
  sha256 "cb4ca7be6a25e634db1146f5342a9319209a7e74dc00f286434e830e90fedc23"
  license "MIT"

  depends_on :macos
  depends_on "python@3.15"

  def install
    libexec.install "tidyup.py"
    (bin/"tidyup").write <<~SH
      #!/bin/bash
      exec "#{formula_opt_bin("python@3.15")}/python3.15" "#{opt_libexec}/tidyup.py" "$@"
    SH
  end

  test do
    (testpath/"a.pdf").write "x"
    assert_match "Documents", shell_output("#{bin}/tidyup #{testpath}")
  end
end
