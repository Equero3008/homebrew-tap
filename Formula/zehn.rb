class Zehn < Formula
  desc "10-finger touch-typing trainer for the terminal"
  homepage "https://github.com/Equero3008/10finger-cli-trainer"
  url "https://github.com/Equero3008/10finger-cli-trainer/archive/refs/tags/v1.2.1.tar.gz"
  sha256 "556a99bc6da9452c651030edb6cd398d92b2d53a7d24516867a0afa630b13791"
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
