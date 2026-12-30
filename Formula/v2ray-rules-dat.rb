class V2rayRulesDat < Formula
    desc "Enhanced V2Ray rules dat files"
    homepage "https://github.com/loyalsoldier/v2ray-rules-dat"
    license "GPL-3.0-only"
    version "202612300323"

    $v2rayRulesDat_version = "202612300323"
    $url_geosite = "https://github.com/Loyalsoldier/v2ray-rules-dat/releases/download/202612300323/geosite.dat"
    $sha_geosite = "24de91c4c32051e2f8425a6596b3575374b3afe5a1fd22379d394451d78c977e"
    $url_geoip = "https://github.com/Loyalsoldier/v2ray-rules-dat/releases/download/202612300323/geoip.dat"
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