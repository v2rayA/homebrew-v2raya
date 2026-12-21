class V2rayRulesDat < Formula
    desc "Enhanced V2Ray rules dat files"
    homepage "https://github.com/loyalsoldier/v2ray-rules-dat"
    license "GPL-3.0-only"
    version "202612202206"

    $v2rayRulesDat_version = "202612202206"
    $url_geosite = "https://github.com/Loyalsoldier/v2ray-rules-dat/releases/download/202612202206/geosite.dat"
    $sha_geosite = "31d02d843e26c8d2cd99ddd914211b1c78bf70ebfac88ff77d27134ac8685602"
    $url_geoip = "https://github.com/Loyalsoldier/v2ray-rules-dat/releases/download/202612202206/geoip.dat"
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