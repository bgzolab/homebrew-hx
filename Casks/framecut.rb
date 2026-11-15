# typed: strict
# frozen_string_literal: true

cask "framecut" do
  version "0.1.3"
  sha256 "3eef06f0f17ae4eee15d8fdab34d3278175cbe71ebc226d9cf88e5ce862c4cd3"

  url "https://github.com/lidedongsn/frame-cut/releases/download/v#{version}/FrameCut-#{version}.dmg"
  name "FrameCut"
  desc "Vlog video editor"
  homepage "https://github.com/lidedongsn/frame-cut"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on arch: :arm64
  depends_on macos: :sonoma

  app "FrameCut.app"

  zap trash: [
    "~/Library/Caches/com.lidedongsn.framecut",
    "~/Library/Preferences/com.lidedongsn.framecut.plist",
    "~/Library/Saved Application State/com.lidedongsn.framecut.savedState",
  ]

  caveats do
    <<~EOS
      FrameCut is not notarized. If macOS blocks the first launch, open
      System Settings → Privacy & Security and click "Open Anyway".
    EOS
  end
end
