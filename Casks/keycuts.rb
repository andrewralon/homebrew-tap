cask "keycuts" do
  arch arm: "arm64", intel: "x64"

  version "2.3.1"
  sha256 arm:   "b750cdda47ae566d8096e425b30ab42ed32dc37f466dde5786712e835a7e0e07",
         intel: "6b3e6bc7d606fd4e366e8db6c4881fe0f189e0da712dbcb9a9ff0de3c74de231"

  url "https://github.com/andrewralon/keycuts/releases/download/v#{version}/keycuts-setup-#{arch}.pkg"
  name "keycuts"
  desc "Open anything by nickname: from Terminal, or from the Run box"
  homepage "https://github.com/andrewralon/keycuts"

  depends_on macos: :ventura

  pkg "keycuts-setup-#{arch}.pkg"

  # The CLI (keycuts, and keypaste through its shim) is linked onto PATH
  binary "#{appdir}/keycuts.app/Contents/MacOS/keycuts"

  uninstall quit:    "com.teamralon.keycuts",
            pkgutil: "com.teamralon.keycuts"

  zap trash: [
    "~/Library/Application Support/keycuts",
    "~/Library/Services/keycut this!.workflow",
  ]
end
