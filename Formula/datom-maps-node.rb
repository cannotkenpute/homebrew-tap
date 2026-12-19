class DatomMapsNode < Formula
  desc "Outbound-only node for the datom.maps network"
  homepage "https://map.datom.world"
  url "https://map.datom.world/brew/datom-maps-node-0.7.1.tar.gz"
  sha256 "0065dd865634f5b842438ce97cfea894d06f2b6187836e9eac3bb6bbd21c019d"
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
