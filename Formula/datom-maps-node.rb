class DatomMapsNode < Formula
  desc "Outbound-only node for the datom.maps network"
  homepage "https://map.datom.world"
  url "https://map.datom.world/brew/datom-maps-node-0.7.5.tar.gz"
  sha256 "a8329561825184d2f09cb1075857c21ea03ade1fda32647c277fc8ac529d873d"
  license "Unlicense"

  depends_on "node"

  def install
    libexec.install "datom-maps-node.mjs", "dht.mjs", "onboarding.mjs",
                    "replica.mjs", "datom-sync.mjs", "README.md", "CHANGELOG.md", "LICENSE",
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
