class V2rayRulesDat < Formula
    desc "Enhanced V2Ray rules dat files"
    homepage "https://github.com/loyalsoldier/v2ray-rules-dat"
    license "GPL-3.0-only"
    version "202612281612"

    $v2rayRulesDat_version = "202612281612"
    $url_geosite = "https://github.com/Loyalsoldier/v2ray-rules-dat/releases/download/202612281612/geosite.dat"
    $sha_geosite = "400682ef3f25b6ef6a5881e205409284f79ebd990436d3ebe97d40666e9f824c"
    $url_geoip = "https://github.com/Loyalsoldier/v2ray-rules-dat/releases/download/202612281612/geoip.dat"
    $sha_geoip = "ee2eef2e340ee28729eb2a81929e20fc4662a98151f893f1a04bf4b275606ffc"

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