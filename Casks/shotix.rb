# Cask for NoiXdev/homebrew-tap.
# Placeholder version and checksum: the first real Shotix release replaces both.
cask "shotix" do
  version "0.1.0"
  sha256 :no_check

  url "https://github.com/NoiXdev/shotix/releases/download/v#{version}/Shotix_#{version}_universal.dmg"
  name "Shotix"
  desc "Full-page website screenshots at several sizes, light and dark"
  homepage "https://www.noix.dev/projekte/shotix"

  # Matches bundle.macOS.minimumSystemVersion (13.0) in the app's config.
  depends_on macos: :ventura

  app "Shotix.app"
  # The `shotix` command line tool ships inside the app bundle.
  binary "#{appdir}/Shotix.app/Contents/MacOS/shotix"

  # `config_dir` and `data_dir` are both Application Support on macOS, so this
  # one entry removes the library and the downloaded browser engine together.
  zap trash: [
    "~/Library/Application Support/dev.noix.shotix",
    "~/Library/Caches/dev.noix.shotix",
    "~/Library/Saved Application State/dev.noix.shotix.savedState",
    "~/Library/WebKit/dev.noix.shotix",
  ]
end
