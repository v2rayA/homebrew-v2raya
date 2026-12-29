class V2rayRulesDat < Formula
    desc "Enhanced V2Ray rules dat files"
    homepage "https://github.com/loyalsoldier/v2ray-rules-dat"
    license "GPL-3.0-only"
    version "202612290344"

    $v2rayRulesDat_version = "202612290344"
    $url_geosite = "https://github.com/Loyalsoldier/v2ray-rules-dat/releases/download/202612290344/geosite.dat"
    $sha_geosite = "ec84273c9e8512618f0d0afd3b582034b35748b64d903990ba48eb7e9af694dd"
    $url_geoip = "https://github.com/Loyalsoldier/v2ray-rules-dat/releases/download/202612290344/geoip.dat"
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