# README-SECOND: living with this laptop

*Generated text: written by Claude (an AI) from the configuration in this repo, at
Brad's request, 2026-12-01. Read README-FIRST before this. If something here
disagrees with the machine, the machine is right; tell Brad.*

This is a NixOS laptop running the Hyprland desktop. Everything about how it behaves is
described in files in `~/dotfiles`, and the computer is rebuilt from those files. You
can't break it by clicking around, and if a change goes wrong, the previous version is
one reboot away.

## Logging in

The screen with the banner is the login picker. Pick `calbert`, type your password, and
leave the session on **Hyprland**. The desktop appears locked first; type your password
again.

## The keys that matter

Hold the **Super** key (the one with the logo) with another key.

| Key | What |
|---|---|
| **Super + Return** | **The prompt**: tell the computer what to do in plain English (see below). Press again to drop back to the normal desktop; again to bring it back |
| Super + / | Cheat sheet of every key on this machine |
| Super + Q | A terminal |
| Super + R | Launch any app by typing its name |
| Super + B | Firefox |
| Super + E | File manager |
| Super + A | Claude Code in a terminal |
| Super + C | Close the window you're looking at |
| Super + F | Make a window fullscreen, and back |
| Super + 1 … 0 | Go to workspace 1–10 (each is its own screen of windows) |
| Super + Shift + 1 … 0 | Move the window you're looking at to that workspace |
| Super + L | Lock the screen |
| Super + Esc | Power menu: log out, reboot, shut down |
| F12 | Dictation: press, speak, press again; the words are typed where your cursor is |
| F9 | Screenshot of a region you draw; it's on the clipboard |
| F10 | Clipboard history |
| Super + D | Dashboard (clock, battery, controls) |

Volume, brightness and the mute keys on the keyboard do what they say.

## The prompt

**Super + Return** opens a window that takes requests in English and does them:

- "open firefox", "put spotify on workspace 3", "pause the music", "set volume to 30",
  "screenshot this window", "night mode", "lock the screen".
- Several things at once: "mute and turn on do not disturb".
- "undo" (or Ctrl-Z) reverses the last thing it did, where that's possible.
- Anything it won't do (shut down, delete, install) it says so instead of guessing.

The model that understands you runs on this laptop; nothing you say to it leaves the
machine. It takes about two seconds per request. The first request after turning on
may take a minute while the model loads.

If it answers "no pooter daemon is running": open a terminal (Super + Q) and run
`systemctl --user restart pooter`, or log out and in.

It is new and does a limited set of things well. When it gets something wrong, that's
useful to know: tell Brad what you said and what it did. Everything it does is written
to `~/.local/state/pooter/log.jsonl`.

## Updating the computer

Brad improves this setup over time, and you get the improvements by running, in a
terminal:

```fish
cd ~/dotfiles
git pull
nos
```

`nos` rebuilds the whole system from the files and switches to it; it prints what
changed. It needs your password. The first run after a long gap can download a lot.

If a rebuild fails, nothing changed; the computer keeps running as before. Send Brad the
last screen of output.

## If the desktop won't start

Reboot. In the first menu (the boot menu, shown for a few seconds), pick the entry
below the top one: that's the previous version of the system, exactly as it was before
the last update. From there, tell Brad.

If the screen is just black or stuck: hold the power button until it turns off.

## Making your own changes

See `CONTRIBUTING.md` in `~/dotfiles`: edit, test with `nos`, send Brad a pull request.
Coding agents (Claude Code, Codex) know the rules too: they read `AGENTS.md` in the repo.

## Telling the agents about you

`~/AGENTS.md` is yours: how you like to work, what you're building, what they must
never do. Claude Code and Codex both read it for every project. It starts with sensible
defaults and blanks to fill in; edit it any time.

## Two accounts

Yours is `calbert`. The other, `blewf`, is Brad's helper account for fixing things in
person; you can ignore it.
