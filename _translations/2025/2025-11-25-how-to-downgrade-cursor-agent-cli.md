---
title: "How to Downgrade cursor-agent / cursor-cli"
date: 2025-11-25T12:00:00+08:00
author: lmm333
layout: post
comments: true
published: true
categories:
- 挨踢生涯
tags:
- Cursor
- CLI
- AI
lang: en
locale: en
translation_of: _posts/2025/2025-11-25-how-to-downgrade-cursor-agent-cli.md
---
## Background

I ran into a strange bug in the new version of cursor-agent (2025.11.06-8fe8a63). The cursor kept jumping to the end of the last line, making a mess of what I was typing, and long-running tasks would freeze. Someone had already reported it on the forum: <https://forum.cursor.com/t/cursor-cli-input-field-throws-cursor-at-end-of-line-at-every-character-and-freeze-on-long-running-script-task/142385>.

I couldn’t live with that jumping cursor. To get back to work I had to downgrade for the time being. After a lot of tinkering I found a few ways that work. Here they are for anyone else who got bitten by this bug.

<!--more-->

## 0. What does the official installer actually do?

The usual installation command is:

```sh
curl https://cursor.com/install -fsS | bash
```

Download the script and you’ll see a hardcoded version number, for example:

```
TEMP_EXTRACT_DIR="$HOME/.local/share/cursor-agent/versions/.tmp-2025.10.28-0a91dc2-$(date +%s)"
DOWNLOAD_URL="https://downloads.cursor.com/lab/2025.10.28-0a91dc2/${OS}/${ARCH}/agent-cli-package.tar.gz"
FINAL_DIR="$HOME/.local/share/cursor-agent/versions/2025.10.28-0a91dc2"
ln -s ~/.local/share/cursor-agent/versions/2025.10.28-0a91dc2/cursor-agent ~/.local/bin/cursor-agent
```

Here are the details that matter.

- Binary download URL pattern: `https://downloads.cursor.com/lab/<version>/<OS>/<ARCH>/agent-cli-package.tar.gz`
- Installation directory: `~/.local/share/cursor-agent/versions/<version>/`
- `~/.local/bin/cursor-agent` is just a symlink to that version.

Downgrading boils down to choosing an older version number, unpacking it and pointing the symlink at the old version.

## 1️⃣ Option 1: The easy way if the old version is still on your machine

If you’ve installed an older version before, there’s a good chance it’s still there.

```sh
ls ~/.local/share/cursor-agent/versions
```

If you see something like this:

```
2025.08.15-dbc8d73
2025.09.18-7ae6800
2025.10.20-f1b214f
2025.10.22-f894c20
2025.10.28-0a91dc2
2025.11.06-8fe8a63
```

Just point the symlink back to the older version.

```sh
rm ~/.local/bin/cursor-agent
ln -s ~/.local/share/cursor-agent/versions/2025.10.28-0a91dc2/cursor-agent ~/.local/bin/cursor-agent
cursor-agent --version
```

This is the cleanest option and involves the least fuss.

## 2️⃣ Option 2: Download an older version and reproduce the installation manually

### 2.1 Some older version numbers known to work

You can still find quite a few older releases in community posts. For example:

- 2025.10.20-f1b214f
- 2025.10.22-f894c20
- 2025.10.28-0a91dc2

Download URL template:

```
https://downloads.cursor.com/lab/<version>/<OS>/<ARCH>/agent-cli-package.tar.gz
```

For `<OS>`, use `linux` or `darwin`. For `<ARCH>`, use `x64` or `arm64`. For example, here’s how to download the macOS ARM64 package for `2025.09.18-7ae6800`.

```sh
curl -fSL "https://downloads.cursor.com/lab/2025.10.28-0a91dc2/darwin/arm64/agent-cli-package.tar.gz" -o /tmp/cursor-agent.tar.gz
```

> Some very old releases or builds with particular hashes may have been taken down. You might get a 403 / AccessDenied straight away.

### 2.2 Reproducing the installation by hand

Once the download works, you can use this stripped-down installer, which lets you set the version yourself.

```sh
VER="2025.10.28-0a91dc2"
OS="darwin"   # or linux
ARCH="arm64"  # or x64

mkdir -p "$HOME/.local/share/cursor-agent/versions"
TEMP_EXTRACT_DIR="$HOME/.local/share/cursor-agent/versions/.tmp-$VER-$(date +%s)"

mkdir -p "$TEMP_EXTRACT_DIR"
curl -fSL "https://downloads.cursor.com/lab/$VER/$OS/$ARCH/agent-cli-package.tar.gz" \
  | tar --strip-components=1 -xzf - -C "$TEMP_EXTRACT_DIR"

FINAL_DIR="$HOME/.local/share/cursor-agent/versions/$VER"
rm -rf "$FINAL_DIR"
mv "$TEMP_EXTRACT_DIR" "$FINAL_DIR"

mkdir -p "$HOME/.local/bin"
rm -f "$HOME/.local/bin/cursor-agent"
ln -s "$FINAL_DIR/cursor-agent" "$HOME/.local/bin/cursor-agent"

cursor-agent --version
```

It’s essentially a shorter, configurable version of the official script.

## 3️⃣ Option 3: Save the official script locally, change the version number and run it

If you’d rather avoid writing the commands yourself, download the official script and replace the version number before running it.

```sh
curl https://cursor.com/install -fsS -o cursor-install.sh
```

Replace every occurrence of `2025.11.06-8fe8a63` in the script with the version you want, such as `2025.10.28-0a91dc2`. Then run:

```sh
chmod +x cursor-install.sh
./cursor-install.sh
```

The script detects the OS and architecture and gives you instructions for setting PATH. The download will still fail if the official tar.gz for that release has been removed. You’ll also need to edit the script again to switch versions.

## What about automatic updates?

Even after the downgrade, cursor-agent may download a new version in the background, create a new `versions/<new-version>/` directory and overwrite `~/.local/bin/cursor-agent`. You can pin the old release with an extra alias, for example:

```sh
alias cu2="$HOME/.local/share/cursor-agent/versions/2025.10.28-0a91dc2/cursor-agent --force"
echo "alias cu2=\"$HOME/.local/share/cursor-agent/versions/2025.10.28-0a91dc2/cursor-agent --force\"" >> ~/.zshrc
source ~/.zshrc

cu2 --version
```

- `cu` keeps following official auto-updates, or whichever symlink you set manually.
- `cu2` always points to the older version you specified. The two can coexist.

Even if an automatic update replaces the default symlink, you can still launch the stable old build with `cu2` and get on with your work.

## Follow-up

Quite a few people went on to discuss this bug on the forum. It took a few weeks for the team to confirm it, then several more releases before it was finally fixed in the late-November build, 2025.11.25-e276529.
