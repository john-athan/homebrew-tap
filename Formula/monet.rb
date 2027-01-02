class Monet < Formula
  desc "Menu bar agent and local file viewer for a self-hosted Monet photo library"
  homepage "https://github.com/john-athan/monet"
  url "https://github.com/john-athan/monet/archive/refs/tags/v0.10.0.tar.gz"
  sha256 "20a4948ead5cad08df27231e6a4a41e64bce614aaed2713aa86d68e65d3b7886"
  license "MIT"

  depends_on :macos

  def install
    # Builds Monet.app from source with swiftc. The viewer page it serves is
    # generated and committed (mac/Resources/viewer.html), so no Bun is needed.
    cd "mac" do
      system "./build.sh"
      prefix.install "build/Monet.app"
      # Copies the app to /Applications and signs it with a certificate made on
      # this Mac, so the Photos permission survives an upgrade.
      libexec.install "tools/install-app.sh", "tools/sign-app.sh"
    end
    (bin/"monet").write <<~SH
      #!/bin/bash
      app="/Applications/Monet.app"
      [ -d "$app" ] || app="#{prefix}/Monet.app"
      exec "$app/Contents/MacOS/monet" "$@"
    SH
    (bin/"monet").chmod 0755
    (bin/"monet-install").write <<~SH
      #!/bin/bash
      exec "#{libexec}/install-app.sh" "#{prefix}/Monet.app" "$@"
    SH
    (bin/"monet-install").chmod 0755
  end

  def caveats
    <<~EOS
      Monet has to live in /Applications, both for "Beim Anmelden starten"
      and for Finder's "Öffnen mit":
        monet-install
      Run it again after every upgrade.

      Open files without uploading:   monet view <files>
      Make Monet the default app:     monet defaults set <images|pdf|sheets|docs|text|all>
      Give each type back:            monet defaults reset
    EOS
  end

  test do
    assert_match "usage", shell_output("#{bin}/monet defaults set 2>&1", 2)
  end
end
