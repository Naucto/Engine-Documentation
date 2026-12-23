---
title: CODE
slug: editors/code
section: editors
order: 2
description: The CODE tab is where you write the Lua of your game, with the running game and its console beside the editor and this documentation one key away.
---

# CODE

The CODE tab is where you write the Lua of your game. The editor takes the middle of the screen, the running game and its console take the column at the right, and this documentation opens in Help, with <kbd>F1</kbd>. This page describes the three; what the Lua itself has to look like is in [game loop](/learn/concepts/game-loop).

![The CODE tab](img/code.png "The CODE tab of a new game after one ▶: the tab strip and the editor in the middle, the running screen at the top right with the transport under it, and the Console showing the game's greeting.")

## Try it

Change `rings` or `width` in the example below. With the **Auto** switch on, the game starts again once you stop typing, and the line under its screen says how many rings it drew. Reset puts the example back as this page wrote it.

{{try:rings}}

## The editor

The editor is set up for Lua. Brackets and quotes close themselves, the matching bracket lights up, every other occurrence of the selected word is highlighted, and <kbd>Tab</kbd> indents by **two spaces**. To leave the editor from the keyboard, press <kbd>Esc</kbd>, then <kbd>Tab</kbd> or <kbd>Shift</kbd>+<kbd>Tab</kbd>. The status bar at the foot reads `LN 12 · COL 4`, then `SPACES 2`.

Typing the name of an API function offers completions; resting the pointer on one shows its card; inside its parentheses, a signature help names the argument you are on. That help also knows the **functions your own tabs declare**, whichever tab they are written in.

![Signature help while typing a call](img/code-signature.png "The signature help of gfx.draw_sprite: each argument with its type and one line on what it is for, and the one being written, x, picked out in gold.")

The right end of the status bar says where your work stands: **Synced** when the server has everything, `Unsaved changes` while an edit is waiting, `Syncing` while it goes, `Not saved` when a write was refused. Saving is automatic; naming a version of the game is done in [GAME](/learn/editors/game).

### Find and replace

The magnifier in the tab strip, or <kbd>Ctrl/⌘</kbd>+<kbd>F</kbd>, opens the Find bar under the editor. It has `Match case`, `Regexp` and `Whole word`, arrows for the previous and next match, and a button that selects every match at once. <kbd>Ctrl/⌘</kbd>+<kbd>G</kbd> and <kbd>Shift</kbd>+<kbd>Ctrl/⌘</kbd>+<kbd>G</kbd> walk the matches without leaving the editor. The chevron at the left unfolds a `Replace with` field with **Replace this one** and Replace every one. <kbd>Esc</kbd> closes the bar.

![The Find bar with Replace unfolded](img/code-find.png "Find with Regexp on and Replace unfolded: the matches, the arrows, Select every match, and the Replace with field.")

## Errors

When the game throws, the failing line is **underlined and tinted**, with a mark in the gutter and the message on hover. The status bar shows `1 error`, and the Console tab of the column carries a badge with the count. Fix the line: with the Auto switch of the console column on, as it is by default, the game reruns by itself once the line is fixed, and there is nothing to press.

![A runtime error in the editor](img/code-error.png "A runtime error on line 3 of main: the line is tinted, with a mark in its gutter; the status bar reads 1 ERROR; the Console tab carries the badge and shows, tinted red, the message that names the tab and the line, then Game halted.")

## Tabs

![The tab strip](img/code-tabs.png "The tab strip of a game with three tabs, 1 main, 2 player and 3 enemies, numbered in the order they run; the + and the magnifier are at the right end.")

A game holds as many tabs as it needs. Every launch runs each tab once, **in the order of the strip**, and only then calls `_init`. Drag a tab to change that order; the number beside its name is its rank. There is no way to ask for a tab from code: it has already run by the time the tabs after it start, so a tab that needs something at the moment it runs, rather than later from inside `_init`, wants the tab that provides it earlier in the strip.

Tabs share through globals. A function or a variable declared at the top level of one tab is there for every tab after it, and for `_init`, `_update` and `_draw` wherever they are written:

``` lua
-- tab 1, "helpers"
function clamp(v, lo, hi)
  if v < lo then return lo end
  if v > hi then return hi end
  return v
end

-- tab 2, "main"
local x, dx = 40, 1

function _update()
  x = clamp(x + dx, 0, 320)
end
```

