# Cask for NoiXdev/homebrew-tap. Bumped by MacCommander's release workflow,
# which dispatches bump.yml with the checksum of the DMG it just uploaded.
#
# Casks carry a `version` and interpolate it into the url — the opposite of a
# formula. See SETUP.md.
cask "maccommander" do
  version "0.2.1"
  sha256 "240bc31abbc593a351576a2b146c81ec511fd64e036c275ad8f81f83dac14cf9"

  url "https://github.com/NoiXdev/mac-commander/releases/download/v#{version}/MacCommander-#{version}.dmg"
  name "MacCommander"
  desc "Native file manager with an optional dual-pane mode"
  homepage "https://github.com/NoiXdev/mac-commander"

  # LSMinimumSystemVersion in the app's Info.plist is 15.0.
  depends_on macos: :sequoia

  app "MacCommander.app"

  # From the app's data page (docs.noix.dev/maccommander/reference/data-and-privacy).
  # Settings live in the preferences domain `dev.noix.MacCommander`; saved
  # shares in Application Support. Files opened from archives sit in $TMPDIR
  # and are emptied at every launch and quit, so they need no entry here.
  #
  # `zap` does NOT remove share passwords: those live in the macOS Keychain,
  # which a cask cannot delete and should not try to.
  zap trash: [
    "~/Library/Application Support/MacCommander",
    "~/Library/Preferences/dev.noix.MacCommander.plist",
    "~/Library/Saved Application State/dev.noix.MacCommander.savedState",
  ]
end
