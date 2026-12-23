---
title: Connect an AI Assistant
slug: assistant
section: start
order: 2
description: Connect Claude Code, Codex, OpenCode or any MCP client to Naucto, so it can read and edit your games while you keep the last word on every change.
---

# Connect an AI Assistant

This page is for anyone who wants an AI coding assistant to work on their Naucto games. It shows how to connect one, what it can reach once connected, and how its changes come back to you.

## How it works

Naucto runs an **MCP server** at `https://mcp.beta.naucto.net/mcp`. MCP (Model Context Protocol) is the standard way assistants reach outside tools, so any client that speaks it can connect: Claude Code, Codex, OpenCode, Cursor, VS Code, Antigravity and others.

The assistant never edits your game directly. It works on **its own copy** of each game you own: it can read the code, art, maps and sound, change them, run the game and look at the result. What it changes waits in the editor until you accept or reject it.

You only need a Naucto account. There is no key to create or copy: the first time the assistant connects, it opens Naucto in your browser and you approve it there.

## The quick way: ask your assistant

Most assistants can set themselves up. Paste this to yours:

```text
Connect to the Naucto MCP server at https://mcp.beta.naucto.net/mcp, then sign me in.
```

It adds the server to its own settings and starts the sign-in. Some clients only load a new server when they start, so you may have to open a new session afterwards.

## Claude Code

Add the server once, for every project:

```sh
claude mcp add --transport http -s user naucto https://mcp.beta.naucto.net/mcp
```

Then open a new session, type `/mcp` and choose `naucto` to sign in. Claude Code also asks you to sign in the first time it uses a Naucto tool.

## Codex

```sh
codex mcp add naucto --url https://mcp.beta.naucto.net/mcp
codex mcp login naucto
```

## OpenCode

```sh
opencode mcp add --global naucto --url https://mcp.beta.naucto.net/mcp
opencode mcp auth naucto
```

Older versions of OpenCode ask for the name and URL interactively when you run `opencode mcp add` without them.

## Other clients

In the client's MCP settings, add a remote server (it may be called HTTP or Streamable HTTP) named `naucto` with the URL `https://mcp.beta.naucto.net/mcp`. Many clients read a JSON file like this one:

```json
{
  "mcpServers": {
    "naucto": { "url": "https://mcp.beta.naucto.net/mcp" }
  }
}
```

Leave out any token or header: the client signs in by itself, as long as it supports MCP sign-in (OAuth).

## Signing in

When the client signs in, your browser opens on Naucto with the name of the assistant asking for access. Sign in to Naucto if needed, check the name, and choose **Connect**. The page then sends you back to the assistant, which keeps the sign-in and renews it on its own.

Connect first asks for your password, or for the Google, GitHub or Microsoft account you sign in with, unless you gave it in the last 15 minutes.

If the client shows a short code instead of opening the browser, go to [Settings > Assistants](/settings/assistant) and type it with **Enter a code**.

## Working with the assistant

A connected assistant reaches every game you own. If you have several, ask it to list them and to pick the one you mean.

Ask for what you want in plain words, such as "add a title screen" or "make the jump feel lighter". A good assistant reads the API first, runs the game to check its work and looks at the sprites it draws. It cannot publish your game or change anything outside its copy.

## Reviewing its changes

Open the game in the editor, turn on **Diff** in the header and choose **AI changes** under **Compare with**. Every change the assistant made is marked in the tab it belongs to: code, sprites, maps, sound.

Accept or reject each change, or a whole file, sheet or pattern at once, then choose **Apply**. Only the changes you accepted are written into the game. If you edited the same thing meanwhile, the change is marked as a conflict so you can decide which one stays.

## Disconnecting

[Settings > Assistants](/settings/assistant) lists every connected assistant and when it was last used. **Disconnect** removes its access at once. With two assistants or more, Disconnect all does the same for all of them. An assistant's copies of your games stay until it connects again, and nothing it made enters a game unless you apply it.
