class Sobek < Formula
  desc "Game: build your own world block by block, play it, and visit everybody else's"
  homepage "https://www.xluto.com/pavo"
  url "https://github.com/Da-Vinskea/sobek/raw/main/Sobek-for-Linux.zip"
  version "0.3.0"
  sha256 "0ada43c0b3adb3a3c3c32b4217cc07e3223cbde8c104f7acb5a9a2dc92871da0"

  depends_on :linux
  depends_on "python@3.12"

  def install
    libexec.install Dir["*"]
    chmod 0755, libexec/"sobek.sh"
    (bin/"sobek").write <<~EOS
      #!/bin/sh
      export PATH="#{Formula["python@3.12"].opt_libexec}/bin:$PATH"
      exec "#{libexec}/sobek.sh" "$@"
    EOS
  end

  def caveats
    <<~EOS
      Type sobek to open it, then log in with your Xluto account.
      Sobek is $5 once at xluto.com/pavo (a Pavo you bought counts).
    EOS
  end

  test do
    assert_predicate libexec/"sobek/sobek.py", :exist?
  end
end
