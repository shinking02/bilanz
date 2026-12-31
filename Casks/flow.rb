cask "flow" do
  version "0.1.0"
  sha256 :no_check

  url "https://github.com/shinking02/flow/releases/download/v#{version}/Flow.zip"
  name "Flow"
  desc "Personal asset and cash flow tracker"
  homepage "https://github.com/shinking02/flow"

  depends_on macos: :golden_gate

  app "Flow.app"
end
