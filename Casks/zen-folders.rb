# typed: strict
# frozen_string_literal: true

cask "zen-folders" do
  version "1.2.2"
  sha256 "777027b9c903bc6fcba5ecf0f3b248e8bf04131095ceb94a0d2bf8142019b0bf"

  url "https://github.com/SanketHiremath/zen_folders/releases/download/v#{version}/ZenFolders-#{version}.dmg"
  name "Zen Folders"
  desc "Windows Explorer-style file manager"
  homepage "https://github.com/SanketHiremath/zen_folders"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on arch: :arm64
  depends_on macos: :ventura

  app "Zen Folders.app"

  zap trash: [
    "~/Library/Application Support/zen",
    "~/Library/Caches/zen",
  ]

  caveats do
    <<~EOS
      Zen Folders is not notarized. If macOS blocks the first launch, open
      System Settings → Privacy & Security and click "Open Anyway".

      Grant Full Disk Access in the same pane for full browsing and the Trash view.
    EOS
  end
end
