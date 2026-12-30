cask "bilanz" do
  version "0.1.0"
  sha256 :no_check

  url "https://github.com/shinking02/bilanz/releases/download/v#{version}/Bilanz.zip"
  name "Bilanz"
  desc "Personal asset and cash flow tracker"
  homepage "https://github.com/shinking02/bilanz"

  depends_on macos: :golden_gate

  app "Bilanz.app"
end
