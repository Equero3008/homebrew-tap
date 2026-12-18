class Zehn < Formula
  desc "10-finger touch-typing trainer for the terminal"
  homepage "https://github.com/Equero3008/zehn"
  url "https://github.com/Equero3008/zehn/archive/refs/tags/v1.2.1.tar.gz"
  sha256 "90caeeea6f2a99c2832477adc2db53b15d50dbdf98022ac4567a92b9debfdaab"
  license "MIT"
  head "https://github.com/Equero3008/zehn.git", branch: "main"

  depends_on "python@3.15"

  def python3
    formula_opt_bin("python@3.15")/"python3.15"
  end

  def install
    libexec.install "zehn"
    system python3, "-m", "compileall", "-q", libexec/"zehn"
    (bin/"zehn").write <<~SH
      #!/bin/sh
      PYTHONPATH="#{libexec}" exec "#{python3}" -m zehn "$@"
    SH
  end

  test do
    assert_match(/^zehn \d+\.\d+/, shell_output("#{bin}/zehn --version"))
    lessons = shell_output("#{bin}/zehn --data #{testpath}/progress.json lessons")
    assert_match "F J — anchor keys", lessons
    assert_match "Practice", shell_output("#{bin}/zehn --data #{testpath}/progress.json stats")
  end
end
