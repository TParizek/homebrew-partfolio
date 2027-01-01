class Partfolio < Formula
  desc "Local workshop for designing 3D-printable parts with a coding agent"
  homepage "https://github.com/TParizek/partfolio"
  # The release workflow of TParizek/partfolio rewrites the next two lines.
  url "https://github.com/TParizek/partfolio/archive/refs/tags/v1.0.0.tar.gz"
  sha256 "5d1c142df94b829f6fcf857ad03f0a565a5ee9a3850d4770867c014a3133a7e8"
  license "MIT"

  # The pinned CadQuery environment exists for Apple Silicon only.
  depends_on arch: :arm64
  depends_on :macos
  depends_on "python@3.14"

  def install
    libexec.install Dir["*"]
    (bin/"partfolio").write_env_script libexec/"partfolio",
      PARTFOLIO_BASE_PYTHON: formula_opt_bin("python@3.14")/"python3.14"
  end

  def caveats
    <<~EOS
      Finish the setup once:
        partfolio setup    # CadQuery into ~/.local/share/partfolio/venv (large download)
        partfolio init     # your workshop folder, ~/Partfolio unless you name another
        partfolio serve --open

      Rendering needs Blender:
        brew install --cask blender

      After an upgrade, `partfolio doctor` says whether `partfolio setup` must run again.
    EOS
  end

  test do
    assert_equal version.to_s, shell_output("#{bin}/partfolio --version").strip
    system bin/"partfolio", "init", testpath/"workshop"
    system bin/"partfolio", "new", "demo", "--title", "Demo"
    assert_match "demo", shell_output("#{bin}/partfolio list")
    assert_path_exists testpath/"workshop/projects/demo/model.py"
  end
end
