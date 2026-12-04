class V2rayRulesDat < Formula
    desc "Enhanced V2Ray rules dat files"
    homepage "https://github.com/loyalsoldier/v2ray-rules-dat"
    license "GPL-3.0-only"
    version "202612032204"

    $v2rayRulesDat_version = "202612032204"
    $url_geosite = "https://github.com/Loyalsoldier/v2ray-rules-dat/releases/download/202612032204/geosite.dat"
    $sha_geosite = "588e797a3ea26dabfe6f3795a06c53568746297a89528534b53214f7b89bfece"
    $url_geoip = "https://github.com/Loyalsoldier/v2ray-rules-dat/releases/download/202612032204/geoip.dat"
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