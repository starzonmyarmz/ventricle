cask "ventricle" do
  version "@VERSION@"
  sha256 "@SHA256:ventricle-@VERSION@.zip@"

  url "https://github.com/starzonmyarmz/ventricle/releases/download/v#{version}/ventricle-#{version}.zip"
  name "Ventricle"
  desc "Turns any voice, guitar or bass into screamed and growled metal vocals."
  homepage "https://github.com/starzonmyarmz/ventricle"

  vst3_plugin "macOS/Ventricle.vst3"
  artifact "macOS/Ventricle.clap", target: "~/Library/Audio/Plug-Ins/CLAP/Ventricle.clap"

  preflight_steps do
    run "/usr/bin/xattr", args: ["-dr", "com.apple.quarantine", "{{staged_path}}"]
  end
end
