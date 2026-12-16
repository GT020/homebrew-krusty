class Krusty < Formula
  desc "Native Kubernetes desktop client built with GPUI"
  homepage "https://github.com/GT020/krusty"
  url "https://github.com/GT020/krusty/archive/refs/tags/v0.0.6.tar.gz"
  sha256 "68539aeaf6ae8b4665203e18b4f6a5bb5c771854c1391d94ea2f565d6ab2f38b"
  license "GPL-2.0-only"

  head "https://github.com/GT020/krusty.git", branch: "main"

  depends_on "rust" => :build

  def install
    system "cargo", "install", *std_cargo_args

    on_macos do
      app = prefix/"krusty.app"
      (app/"Contents/MacOS").mkpath
      (app/"Contents/Resources").mkpath

      system "cp", bin/"krusty", app/"Contents/MacOS/krusty"
      system "chmod", "0755", app/"Contents/MacOS/krusty"

      iconset = buildpath/"krusty.iconset"
      iconset.mkpath
      [16, 32, 128, 256, 512].each do |size|
        system "sips", "-z", size.to_s, size.to_s, "assets/app-icon.png",
               "--out", (iconset/"icon_#{size}x#{size}.png").to_s
        system "sips", "-z", (size * 2).to_s, (size * 2).to_s, "assets/app-icon.png",
               "--out", (iconset/"icon_#{size}x#{size}@2x.png").to_s
      end
      system "iconutil", "-c", "icns", iconset.to_s,
             "-o", (app/"Contents/Resources/krusty.icns").to_s

      plist = File.read("packaging/macos/Info.plist").gsub("@VERSION@", version.to_s)
      File.write(app/"Contents/Info.plist", plist)

      # Locally built apps are not quarantined, but an ad-hoc signature keeps
      # Apple Silicon happy and makes the bundle runnable after being copied.
      system "codesign", "--force", "--deep", "--sign", "-", app
    end
  end

  def caveats
    on_macos do
      <<~EOS
        krusty was built from source on this machine and installed as an app bundle:
          open "$(brew --prefix krusty)/krusty.app"

        The `krusty` command is also available in your PATH.
      EOS
    end
  end

  test do
    assert_predicate bin/"krusty", :executable?
    on_macos do
      assert_predicate prefix/"krusty.app/Contents/MacOS/krusty", :executable?
      assert_predicate prefix/"krusty.app/Contents/Info.plist", :exist?
    end
  end
end
