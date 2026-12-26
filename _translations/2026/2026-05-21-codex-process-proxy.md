---
title: "Giving the Codex App and CLI Their Own Proxy So They Stop Clashing with My VPN"
date: 2026-05-21T00:00:00+08:00
author: lmm333
layout: post
comments: true
published: true
categories:
- 挨踢生涯
tags:
- Codex
- AI
- 代理
- ClashX
- VPN
- CLI
lang: en
locale: en
translation_of: _posts/2026/2026-05-21-codex-process-proxy.md
---
## The short version

If you need a proxy to use Codex in Hong Kong or elsewhere, but often need a VPN for your work intranet or school resources, the easiest option is to set proxy environment variables just for the process that launches the Codex app or CLI. That way you can leave the system proxy off by default and avoid conflicts between it and your VPN.

<!--more-->

## Why system proxies and VPNs get in each other’s way

I normally use Codex in Hong Kong, where I usually need a proxy to connect to GPT services. But on my work computer there’s another consideration. I often need to connect to the corporate VPN to reach the intranet, and sometimes I need a VPN to access school resources, too.

Leave the system proxy on all the time and the VPN, internal addresses, school resources and proxy software can easily interfere with each other. Here’s what happens.

- My browser or access to the company intranet can act up.
- School resources may be inaccessible because the proxy sends traffic out through the wrong endpoint.
- A VPN routing change can leave Codex unable to reach the model service.
- Switching the system proxy on and off manually every time is a pain, and I often forget.

Over the last few days I’ve tried something simpler. I leave the system proxy off and give just the Codex app or CLI process and its children the proxy settings when I launch it. This has worked very well for the app in my tests. I’m still keeping an eye on the CLI, but the principle is the same, so you can start with the same approach.

## First, copy the terminal proxy command from ClashX

I use ClashX. Its menu has a “Copy Terminal Proxy Command” option that gives you something like this.

```sh
export https_proxy=http://127.0.0.1:7890 http_proxy=http://127.0.0.1:7890 all_proxy=socks5://127.0.0.1:7890
```

That sets the proxy only for the current terminal session. Try running it in one terminal window first, then check whether your command-line network traffic can go through the proxy.

I wouldn’t make that line a permanent global default. Put it at the top level of `~/.zshrc` and every terminal, every CLI and even some development tools may use the proxy by default. You’re back where you started.

Instead, wrap the proxy settings in a function so they take effect only when you call it.

## Option 1: Use a proxy just for the Codex app

Add the following to `~/.zshrc`.

```sh
function Codex_APP() {
    (
        export http_proxy="http://127.0.0.1:7890"
        export https_proxy="http://127.0.0.1:7890"
        export HTTP_PROXY="$http_proxy"
        export HTTPS_PROXY="$https_proxy"
        export no_proxy="localhost,127.0.0.1,::1"
        export NO_PROXY="$no_proxy"

        # The Chromium/Electron --proxy-server flag is enough for the app.
        # Avoid passing SOCKS, npm or TLS settings to other child processes.
        unset all_proxy ALL_PROXY
        unset npm_config_proxy npm_config_https_proxy
        unset NODE_TLS_REJECT_UNAUTHORIZED

        mkdir -p "$HOME/Library/Logs/com.openai.codex"
        log="$HOME/Library/Logs/com.openai.codex/manual-launch-$(date +%Y%m%d-%H%M%S).log"

        "/Applications/Codex.app/Contents/MacOS/Codex" \
          --proxy-server="http://127.0.0.1:7890" \
          > "$log" 2>&1 &
    )
}
```

Save the file, then run the following commands.

```sh
source ~/.zshrc
Codex_APP
```

> The Codex app gets frequent updates and usually restarts itself afterward. **The new process launched by the update won’t inherit the environment variables or launch arguments you supplied manually.** The function is best for using the proxy on this particular launch. If you want the proxy to stay in effect after an update and restart, I’d suggest letting Codex load `~/.codex/.env` at startup, as described in option 2A below.

Three details matter here.

1. The outer `(...)` creates a subshell, so the proxy environment variables apply only to this launch of the Codex app and leave the current terminal untouched.
2. `--proxy-server="http://127.0.0.1:7890"` tells the Electron/Chromium process running the Codex app to use the specified proxy.
3. Logs go to `~/Library/Logs/com.openai.codex/`. If the app fails to launch, start by checking the latest `manual-launch-*.log`.

The path above assumes you installed the app at `/Applications/Codex.app`. If, like me, you put it somewhere outside Applications, say `~/code/Codex.app`, you only need to change this line.

```sh
"/Applications/Codex.app/Contents/MacOS/Codex" \
```

Replace it with the actual path on your machine.

```sh
"$HOME/code/Codex.app/Contents/MacOS/Codex" \
```

## Option 2: Use a proxy just for the Codex CLI

### Option 2A (easier): Set a default proxy in `~/.codex/.env`, including for the WebSocket handshake

If you want **the Codex CLI to use a proxy from the moment it starts** without a few failed attempts before it falls back, you can save the proxy address in Codex’s `.env` file.

- macOS / Linux: `~/.codex/.env`
- Windows: `C:\Users\YourUsername\.codex\.env`

> On Windows, make sure you don’t accidentally create `.env.txt`. Hidden file extensions can catch you out.

Here’s an example using Clash’s usual port, 7890. It’s a fairly comprehensive configuration, so feel free to trim it to suit your needs.

