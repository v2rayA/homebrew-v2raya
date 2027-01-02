class V2rayRulesDat < Formula
    desc "Enhanced V2Ray rules dat files"
    homepage "https://github.com/loyalsoldier/v2ray-rules-dat"
    license "GPL-3.0-only"
    version "202701012203"

    $v2rayRulesDat_version = "202701012203"
    $url_geosite = "https://github.com/Loyalsoldier/v2ray-rules-dat/releases/download/202701012203/geosite.dat"
    $sha_geosite = "6f3a7d722ac6f4f4b61acc68184cde8c098566f9c9928f20dfd4e36414f4ab33"
    $url_geoip = "https://github.com/Loyalsoldier/v2ray-rules-dat/releases/download/202701012203/geoip.dat"
    $sha_geoip = "3886f20a9b8bc0f3e0eddac56b400f6d2a8ea1b31a2537d59e9872ae7826070d"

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