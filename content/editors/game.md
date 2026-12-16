---
title: GAME
slug: editors/game
section: editors
order: 1
description: The GAME tab is the game's card and its publishing panel, and the header beside it holds the versions, the sharing and the publishing of the game.
---

# GAME

The GAME tab is what the game is, who it is for and where it goes: its card on the hub, its publishing status, the people in the work session. The header above every tab belongs here too, with the **versions**, SHARE and PUBLISH.

![The GAME tab](img/game.png "The GAME tab: the card on the left, the PUBLISHING panel on the right.")

## The game card

### Icon

The cover is the game's picture on the hub, at **320×180**. Grab frame takes the frame that is on screen right now, so the game has to be running; Upload takes an image file, and you can also drop one anywhere on the cover.

### Name, Summary, Description, Tags

The name is 25 characters at most, the summary 50, the description 300 and there are up to 10 tags, typed one at a time with <kbd>Enter</kbd>. The summary is the line under the game on its hub card and what search shows for it: **say what it is, not how it was made**. The description is the long version, shown as written.

> [!IMPORTANT]
> A game needs a name and one line of summary before it can be published. The panel says so with a band until both are there.

### Controls

The console has nine actions, `left`, `right`, `up`, `down`, `a`, `b`, `x`, `y` and `pause`, and the code reads them by those names with [[input.held]], [[input.pressed]] and [[input.released]]. An action is not a key: `a`, `b`, `x` and `y` are the four buttons of a gamepad, and on the keyboard they are <kbd>X</kbd> or <kbd>Space</kbd>, <kbd>C</kbd> or <kbd>Shift</kbd>, <kbd>V</kbd> and <kbd>B</kbd> by default, while the key <kbd>A</kbd> is `left`. The whole table of default keys is in [input](/learn/api/input#actions).

The Controls block is one row per action with a field for **the word your game gives it**, 25 characters at most: `Jump` beside `a`, `Walk` beside `left`. Leave empty the actions the game does not read.

The names are part of the game document, so they are saved and published with it and need no code. Two places show them: the **How to play** panel on the game's page, which lists only the actions you named, and Settings › Controls, where the label column reads them beside each binding while that game is on screen. A game that names nothing gets the console's own words instead.

## PUBLISHING

The panel on the right. Its head carries two actions, Export and Delete; the sections under them are the game's status, who is here, and where it comes from.

### Status

In progress, Completed or Archived. It is **a note for you and your collaborators, and nothing more**: publishing, not this, is what puts the game on the hub. Under it, the date the game was published, or `never`.

### Monetization

None, Ads or Paid, with a Price field for Paid. Paid games are not charged yet; this only marks the intent, so the hub can show it. The section appears only where the deployment sells games at all.

### IN THIS WORK SESSION

Everyone connected to the game right now, with `you` on your own row. The host of the work session, whoever opened the game first, or the person who took over when they left, has a **Kick** button on every other row. Under the list, `invite by name…` searches for a person and adds them as a collaborator, the same thing the SHARE dialog does.

### Lineage

Where the game comes from: Forked from, with the parent and its creator, and how many people have remixed this one. A game nobody can remix yet says so: **Nobody can remix it until it is published.**

### Export and Delete

Export downloads the whole game as one file, `<name>.ncto`, the same bytes a saved version holds. There is no import in the editor: the file is a backup you keep, or something to inspect.

Delete is the creator's only. It asks, **Delete this game?**, then the game and everything in it goes, and it cannot be undone.

## Versions

The chip at the left of the header names the game and its **newest named version**, or `draft` while there is none. From 90 % of the size ceiling the game's size appears beside it, and turns red once it is over.

![The versions popover](img/game-versions.png "The versions popover: named versions and autosaves in one list, the count, and the size gauge.")

The chip opens the versions popover: one list, **newest first**, where named versions (`v1`, `v2`, numbered from the oldest) and autosaves are mixed. The top row is the game as it is, marked Current until someone edits again. Every other row can be restored, with the arrow, or deleted, with the trash. A restore enters the shared document like any edit, so everyone in the session gets it at once. Under the list, `N named · M autosaves`; under that, the Game size gauge (Sprites, Music, Map, Code) against the 1 MB ceiling.

### Save a version

The save icon at the head of the popover opens **Save a version**. Past the version limit, the oldest autosaves go first, then the oldest named version; each release adds one, named `release 1`, `release 2` and on.

![Save a version](img/game-save-version.png "Save a version: the name, and how many versions the game may hold.")

The name is 32 characters at most. The field says `N of M versions`: autosaves and named versions together, against the server's one cap. **Reusing a name overwrites that version** with the game as it is now and takes no new room. A new name at the cap makes room, and once a single autosave is left the dialog names the version it may let go.

## Publish

PUBLISH opens the Publish dialog. Publishing puts the current save on the hub, as the game people play; what you save after that stays yours until you publish again. The dialog lists what a release allows: people can play it from the hub and your profile, like it, and **remix it into a game of their own**, with a line back to yours.

Under that, the same Game size gauge. Over 1 MB the notice says by how much and the button is disabled: everything else still saves, and the game still runs. Before the first release the buttons are Not yet and Publish; once published, Unpublish and Update release. Each release that changes the game also leaves a named version, `release 1`, `release 2` and on, holding what went out, so the state people are playing is something you can go back to.

![The Publish dialog](img/game-publish.png "Publish, before the first release: what a release allows, the size gauge, Not yet and Publish.")

The button in the header is greyed, with the reason on hover, while the game is over the ceiling or has no name or summary.

## Share

SHARE opens the collaborators dialog. Collaborators can edit everything in real time, and any of them can publish; only the creator changes who is on the game.

![The Share dialog](img/game-share.png "Share: who the game belongs to, and inviting someone by name.")

The list is everyone the game belongs to, with CREATOR on the creator's row and a dot on the people who are connected right now. **Only the creator can add or remove collaborators**: for them, `Invite someone by name…` searches by username and Remove takes someone off; everyone else sees the list and the sentence that says so.
