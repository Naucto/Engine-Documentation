---
title: ART
slug: editors/art
section: editors
order: 3
description: The ART tab is where you draw the sprites of your game on one or more sheets, set their flags and edit the palette they are drawn with.
---

# ART

The ART tab is where you draw the sprites of your game: characters, tiles, objects, everything a call to [[gfx.draw_sprite]] puts on screen. It is written for whoever holds the pen; the Lua side is one short section at the end.

![The ART tab](img/art.png "The ART tab of a new game: the sheet in the middle with the starter moon on sprites 1, 2, 17 and 18, the tools above it, and the SHEET, FLAGS and PALETTE panels at the right. The gold outline on the second cell is the region; Lock is off, and PREVIEW at the bottom right reads SPRITE 001.")

## The sheet

A new game has one sheet of **128 × 128 pixels**, cut into cells of 8 × 8. Each cell is a sprite, numbered from `0` left to right and top to bottom: sixteen per row, 256 in all. That number is what your code hands to [[gfx.draw_sprite]].

A sheet and a **tileset** are the same thing: the header here and the MAP tab, which stamps its tiles from a sheet, call it a tileset.

The canvas in the middle shows the whole sheet. The gold outline on it is the **region**: the cells you are working on, and what the FLAGS panel writes to. The header names the sheet (`Tileset #1`), then the region's size in cells when it is bigger than one, then its size in pixels; a narrow window cuts them short. PREVIEW, at the bottom right of the canvas, shows the region at its real size, and under it `SPRITE 001` is the number of the region's first cell.

At the bottom left, `X 000 Y 000 · COL 00` follows the pointer: the sheet pixel under it and the colour it holds.

### The SHEET panel

![The SHEET panel](img/art-sheet.png "The SHEET panel: the whole sheet in small, the region on it, a tab per sheet, and the + and gear of the strip.")

The small map of the sheet at the top of the right panel is where the region is chosen: **click a cell** on the SHEET map, or drag to frame several, 2 × 2 for a character that spans four. With the map focused, the arrow keys move the region one cell at a time and <kbd>Shift</kbd> + arrows resize it. A middle-button drag on the map scrolls the canvas to that spot.

The strip above the map has a tab per sheet, a `+` that adds one and a gear that opens the Sheet size dialog. Both are covered below.

## Looking at the sheet

The bar above the panel and the two toggles in the header set how the sheet is shown. None of them changes the drawing.

| Control | What it does                                                                                                                     |
| ------- | -------------------------------------------------------------------------------------------------------------------------------- |
| Grid    | On by default: the cell lines over the canvas                                                                                    |
| Crop    | Shows only the region, fitted to the panel, once the neighbours stop mattering                                                   |
| Onion   | Only while Crop is on: ghosts the cells one region's width to the left, so the previous frame of an animation shows under this one |
| Lock    | An option, off by default: on, a stroke stops at the region's edge instead of running onto the neighbouring cells. Hidden while Crop is on, there being nothing outside the region to reach. On a laptop-wide window Lock and Crop show their icon alone |
| Zoom    | `×1` to `×64` with the `−` and `+` buttons, the slider, or <kbd>Ctrl/⌘</kbd> + wheel; the `×N` readout fits the sheet to the panel again |

> [!TIP]
> The wheel on its own scrolls the canvas. Hold <kbd>Ctrl/⌘</kbd> to zoom.

## The tools

![The tools](img/art-tools.png "The tool group in the header: Pen, Fill, Line, Rect, Circle, Select, Pick and Move.")

Eight tools, each with a one-letter key. Pick a colour in the PALETTE panel, then draw on the canvas.

| Tool   | Key            | What it does                                                        |
| ------ | -------------- | ------------------------------------------------------------------- |
| Pen    | <kbd>P</kbd>   | Paints pixels; a drag draws a continuous stroke                     |
| Fill   | <kbd>F</kbd>   | Floods a patch of one colour                                        |
| Line   | <kbd>L</kbd>   | Drag from one end to the other                                      |
| Rect   | <kbd>R</kbd>   | Drag a rectangle outline                                            |
| Circle | <kbd>C</kbd>   | Drag an ellipse outline                                             |
| Select | <kbd>S</kbd>   | Drag a rectangle of pixels to transform, copy or move               |
| Pick   | <kbd>I</kbd>   | Takes the colour under the pointer as the current colour            |
| Move   | <kbd>M</kbd>   | Drags the selection; with nothing selected, the region while Lock or Crop is on, and the whole sheet otherwise |

