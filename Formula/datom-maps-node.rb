class DatomMapsNode < Formula
  desc "Outbound-only node for the datom.maps network"
  homepage "https://map.datom.world"
  url "https://map.datom.world/brew/datom-maps-node-0.7.3.tar.gz"
  sha256 "2a195426acabc766541146c3f429b8f3d4c821a4b8b4f37b757146da1a525f74"
  license "Unlicense"

  depends_on "node"

  def install
    libexec.install "datom-maps-node.mjs", "dht.mjs", "onboarding.mjs",
                    "replica.mjs", "datom-sync.mjs", "README.md", "LICENSE",
                    "vendor"
    # the node resolves its sibling .mjs files + vendor/ relative to the real
    # path of the script, so the wrapper just execs it
    (bin/"datom-maps-node").write <<~EOS
      #!/bin/sh
      exec node "#{opt_libexec}/datom-maps-node.mjs" "$@"
    EOS
    (bin/"datom-maps").write <<~EOS
      #!/bin/sh
      exec node "#{opt_libexec}/datom-maps-node.mjs" "$@"
    EOS
    chmod 0755, bin/"datom-maps-node", bin/"datom-maps"
  end

  test do
    assert_match "datom-maps-node v", shell_output("#{bin}/datom-maps-node version")
  end
end
