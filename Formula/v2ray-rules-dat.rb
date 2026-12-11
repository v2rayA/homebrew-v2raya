class V2rayRulesDat < Formula
    desc "Enhanced V2Ray rules dat files"
    homepage "https://github.com/loyalsoldier/v2ray-rules-dat"
    license "GPL-3.0-only"
    version "202612102204"

    $v2rayRulesDat_version = "202612102204"
    $url_geosite = "https://github.com/Loyalsoldier/v2ray-rules-dat/releases/download/202612102204/geosite.dat"
    $sha_geosite = "47af8437698219b249a615e2397a812b7845200a163a24ed866abd6fc264b155"
    $url_geoip = "https://github.com/Loyalsoldier/v2ray-rules-dat/releases/download/202612102204/geoip.dat"
    $sha_geoip = "ac3e7bb90566c300e97c7f24028636391726958ee0d566410d7db27310517f68"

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