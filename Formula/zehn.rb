class Zehn < Formula
  desc "10-finger touch-typing trainer for the terminal"
  homepage "https://github.com/Equero3008/10finger-cli-trainer"
  url "https://github.com/Equero3008/10finger-cli-trainer/archive/refs/tags/v1.2.0.tar.gz"
  sha256 "2a0b5c5063c5d1f24f880b5a22d340505e5ba925c3abcac3feca6fb85976c51e"
  license "MIT"
  head "https://github.com/Equero3008/10finger-cli-trainer.git", branch: "main"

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