The `+` opens the **New tab** dialog: a name of up to 24 characters that holds no colon and is not the name of a Lua library (`math`, `string`, `table` and so on) nor of another tab, and a colour from the palette for the tab. Double-click a tab, or click its pencil, to rename or recolour it. Its trash, which every tab but the last one left carries, removes it after a confirmation: the tab and its code go, for everyone in the session, and that cannot be undone.

## Every launch starts clean

The globals go, the palette and the camera come back to what the editors show, the sound stops, and a tile written with [[map.set]] is forgotten. Nothing a running game changes is written back to the project: [[map.set]] and [[gfx.set_color]] last as long as the run.

## The console column

![The console column](img/code-console.png "The console column before the first run: an idle screen under its Play mark, the transport under it with Play, Restart, Step, the Auto switch, the Controls gear and Fullscreen, and the Console saying the machine has nothing to say yet.")

The column at the right of CODE, headed Game preview, holds the **running game** at its own 320 × 180, scaled to the column. Opening the editor does not launch it; the Play mark over the idle screen does, and so does the transport under it: Play or Pause, Restart, Step (one `_update` and one `_draw`, pausing a running game first), then the Auto switch, the Controls gear and Fullscreen. Click the screen to give it the keyboard.

The **gear** opens Controls over the running game, the same panel as Settings › Controls: a card per connected gamepad, drawn with whatever is held on it lit in its player's colour, then the size and opacity of the on-screen pad. The badge of a card, `P1` to `P4`, opens Plays as, where choosing another player seats the pad there; a pad that held that seat takes the one left. With no pad the panel says so, and pressing any button on one makes it appear.

The **Auto** switch, on by default, reruns the game 400 ms after an edit while it runs, or after an error once you fix it, so the screen shows what you just typed; a paused game is reloaded with the new code and stays paused. Turn it off while a change spans several tabs, or while a netplay session is running, since a rerun ends it.

The pop-out button at the top of the column lifts the screen into [the floating viewer](/learn/editors/index#the-floating-viewer), a card that follows you across the other tabs; **Bring it back** docks it again. While the screen is hidden, because Help has taken its place or you are on a tab where the viewer is docked, the game is paused, and it resumes when the screen is back.

## Console and Perf

**Console** is what the game says. `print` and [[sys.log]] write a plain line, [[sys.warn]] one tinted orange with a dotted edge, [[sys.error]] and a runtime error one tinted red with a solid edge. When the game stops on an error, `Game halted` closes the list. Clear empties it.

The Console **stays on its last line** as new ones come in. Scroll up to read an earlier one and it holds still; scroll back down and it follows again.

**Perf** is seven readings: `FPS`, `CPU` as a percentage of the step's budget, `FRAME`, the count of steps that [[sys.frame]] returns, `STATE` of the runtime, `PLAYERS` as `n / max` in a netplay session and `—` outside one, `EDITORS`, the number of people editing the project right now, and `SYNC` with the server.

> [!TIP]
> Print positions and states rather than guessing at them: a `print` in `_update` writes sixty lines a second, so guard it with a condition or a frame count.

## Help

Help is this documentation, opened inside the editor. The **Help tab**, the square with a book halfway down the edge of the console column, opens and closes it. It is lit while Help is open, and the editor remembers whether it was.

<kbd>F1</kbd> opens Help on the card of the **symbol under the caret**: with the caret anywhere in `gfx.draw_sprite`, that function's card. Pressed again, it closes Help, unless the caret has moved to another function that has a card: Help then shows that one. While you play with the keyboard on the game's screen, <kbd>F1</kbd> goes to the game.

With Help open, <kbd>Ctrl/⌘</kbd>+<kbd>K</kbd> puts the caret in its search box, which lists the first ten hits as you type.

![The Help pane](img/code-reference-pane.png "The Help pane: the search box, then the tree of the documentation; a page or a card opens in the same place with a back arrow.")

From 1602 px wide Help sits **beside the console**, and the game keeps running.

![Help beside the console](img/code-reference-split.png "In a window 1602 px wide or more, Help opens between the code and the console column: its search box and the tree of the documentation, with the game screen and the Console still at the right, here before the first run.")

Narrower, it takes the console's place: its foot says `Game paused — close Help to resume`, and the Help tab or <kbd>F1</kbd> brings the console back.

![Help in the console's place](img/code-reference.png "Under 1602 px wide, Help takes the console's place, its tab lit on the edge, and the game is paused until you close it.")

A function card, in the pane or on a page that shows one, carries **Insert at cursor**, which types the call at the caret in the editor. With the editor out of view, the call goes to the clipboard instead.
