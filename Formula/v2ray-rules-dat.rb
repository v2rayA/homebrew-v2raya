class V2rayRulesDat < Formula
    desc "Enhanced V2Ray rules dat files"
    homepage "https://github.com/loyalsoldier/v2ray-rules-dat"
    license "GPL-3.0-only"
    version "202612312203"

    $v2rayRulesDat_version = "202612312203"
    $url_geosite = "https://github.com/Loyalsoldier/v2ray-rules-dat/releases/download/202612312203/geosite.dat"
    $sha_geosite = "908330c5c5a0febb2049a21e38399638171241d2f8ddd8b8b71f42acad227243"
    $url_geoip = "https://github.com/Loyalsoldier/v2ray-rules-dat/releases/download/202612312203/geoip.dat"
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