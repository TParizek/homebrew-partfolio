cask "partfolio" do
  # The release workflow of TParizek/partfolio rewrites the next two lines.
  version "1.0.0"
  sha256 "50b5e8ca8b06aef83841f178cdd156d3b699d28810d48371aa689394f9699e97"

  url "https://github.com/TParizek/partfolio/releases/download/v#{version}/Partfolio-#{version}.zip"
  name "Partfolio"
  desc "Local workshop for designing 3D-printable parts with a coding agent"
  homepage "https://github.com/TParizek/partfolio"

  depends_on arch: :arm64
  depends_on formula: "tparizek/partfolio/partfolio"
  depends_on macos: :ventura

  app "Partfolio.app"

  # The workshop folder with your projects is yours and is never removed.
  zap trash: [
    "~/.config/partfolio",
    "~/.local/share/partfolio",
  ]

  caveats <<~EOS
    Open Partfolio from Launchpad or Spotlight. The first launch downloads the
    CAD packages (large) and creates your workshop folder in ~/Partfolio.

    Rendering needs Blender:
      brew install --cask blender
  EOS
end
