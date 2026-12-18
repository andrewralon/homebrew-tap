cask "keycuts" do
  arch arm: "arm64", intel: "x64"

  version "2.3.2"
  sha256 arm:   "36eaed5209d76b5e187ef66a273c7959c518f1d538653bfbc020b9f91e6fe507",
         intel: "06b4b8babd9411e7f28e6950c567cf2b706d60eadb79dfd3a0c81dbaaa428d05"

  url "https://github.com/andrewralon/keycuts/releases/download/v#{version}/keycuts-setup-#{arch}.pkg"
  name "keycuts"
  desc "Open anything by nickname: from Terminal, or from the Run box"
  homepage "https://github.com/andrewralon/keycuts"

  # The app installs its own updates (#370), so brew upgrade leaves it alone unless asked with --greedy
  auto_updates true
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
