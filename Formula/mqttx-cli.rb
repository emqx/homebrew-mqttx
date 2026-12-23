class MqttxCli < Formula
  desc "MQTT 5.0 and MQTT X CLI client"
  homepage "https://mqttx.app"
  license "Apache-2.0"

  depends_on :macos

  if Hardware::CPU.arm?
    url "https://github.com/emqx/MQTTX/releases/download/v1.14.1/mqttx-cli-macos-arm64.tar.gz"
    sha256 "8c052bf54aa0e4c38664c3222c41de53b2008fe28f079eed8ebba271c3fdba66"
  else
    url "https://github.com/emqx/MQTTX/releases/download/v1.14.1/mqttx-cli-macos-x64.tar.gz"
    sha256 "609fdc63f9165e0ead57d1146966c9a82dbb65fca3935404320985a050a99068"
  end

  def install
    bin.install "mqttx"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/mqttx --version")
    assert_equal [Hardware::CPU.arch], (bin/"mqttx").archs
  end
end
