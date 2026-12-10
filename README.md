![Beatbox Looper](docs/banner.png)

# Beatbox Looper

A free, RC-505-style live looper for beatboxers on Mac. Five loop tracks, input and track effects, memories for your routines, and 164 lessons, all played from the Mac keyboard.

**[Download the latest version](../../releases/latest)** · **[Full manual (PDF)](manual.pdf)**

![Recording two loops](docs/demo.gif)

## What you need

- A Mac with Apple silicon (M1 or newer), macOS 14 Sonoma or later
- **Wired** earphones (Bluetooth has too much delay for looping)
- A mic: the earphone mic or the Mac's built-in mic works; a USB mic sounds best

## Install

1. Download the `.zip` from [Releases](../../releases/latest), unzip it, and drag the app into **Applications**.
2. The app isn't signed with a paid Apple developer account, so macOS will warn you the first time. **Control-click the app → Open → Open.**
   If there's no Open button: try to open it once, then go to **System Settings → Privacy & Security**, scroll down, and press **Open Anyway**.
3. Allow microphone access.

Everything stays on your Mac: no account, nothing collected. The only time it goes online is a quick check here for a newer version when it opens (switch it off in **Setup and keys**).

## Updating

When a new version is out, the app shows a green banner. Press **Download**, quit the app, and replace it in Applications with the new one. Your loops, memories and settings stay.

## Uninstall

Download [`Uninstall.command`](Uninstall.command) (also attached to each release), then Control-click it → Open. It quits the app, asks whether to keep your loops and memories, and moves everything to the Trash.

By hand: drag the app to the Trash, and delete `~/Library/Application Support/LoopStation` (your loops, memories and settings).

## First-time setup (10 minutes)

Open the **Setup and keys** tab and follow the checklist:

1. Wired earphones in, Mac volume about half (then leave it), press **Restart**.
2. **Calibrate**: hold an earbud against the mic and press it. This makes loops land on the beat.
3. **Set gain** (Voice and mic tab): beatbox your loudest sounds for 5 s.
4. **Learn earbud leak**: earbuds in, stay silent. Stops the click and your loops leaking into new recordings.
5. **Learn room noise**: stay silent for 2 s. Keeps room hiss out of the silences.

Press **?** and click anything in the app to see what it does and what the RC-505 calls it.

## Keys

| Key | What it does |
|---|---|
| `1`-`5` | REC/PLAY track 1-5 (empty: record; recording: close the loop; playing: overdub) |
| `Q W E R T` | STOP (hold about 1.2 s = clear; UNDO brings it back) |
| `A S D F G` | UNDO / REDO the last layer |
| `Space` | ALL START / STOP (hold 2 s = clear all) |
| `Z X C V` | Input FX A-D on/off (Shift = bank A-D) |
| `B N M ,` | Track FX A-D on/off (Shift = bank A-D) |
| `Shift` + `1`-`5` | That track's FX button on/off |
| `\` / `Shift` + `\` | Next / previous scene (both effect sides' banks) |
| `[ ]` / `- =` | Input / track FX knob of the selected effect (Shift = bigger steps) |
| `Tab` (hold) | Trackpad knob: slide one finger, left edge lowest, right edge highest |
| `I` | Mic In mute (effects keep ringing) |
| `6 7 8 9 0 Y U O P H J L ; ' .` | Your ASSIGN keys (each does a job you choose) |
| `K` | Click on/off |
| `` ` `` | Tap tempo (hold = previous tempo back) |
| `?` | Explain mode |

## Screenshots

**Play:** five tracks, input FX (recorded into your loops) and track FX (live on the loops).
![Play screen](docs/play.png)

**Effects:** 51 of them, with RC-505-style knobs, so settings from tutorials can be typed straight in. Input FX shape your sound before it's recorded; the track-only ones (Beat Scatter, Beat Repeat, Beat Shift, Vinyl Flick) play live on your loops.
![All the effects](docs/effects.png)

**Explain mode:** press `?` and click anything to see what it does and what the RC-505 calls it.
![Explain mode](docs/explain.png)

**Voice and mic:** set up your mic once, then shape your sound: noise gate, EQ, compressor, de-esser, presets.
![Voice and mic](docs/voice.png)

**Learn:** 164 lessons in 12 paths, from your first loop to trap, dubstep and drum & bass drops, delay bass and vocoder choirs, plus a hands-on course on all 51 effects (knob by knob, on a practice beat you record once), with a Continue button, "Effects by job" and built-in effect presets. Each lesson sets the app up for you.
![Lessons](docs/learn.png)

A [47-second tour](docs/tour.mp4) of the app.

## Feedback

This is an early version. If you've used an RC-505 or another looper, tell me what feels different from the hardware, anything that sounds wrong (timing, clicks, noise), and what you'd want next: open an [issue](../../issues).

---

<sub>BOSS, RC-505 and Loop Station are trademarks of Roland Corporation. This app isn't made by, affiliated with or endorsed by Roland or BOSS; the names are used only to describe how its controls compare. Tutorial creators named in the lessons are credited and linked; they haven't endorsed this app.</sub>
