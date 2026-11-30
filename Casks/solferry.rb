cask "solferry" do
  arch arm: "aarch64", intel: "x86_64"

  version "0.0.6"
  sha256 arm:   "faffe1f24e6d360ecb279f01cc3fb51cbfe33e870f5e2bebbe73377b4a78dd80",
         intel: "c1ab02cb3c94a8bf5f295a4fdaf83f97656bd8719d93850e948f673cf9a51d19"

  url "https://github.com/berkinory/solferry/releases/download/v#{version}/Solferry-macos-#{arch}.dmg"
  name "Solferry"
  desc "Send files between your devices without an account"
  homepage "https://github.com/berkinory/solferry"

  auto_updates true
  depends_on macos: :monterey

  app "Solferry.app"
  binary "#{appdir}/Solferry.app/Contents/MacOS/solferry"

  zap trash: [
    "~/Library/Application Support/solferry",
    "~/Library/Saved Application State/app.solferry.desktop.savedState",
  ]
end
