class V2rayRulesDat < Formula
    desc "Enhanced V2Ray rules dat files"
    homepage "https://github.com/loyalsoldier/v2ray-rules-dat"
    license "GPL-3.0-only"
    version "202612082203"

    $v2rayRulesDat_version = "202612082203"
    $url_geosite = "https://github.com/Loyalsoldier/v2ray-rules-dat/releases/download/202612082203/geosite.dat"
    $sha_geosite = "7f441a0edfc9cf126049973176781ca34ca545658dc7b937d6663bbb155e11e9"
    $url_geoip = "https://github.com/Loyalsoldier/v2ray-rules-dat/releases/download/202612082203/geoip.dat"
    $sha_geoip = "00e3003d790c8e28cc5a177d296226dc0f630c296382abd00e6222064ecdc5a0"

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