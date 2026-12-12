class V2rayRulesDat < Formula
    desc "Enhanced V2Ray rules dat files"
    homepage "https://github.com/loyalsoldier/v2ray-rules-dat"
    license "GPL-3.0-only"
    version "202612112204"

    $v2rayRulesDat_version = "202612112204"
    $url_geosite = "https://github.com/Loyalsoldier/v2ray-rules-dat/releases/download/202612112204/geosite.dat"
    $sha_geosite = "593c8b7bc379ca8eebf068fb5b2abebe18a5e5e5283ab118e1a077e77d05f6b0"
    $url_geoip = "https://github.com/Loyalsoldier/v2ray-rules-dat/releases/download/202612112204/geoip.dat"
    $sha_geoip = "51f2d65dc6427334235b09e1477963c087241d25f0c16bbf9da744d1f4b51013"

    url $url_geosite
    sha256 $sha_geosite

    resource "geoip.dat" do
      url $url_geoip
      sha256 $sha_geoip
    end

    def install
      pkgshare.install "geosite.dat"
      resource("geoip.dat").stage do
        pkgshare.install "geoip.dat"
      end
    end
end