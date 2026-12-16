# Ventricle

Turns any voice, guitar or bass into screamed and growled metal vocals.

<img src="docs/ventricle.png" width="318" alt="Ventricle, a road-worn arterial red stompbox with paint chipped to bare aluminium at the edges, Strain, Growl, Rasp, Vowel, Cup and Level knobs in cream blackletter, a scuffed Ventricle wordmark, a red LED, a chrome hex footswitch, a small Blend knob in the corner and the version stamped into a bare-metal patch">

A VST3 and CLAP plugin for macOS and Windows. Sing, shout or talk into
it and it cracks, growls and rasps the way a screamer's throat does, so
you can get a heavy vocal without wrecking your voice. It's built for a
mic first; guitar and bass get their own mode later.

## How it works

1. It listens to how hard you're pushing. Below the point Strain sets
   the voice stays clean; past it, it cracks, and the harder you push
   the more it breaks.
2. Growl flips every other cycle of your voice upside down, the way
   false vocal cords vibrate at half the pitch, and wobbles each cycle a
   little so it sounds like a throat rather than a fuzz box.
3. Rasp adds breath noise that follows your voice's loudness and pulse.
4. The result is driven into an uneven, tube-like clipper, harder as
   the voice cracks.
5. Two moving resonances push it toward OH, AH or EH, and Cup adds the
   bass, honk and muffle of a mic cupped in the hand.

Everything runs one sample at a time, with no added latency.

## Controls

| Control | Range | What it does |
|---|---|---|
| Strain | 0–100% | How hard you have to push before the voice cracks |
| Growl | 0–100% | Subharmonics under the note, from a rough edge to a low growl |
| Rasp | 0–100% | Breath noise, for the hoarse hardcore yell |
| Vowel | OH, AH, EH | The vowel the scream opens into |
| Cup | 0–100% | The boxy honk of a mic cupped in the hand |
| Level | -24 to +12 dB | Output level |
| Stomp | On / Off | The footswitch. Off fades the effect out and passes the input untouched |

Drag a knob up or down (hold Shift for fine moves), scroll, or use the
arrow keys. Double-click a knob to reset it.

## Tips

<!-- A few settings for particular sounds. -->

## Installing

On macOS, with [Homebrew](https://brew.sh):

```sh
brew install --cask starzonmyarmz/tap/ventricle
```

The cask installs the VST3 and CLAP plugins and clears the quarantine
flag, so macOS lets your DAW load them. If you installed Ventricle from
the zip before, delete `Ventricle.vst3` and `Ventricle.clap` from
`~/Library/Audio/Plug-Ins` first: Homebrew won't install over them.

To install all of my plugins at once, trust the tap first, so Homebrew
can load each plugin's cask:

```sh
brew trust --tap starzonmyarmz/tap
brew install --cask starzonmyarmz/tap/audio-plugins
```

On Windows, or without Homebrew, download the zip from
[Releases](https://github.com/starzonmyarmz/ventricle/releases/latest)
and follow `INSTALL.txt` inside it. The plugin isn't signed or
notarized, so macOS may need `xattr -dr com.apple.quarantine` on it
first; `INSTALL.txt` has the exact command.

## Built with

- [nice-plug](https://codeberg.org/RustAudio/nice-plug), pinned to
  [a fork](https://github.com/starzonmyarmz/nice-plug/tree/patina) that
  adds `ActivateContext::gui_context()`.
- Started from
  [project-kit](https://github.com/starzonmyarmz/project-kit).