Whatever the tool, the **right button paints colour 0**, which is how you erase: colour 0 is the transparent one when the sprite is drawn.

### From the keyboard

The canvas can be drawn on without a mouse. Press **Keyboard** in the header, the button with a small keyboard, or reach the canvas with <kbd>Tab</kbd>, and a cursor appears on it with a panel of its keys in a corner; the panel moves to another corner when the cursor goes under it.

- The arrows move the cursor a pixel at a time; <kbd>Shift</kbd> with an arrow jumps to the start of the next 8 × 8 tile.
- <kbd>Space</kbd> is the mouse button for the tool in hand: held while the cursor moves, the Pen draws a line, Rect draws its rectangle, Select drags its selection. The tool letters above still change the tool.
- **<kbd>T</kbd> opens the palette beside the cursor**: the arrows choose the colour, <kbd>Enter</kbd> keeps it and <kbd>Esc</kbd> puts back the one you had, with the cursor where you left it.
- <kbd>+</kbd> or <kbd>-</kbd> zooms, <kbd>K</kbd> hides or shows the panel, and <kbd>Esc</kbd> gives the focus back to the Keyboard button.

Each move of the cursor is read out by a screen reader, with the colour under it. A click on the canvas goes back to drawing with the mouse.

## Selection and clipboard

### Selection

