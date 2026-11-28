cask "kakiire" do
  version "0.11.1"
  sha256 "db08155a59e7c61ec058b29e08ca9e2a8f61259abe0474eae7a5808dc2684221"

  url "https://github.com/sumihiro3/kakiire/releases/download/v#{version}/Kakiire.dmg"
  name "Kakiire"
  desc "Screenshot annotation app"
  homepage "https://kakiire.tep-lab.com/"

  depends_on arch: :arm64
  depends_on macos: :sequoia

  app "Kakiire.app"

  zap trash: [
    "~/Library/Containers/com.tep-lab.kakiire",
    "~/Library/Containers/com.tep-lab.kakiire.preview",
    "~/Library/Containers/com.tep-lab.kakiire.thumbnail",
  ]
end
