# Homebrew cask. Lives in github.com/tammaroivan/homebrew-tap as Casks/cuttle.rb;
# scripts/release.sh writes an updated copy (version + sha256) to build/cuttle.rb.
cask "cuttle" do
  version "0.2.7"
  sha256 "3caada1713934e1f21ab2a9958f0f3142f14f3e4744eac21a9ec83b18a19d6c4"

  url "https://github.com/tammaroivan/cuttle/releases/download/v#{version}/Cuttle-#{version}.zip"
  name "Cuttle"
  desc "Masks personal data and secrets in logs and text you paste"
  homepage "https://github.com/tammaroivan/cuttle"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on macos: :ventura

  app "Cuttle.app"

  # Cuttle is signed with its own certificate but not notarised by Apple, so Gatekeeper would refuse
  # to open the download. Clearing the quarantine flag lets it open like a locally built app.
  postflight_steps do
    run "/usr/bin/xattr", args: ["-dr", "com.apple.quarantine", "{{appdir}}/Cuttle.app"]
  end

  uninstall quit: "com.ivantammaro.cuttle"

  zap trash: "~/Library/Preferences/com.ivantammaro.cuttle.plist"

  caveats <<~EOS
    Cuttle needs Accessibility access to catch ⌘V. macOS asks on first launch
    (System Settings → Privacy & Security → Accessibility).

    Cuttle is not notarised by Apple; this cask removes the download quarantine
    flag so it opens. The source is at #{homepage}.
  EOS
end
