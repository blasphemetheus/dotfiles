# How I want coding agents to work with me

<!-- This file is yours. Claude Code reads it as ~/.claude/CLAUDE.md and Codex as
     ~/.codex/AGENTS.md (both are links to this one file), so whatever you write here
     applies to every project on this machine. It was seeded once from a template in
     ~/dotfiles/templates (generated text, 2026-12-01); edits here are never
     overwritten. Delete anything that isn't true for you. -->

## About me

<!-- Fill in. Agents work better when they know who they're talking to. -->
- Name: Cole
- I'm learning to program by building things, not from a course. Explain what you do
  and why, briefly, as you go.
- What I'm working on: <!-- e.g. video editing automation, "starhound", … -->
- Tools I already know: <!-- Premiere, … -->

## How I like to work

- **One step at a time.** Propose the next step, say why, show the exact command or
  change, then wait. Don't run ahead and do five things.
- **Show me the command before you run it**, with a one-line explanation of what it
  does. Same for anything that changes files outside the project.
- When something fails, explain the error in plain words first, then the fix.
- Plain English over jargon. If a term is unavoidable, say what it means once.
- Ask when you're unsure what I meant. Don't guess at big decisions.
- <!-- Anything else: how terse/verbose, whether to use emoji, when to ask vs. act -->

## This machine

- NixOS with Hyprland, managed from `~/dotfiles` (see `~/dotfiles/CONTRIBUTING.md`
  and its `AGENTS.md` before touching it). Rebuilding (`nos`) changes the running
  system: ask me before doing that.
- Installing software: prefer a per-project environment (`devenv` / `nix develop` /
  `direnv`) or a one-off `nix shell nixpkgs#<pkg>` over system-wide changes.
- New projects go in `~/projects/<name>`, with git initialized and a README.
- Shell is fish; `~/.config/fish/secrets.fish` holds keys and is not in git.

## Never

- Never run destructive commands (`rm -rf`, `git push --force`, anything with `sudo`)
  without showing me first and getting a yes.
- Never put secrets (API keys, passwords, tokens) in code or in git.
- Never commit or push on my behalf unless I asked for exactly that.

## Projects

<!-- One line per project as you start them: what it is, where it lives, how to run it.
     Agents use this to orient themselves. -->
-
