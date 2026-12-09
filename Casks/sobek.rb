cask "sobek" do
  version "0.3.0"

  on_arm do
    sha256 "d65152d5463f67b598a612f1c7641137a7e88abdbdbc15cebd7447f54ed4b489"
    url "https://github.com/Da-Vinskea/sobek/raw/main/Sobek-for-Mac.zip",
        verified: "github.com/Da-Vinskea/sobek/"
  end
  on_intel do
    sha256 "2cbecfaf2a38fe83c1ef1e76d914e280960829b089ef7c7d836c655096b2ded8"
    url "https://github.com/Da-Vinskea/sobek/raw/main/Sobek-for-Mac-Intel.zip",
        verified: "github.com/Da-Vinskea/sobek/"
  end

  name "Sobek"
  desc "Game: build your own world block by block, play it, and visit everybody else's"
  homepage "https://www.xluto.com/pavo"

  depends_on macos: ">= :big_sur"

  app "Sobek/Sobek.app"

  postflight do
    # Sobek isn't signed by Apple yet: let it open without the "unidentified developer" block
    system_command "/usr/bin/xattr", args: ["-dr", "com.apple.quarantine", "#{appdir}/Sobek.app"]
  end

  zap trash: [
    "~/Library/Application Support/Sobek",
    "~/Library/Logs/Sobek.log",
  ]

  caveats <<~EOS
    Open Sobek and log in with your Xluto account.
    Sobek is $5 once at xluto.com/pavo (a Pavo you bought counts), or free when 5 friends buy it from your link.
    On an Intel Mac it sets up its window part the first time it opens, with Python 3.10 or newer
    (brew install python@3.12).
  EOS
end
