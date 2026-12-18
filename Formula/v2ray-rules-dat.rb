class V2rayRulesDat < Formula
    desc "Enhanced V2Ray rules dat files"
    homepage "https://github.com/loyalsoldier/v2ray-rules-dat"
    license "GPL-3.0-only"
    version "202612172205"

    $v2rayRulesDat_version = "202612172205"
    $url_geosite = "https://github.com/Loyalsoldier/v2ray-rules-dat/releases/download/202612172205/geosite.dat"
    $sha_geosite = "3074cfdfdfd12cde82245f4de14cc1ffc12cdec8e677e056a7f3aa33c12daabe"
    $url_geoip = "https://github.com/Loyalsoldier/v2ray-rules-dat/releases/download/202612172205/geoip.dat"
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