```dotenv
HTTP_PROXY="http://127.0.0.1:7890"
http_proxy="http://127.0.0.1:7890"

HTTPS_PROXY="http://127.0.0.1:7890"
https_proxy="http://127.0.0.1:7890"

all_proxy="socks5://127.0.0.1:7890"
ALL_PROXY="socks5://127.0.0.1:7890"

npm_config_proxy="http://127.0.0.1:7890"
npm_config_https_proxy="http://127.0.0.1:7890"

NO_PROXY="localhost,127.0.0.1,::1"
no_proxy="localhost,127.0.0.1,::1"
```

The advantage is that you don’t have to write functions or type commands each time. The Codex process has the proxy settings as soon as it starts. **The WebSocket handshake is more likely to succeed on the first try**, so the connection comes up faster.

This also works better when Codex restarts automatically after an update. As long as you keep the file, it’ll continue to use these defaults after restarting.

Source: <https://x.com/Suu766/status/2058765726677385338>

### Option 2B (switchable): Use a function in `~/.zshrc` to enable the proxy for one launch

If you prefer to connect directly by default and use a proxy only when you need it, or you want to switch between the two with a single command, a function that wraps the proxy in a subshell is still the most reliable approach. Add this to `~/.zshrc`.

```sh
function Codex_CLI() {
    (
        export http_proxy="http://127.0.0.1:7890"
        export https_proxy="http://127.0.0.1:7890"
        export HTTP_PROXY="$http_proxy"
        export HTTPS_PROXY="$https_proxy"
        export all_proxy="socks5://127.0.0.1:7890"
        export ALL_PROXY="$all_proxy"
        export npm_config_proxy="$http_proxy"
        export npm_config_https_proxy="$https_proxy"
        export no_proxy="localhost,127.0.0.1,::1"
        export NO_PROXY="$no_proxy"

        codex "$@"
    )
}
```

Then launch the CLI.

```sh
source ~/.zshrc
Codex_CLI
```

If you know exactly what you’re doing and temporarily need to skip approvals and sandboxing, you can explicitly pass the flag when you invoke the command. I don’t recommend making this the default.

```sh
Codex_CLI --dangerously-bypass-approvals-and-sandbox
```

### How do you choose between `.env` and a `.zshrc` function?

| Consideration | `~/.codex/.env` (option 2A) | `~/.zshrc` function (option 2B) |
|---|---|---|
| Default behavior | Codex uses the proxy by default | Direct connection by default. Call the function when you need a proxy |
| Scope | Codex only, persistent | Just this launch, in a subshell that leaves your terminal untouched |
| WebSocket handshake | Active at startup, fewer failures and faster connections | Active at startup if you launch via the function |
| Best suited to | Mainly the Codex CLI | The Codex CLI and the per-process app launch method |
| Restart after an update | Still works because the defaults are reloaded | May stop working because the new process may not inherit the environment you supplied |
| Switching | Edit or temporarily rename `.env` | Just invoke a different command |

My advice:

- If you **always need a proxy** and want Codex to start smoothly, make `.env` your default.
- If you **often switch between a direct connection and a proxy**, or only need a proxy occasionally, the `.zshrc` function gives you more flexibility.

## I don’t recommend setting NODE_TLS_REJECT_UNAUTHORIZED=0 by default

In some proxy setups, you’ll see the following line used to get around certificate issues.

```sh
export NODE_TLS_REJECT_UNAUTHORIZED="0"
```

This tells Node.js to skip TLS certificate verification. It may get you past some corporate proxy or man-in-the-middle certificate problems temporarily, but the security risk is considerable. I wouldn’t make it part of the function by default.

If your environment absolutely requires it to get things working, I’d limit it to temporary troubleshooting and make sure you understand exactly what it does. Leave it out of your everyday configuration whenever you can.

## Why I find this more reliable than turning on the system proxy

The key is a per-process proxy.

- The Codex app uses the proxy via environment variables and `--proxy-server`.
- The Codex CLI uses the proxy via environment variables.
- Other applications, browsers, intranet tools and the school VPN are unaffected.
- The proxy software can keep listening locally on `127.0.0.1:7890` without the system proxy being on all the time.

My day-to-day routine now looks like this.

1. Keep ClashX running with the local proxy port available.
2. Leave the macOS system proxy off by default.
3. Run `Codex_APP` when I need the app.
4. Run `Codex_CLI` when I need the CLI.
5. Connect to the work and school VPNs as usual, without a global proxy getting in the way.

## Quick troubleshooting

If Codex still doesn’t work after you set this up, try these checks in order.

1. **Check the local ClashX port.** A common default is `127.0.0.1:7890`, but yours may differ. Go by the terminal proxy command copied from ClashX.
2. **Check the app path.** If the app isn’t at `/Applications/Codex.app`, make sure you change the path.
3. **Read the startup logs.** The function for the Codex app writes logs to `~/Library/Logs/com.openai.codex/`.
4. **Check that the function is loaded.** After editing `~/.zshrc`, run `source ~/.zshrc` or open a new terminal window.
5. **Avoid stacking too many proxies.** If the system proxy, VPN, ClashX TUN and terminal proxy are all on at once, troubleshooting gets difficult. I’d start with the system proxy off and launch Codex only via the function.

## Wrapping up

For me this solves a very specific problem that comes up all the time. Codex needs a proxy, work and school resources need VPNs, and the moment I switch on a system-wide proxy they tend to clash.

By limiting the proxy to the process that launches the Codex app or CLI, I keep my default network settings clean. Only Codex goes through the proxy. When I need it, one command launches it. The rest of the time it has no effect on other programs.

It’s a small configuration change, but it saves a surprising amount of daily back-and-forth between proxies, VPNs and command-line tools.