With Select, drag a rectangle on the canvas. A transform bar appears at the top right of the canvas with four buttons: flip horizontally, flip vertically, rotate clockwise, rotate counter-clockwise. The same four are <kbd>Shift</kbd>+<kbd>H</kbd>, <kbd>Shift</kbd>+<kbd>V</kbd>, <kbd>]</kbd> and <kbd>[</kbd>. <kbd>Delete</kbd> or <kbd>Backspace</kbd> clears the selected pixels to colour 0.

![A selection on the player sprites and the transform bar](img/art-transform.png "With Select, a rectangle over the walk frames; the bar at the top right flips and turns it.")

### Clipboard

<kbd>Ctrl/⌘</kbd>+<kbd>C</kbd> copies the selection; with nothing selected it copies the **region** while Lock or Crop is on, and the whole sheet otherwise. <kbd>Ctrl/⌘</kbd>+<kbd>X</kbd> cuts, and needs a selection. <kbd>Ctrl/⌘</kbd>+<kbd>V</kbd> pastes as a floating block and switches to Move: drag it where it goes, then <kbd>Enter</kbd> settles it and <kbd>Esc</kbd> discards it. Starting any other stroke settles it too. The Copy and Paste buttons at the right of the header do the same.

### Undo

The two arrows in the header undo and redo; so do <kbd>Ctrl/⌘</kbd>+<kbd>Z</kbd> for undo and <kbd>Ctrl/⌘</kbd>+<kbd>Shift</kbd>+<kbd>Z</kbd> or <kbd>Ctrl/⌘</kbd>+<kbd>Y</kbd> for redo. The history covers pixels, flags and the palette, and also adding, renaming and deleting a sheet.

## Sheet size

The gear of the SHEET strip opens the **Sheet size** dialog: a width and a height from 8 to 256 pixels, in steps of 8. A sheet is always a whole number of cells across and down.

![The Sheet size dialog](img/art-size-dialog-cost.png "The Sheet size dialog with the width lowered to 64: the tiles that follow and the calls that cannot are counted before Renumber does anything.")

Changing the width is not a small thing. The picture stays where it is, but the grid of numbers reflows over it, so a sprite number comes to mean a different cell, and so does every number on every sheet after this one. The editor follows through: the dialog counts what it will move (`N map tiles follow`, `N calls in your code are rewritten`) and the button is called **Renumber**. A call that names a sprite with something other than a plain number cannot be followed, and the dialog says how many of those there are so you can check them yourself.

Making a sheet smaller does not delete what falls outside it. The dialog counts the drawn sprites that would go out of reach; they stay in the file and come back if the sheet grows again.

> [!WARNING]
> After a resize, reread any code that computes a sprite number (`base + frame`, a table of numbers built in a loop): the renumbering rewrites literals only.

## Several sheets

The `+` of the SHEET strip adds a sheet at the same size as the first one. Each tab in the strip is a sheet: double-click it, or click its pencil, to give it a **name and a colour**; its trash deletes it after a confirmation, and its art goes with it.

Sprite numbers run on from one sheet to the next. With a first sheet of 128 × 128, the first cell of the second sheet is sprite `256`, and PREVIEW, at the bottom right of the canvas, reads `SPRITE 256` when you select it. Deleting a sheet shifts the numbers after it down, so code that named one of them will point at the next sprite along.

The MAP tab stamps tiles from any sheet. [[gfx.draw_region]], which copies a rectangle of pixels rather than whole sprites, reads the first sheet only.

## Flags

![The FLAGS panel](img/art-flags.png "The FLAGS panel: the eight bits, 0 to 7, as buttons; bit 0 is lit, in the green the MAP tab's Flags overlay gives that bit.")

Every sprite carries **eight bits**, numbered 0 to 7, and the FLAGS panel shows the ones set on the region's first cell. Clicking a bit toggles it on every cell of the region, so a sprite that spans several cells keeps one set of flags. There is no numeric field: the eight buttons are the whole panel.

The engine gives the bits no meaning. Your game reads them with [[map.flag]] and decides that bit 0 means solid, bit 2 means water, and so on. The MAP tab can tint tiles by their first flag, which is the quickest way to check a level's collision.

> [!WARNING]
> The panel writes bits on a sprite of any sheet, but only the **first sheet's flags are read**: for a sprite of a second sheet [[map.flag]] answers `false` for any bit, and `0` with no bit, whatever the panel shows.

Keep the sprites whose flags matter, the solid tiles, on the first sheet. [[map.flag]] takes a sprite number, not a cell: [[map.get]] turns a cell into its sprite first.

``` lua
-- bit 0 of sprite 17, true or false
if map.flag(17, 0) then
  -- solid
end

-- all eight bits at once, as a number from 0 to 255
local bits = map.flag(17)
```

## Palette

![The PALETTE panel](img/art-palette.png "The PALETTE panel: the sixteen slots, the Presets menu, Reset, and the hex and R/G/B of the slot in hand.")

The palette is **sixteen colours for the whole game**, shared by every sheet and every map. Click a slot to draw with it; below the grid, the slot's number, its hex value and three R/G/B sliders let you change the colour itself. Every pixel drawn with that slot changes with it, on every sheet.

The default is Bubblegum 16. The **Presets** menu applies Bubblegum 16 or PICO-8 to the sixteen slots, and Reset puts Bubblegum 16 back. Both are undoable, like any edit to a slot.

![The Presets menu](img/art-presets.png "Presets: Bubblegum 16 and PICO-8, each shown as its sixteen swatches.")

> [!NOTE]
> What a game does with [[gfx.set_color]] while it runs lasts for that run only. The palette the editor shows is the one the next run starts from.

## Sprites in Lua

Sprites are named by number. A block of cells is one call with a width and a height in cells:

``` lua
local player = { x = 40, y = 40 }

function _draw()
  gfx.clear(0)
  gfx.draw_sprite(0, player.x, player.y)          -- one 8×8 sprite
  gfx.draw_sprite(16, 80, 40, 2, 2)               -- a 16×16 block: cells 16, 17, 32, 33
  gfx.draw_sprite(256, 120, 40)                   -- the first sprite of the second sheet
  gfx.draw_region(0, 8, 24, 8, 160, 40, 48, 16)   -- 24×8 pixels of the first sheet, doubled
end
```

Give the numbers names at the top of a tab (`SPRITE_IDLE = 0`) rather than repeating them, and keep the frames of one animation side by side so a loop can step through them. On a sheet after the first, count from [[gfx.sheet]] instead of a number: `gfx.sheet("fighter") + pose` stays right when a sheet before it is resized or removed. See [[gfx.draw_sprite]] and [[gfx.draw_region]] for every argument.

The ghost below is four cells, sprites 1, 2, 17 and 18, drawn as one block of 2 × 2. Paint on it and the ghost crossing the screen changes **while it moves**: a game reads the sheet on every frame it draws. Its CODE tab holds the few lines that move it.

{{try:ghost tabs=art,code open=art}}
