---
title: Time and console
slug: api/sys
section: api
order: 6
description: The sys functions give the game its clock, the fixed step, the frame count and the measured frame rate, and write to the console under the Game preview.
namespace: sys
---

# sys · Time, frames and the console

What the game cannot get from drawing or input: the clock, and a way to say something. Everything printed lands in the **console** under the Game preview in the editor, never on the screen.

## Time

The game runs `_update` at a fixed 60 steps per second (see the [game loop](/learn/concepts/game-loop)), so `dt` is the same number every step. Speeds are written per step, not scaled by it; `dt` tells you how long a step is, for a clock or a timer, and `frame` and `time` count for anything that must stay in step with the game.

{{api:sys.dt}}

{{api:sys.frame}}

{{api:sys.time}}

{{api:sys.fps}}

## The console

`print` is the same function as `log`. `warn` and `error` only tint the line, orange or red: neither stops the game. Lua's own global `error(...)`, like any bug, does stop it, and its message shows here too.

![The console column of the editor, with a print, a warning and an error line under the running game](../../api/img/sys-console.png "The console under the Game preview after one print, one warn and one error: the print's three values are joined with tabs, the other two were each built into one string with `..`, and only the tint and the edge at the left tell the three apart: none for the print, orange and dotted for the warning, red and solid for the error.")

{{api:sys.log}}

{{api:sys.warn}}

{{api:sys.error}}

> [!TIP]
> Print freely while building, and take the prints out when it works: they cost nothing on screen, but a console that scrolls is a console nobody reads.
