class MqttxCli < Formula
  desc "MQTT 5.0 and MQTT X CLI client"
  homepage "https://mqttx.app"
  license "Apache-2.0"

  depends_on :macos

  if Hardware::CPU.arm?
    url "https://github.com/emqx/MQTTX/releases/download/v1.14.0/mqttx-cli-macos-arm64.tar.gz"
    sha256 "b4dce61aa7919507f210a00b0cc8187a191c3a3c6ef42d213de46b1cd124381d"
  else
    url "https://github.com/emqx/MQTTX/releases/download/v1.14.0/mqttx-cli-macos-x64.tar.gz"
    sha256 "fff3c0f1d49eab5f3e1bd7c3a27f6d449df0c042c1e24d20dc6b3197109bf2d9"
  end

  def install
    bin.install "mqttx"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/mqttx --version")
    assert_equal [Hardware::CPU.arch], (bin/"mqttx").archs
  end
end
