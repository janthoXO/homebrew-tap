cask "poe2-mac-controller" do
  version "0.1.5"
  sha256 :no_check

  url "https://github.com/Hoipang/poe2-mac-controller/releases/download/v#{version}/PoE2-Mac-Controller-#{version}.dmg"
  name "PoE2 Mac Controller"
  desc "Native controller support for Path of Exile 2 on macOS"
  homepage "https://github.com/Hoipang/poe2-mac-controller"

  depends_on arch: :arm64
  depends_on macos: ">= :ventura"

  app "PoE2 Mac Controller.app"

  postflight do
    system_command "#{appdir}/PoE2 Mac Controller.app/Contents/MacOS/PoE2 Mac Controller",
                   args: ["--install"]
  end

  uninstall_preflight do
    system_command "#{appdir}/PoE2 Mac Controller.app/Contents/MacOS/PoE2 Mac Controller",
                   args: ["--uninstall"]
  end
end
