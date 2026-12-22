class V2rayRulesDat < Formula
    desc "Enhanced V2Ray rules dat files"
    homepage "https://github.com/loyalsoldier/v2ray-rules-dat"
    license "GPL-3.0-only"
    version "202612212203"

    $v2rayRulesDat_version = "202612212203"
    $url_geosite = "https://github.com/Loyalsoldier/v2ray-rules-dat/releases/download/202612212203/geosite.dat"
    $sha_geosite = "a5cb3b92ad037a8dd2c7e92e6e73ee108113df53a31ef40dd1fbe4dacb84c376"
    $url_geoip = "https://github.com/Loyalsoldier/v2ray-rules-dat/releases/download/202612212203/geoip.dat"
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