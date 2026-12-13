class V2rayRulesDat < Formula
    desc "Enhanced V2Ray rules dat files"
    homepage "https://github.com/loyalsoldier/v2ray-rules-dat"
    license "GPL-3.0-only"
    version "202612122204"

    $v2rayRulesDat_version = "202612122204"
    $url_geosite = "https://github.com/Loyalsoldier/v2ray-rules-dat/releases/download/202612122204/geosite.dat"
    $sha_geosite = "eebe2743c40a65d3197f272c853bfd48cde5a4b86fb40f0d6c55ec3ad46b23cb"
    $url_geoip = "https://github.com/Loyalsoldier/v2ray-rules-dat/releases/download/202612122204/geoip.dat"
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