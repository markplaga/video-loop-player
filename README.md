# video-loop-player

Plays an mp4 forward, then backward, forever, with no pause at either turnaround.

```
./pingpong.py clip.mp4              # builds clip_pingpong.mp4, then loops it (mpv or ffplay)
./pingpong.py clip.mp4 -o out.mp4   # build only; loop out.mp4 in any player
```

The output is the clip followed by its reverse without the duplicated turnaround
frames, so looping it is seamless. Audio is dropped. Needs `ffmpeg` (and `mpv` or
`ffplay` to play). Reversal buffers the whole clip in memory, so use short clips.

## On iPhone (web app)

`index.html` is a self-contained page that does the same thing in the browser
(ffmpeg.wasm, vendored under `lib/`, no CDN or server-side processing). Host the
repo as static files over HTTPS (e.g. GitHub Pages: Settings → Pages → deploy from
branch), open the URL in Safari, tap **Choose video**, pick a clip from Photos/Files.
Share → **Add to Home Screen** to keep it as an app. Conversion happens on the phone
(first load downloads ~30 MB), so use short clips.

## Updating the web app

Use `sh tools/bump-version.sh 1.0.1 "Release notes"` after making a change,
then run `python3 tools/release.py --check`. Commit the generated release files
and changed assets together. Keep previous library bytes available under
versioned paths if a future release replaces the vendored conversion core.

The first migration activates when existing Ping-Pong Loop windows close. For
subsequent releases, look for Check for updates on the file selection screen.
Finish any conversion, save or close its result, and close the other app windows
before applying the update. The conversion core is large and loads upon first use
per release. Run one conversion online before using that release offline.

For rollback, generate a new release from reviewed, working source and keep
previous caches while existing windows might still use them.
