class Tidyup < Formula
  desc "Sort a folder by file type, with preview and undo"
  homepage "https://github.com/eenesyilmz/tidyup"
  url "https://github.com/eenesyilmz/tidyup/archive/refs/tags/v0.3.0.tar.gz"
  sha256 "ce8c71869195ef01ddf54664224db42a28b68f9ef91d0a02d085290302d8eeae"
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
