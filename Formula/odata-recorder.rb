# odata-recorder.rb — Vorlage der Homebrew-Formel (SPEC-218 Nr. 5 e). Tag und vier Digests setzt
# tools/harness/homebrew-formel-fuellen.sh aus SHA256SUMS des Release; diese Vorlage bleibt unverändert.
# Die Version steht in `version`: aus dem Namen der Assets (`...-arm64`) läse Homebrew `64`, und der Test unten bliebe rot.
class OdataRecorder < Formula
  desc "Recorder, replay and mock server for OData V4 services"
  homepage "https://github.com/pt9912/odata-recorder"
  license "MIT"
  version "1.0.0"

  on_macos do
    on_arm do
      url "https://github.com/pt9912/odata-recorder/releases/download/v1.0.0/odata-recorder-darwin-arm64"
      sha256 "06a01fcbd4800d8b27a63eab8a6d771ba76a9226c1a1bc663675ca677c0b96d9"
    end
    on_intel do
      url "https://github.com/pt9912/odata-recorder/releases/download/v1.0.0/odata-recorder-darwin-amd64"
      sha256 "d7d60334cb68f01f3a2e67fa851a09f8cb55599877c353611bea4afd99372195"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/pt9912/odata-recorder/releases/download/v1.0.0/odata-recorder-linux-arm64"
      sha256 "f7ff083775f31278e9cb1af03b64b7f3758de86c9644a5d8c256e736cd681296"
    end
    on_intel do
      url "https://github.com/pt9912/odata-recorder/releases/download/v1.0.0/odata-recorder-linux-amd64"
      sha256 "8a5812c275c54517dfb63c68262fe60799032e0341799d8b17ca9c2901645fa7"
    end
  end

  def install
    bin.install Dir["odata-recorder-*"].first => "odata-recorder"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/odata-recorder version")
  end
end
