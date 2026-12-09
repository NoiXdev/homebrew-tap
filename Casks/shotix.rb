# Cask for NoiXdev/homebrew-tap. Bumped by Shotix's release workflow, which
# dispatches bump.yml with the checksum of the DMG it just uploaded.
cask "shotix" do
  # Placeholders until the first release; bump.yml rewrites both. Its edit
  # only matches a quoted checksum string, so the placeholder is 64 zeros in
  # quotes: the symbol `:no_check` would be left alone and fail the bump.
  # Merge this cask right before the first release is dispatched.
  version "1.0.0"
  sha256 "5d210208967fd6cac6ee5ac4234bb5a64566dfaa31fd55f2f31dc344d8824258"

  url "https://github.com/NoiXdev/shotix/releases/download/v#{version}/Shotix_#{version}_universal.dmg",
      verified: "github.com/NoiXdev/shotix/"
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
