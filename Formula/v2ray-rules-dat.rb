class V2rayRulesDat < Formula
    desc "Enhanced V2Ray rules dat files"
    homepage "https://github.com/loyalsoldier/v2ray-rules-dat"
    license "GPL-3.0-only"
    version "202612192203"

    $v2rayRulesDat_version = "202612192203"
    $url_geosite = "https://github.com/Loyalsoldier/v2ray-rules-dat/releases/download/202612192203/geosite.dat"
    $sha_geosite = "5432e15b638ea2a1166afe87ffe14deacec2ad221871a1a1aab2594da56bf28b"
    $url_geoip = "https://github.com/Loyalsoldier/v2ray-rules-dat/releases/download/202612192203/geoip.dat"
    $sha_geoip = "ccffaf79d3d76e0474ebdf5c9abc33cd6912f68a22898abddf32c8c063f0eeef"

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