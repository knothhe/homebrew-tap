cask "racomi" do
  version "0.1.12"
  sha256 "f16ccb71569b279e9f4cc036e584f541532a25cede2c6f1503270e12fddc435e"

  url "https://github.com/knothhe/racomi/releases/download/v#{version}/racomi-#{version}-aarch64-macos.zip"
  name "racomi"
  desc "Local Agent Skill manager"
  homepage "https://github.com/knothhe/racomi"

  livecheck do
    url :url
    strategy :github_latest
  end

  auto_updates true
  depends_on arch: :arm64
  depends_on macos: :ventura

  app "racomi.app"

  uninstall quit: "com.knothhe.racomi"
end
