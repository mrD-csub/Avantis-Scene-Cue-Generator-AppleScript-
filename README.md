# Avantis-Scene-Cue-Generator-AppleScript

An AppleScript for QLab 5 that builds a cue list of Network cues, one per Allen & Heath Avantis scene. Firing a cue recalls its scene on the console over MIDI (Bank Select followed by Program Change).

## What it does

1. Asks how many scene cues to create (1 to 500, default 128).
2. Creates a new cue list in the front QLab workspace named **Avantis Scenes**.
3. Adds one Network cue per scene, named `Avantis Scene 1`, `Avantis Scene 2`, and so on.
4. Fills each cue with a hex MIDI string: Bank Select, then Program Change.
5. Shows a dialog saying how many cues it created.

Avantis groups scenes into banks of 128, so the script works out the bank and program numbers for you:

| Scene | Bank | Program |
| --- | --- | --- |
| 1–128 | 0 | 0–127 |
| 129–256 | 1 | 0–127 |
| 257–384 | 2 | 0–127 |
| 385–500 | 3 | 0–115 |

With the default base channel of 12, scene 1 sends `BB 00 00 CB 00`, and scene 129 sends `BB 00 01 CB 00`.

## Requirements

- QLab 5 with a workspace open.
- A Network patch named **Avantis**, set to **Hex** in QLab Settings > Network, pointed at the console's MIDI over TCP/IP connection.
- The Avantis MIDI base channel set to match the script (12 by default).

## Settings

Change these properties at the top of the script to suit your show:

| Property | Default | Meaning |
| --- | --- | --- |
| `cuePrefix` | `"Avantis Scene "` | Text in front of the scene number in each cue name |
| `patchName` | `"Avantis"` | QLab Network patch the cues use |
| `listName` | `"Avantis Scenes"` | Name of the new cue list |
| `baseChannel` | `12` | Avantis MIDI base channel (1–12) |
| `maxScenes` | `500` | Largest number of cues the dialog will accept |

## Usage

Open `Avantis Scene Cue Generator.applescript` in Script Editor, or add it to a QLab Script cue, and run it with your workspace in front.
