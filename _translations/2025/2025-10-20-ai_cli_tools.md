---
title: "My Go-To Commands for Claude Code, Codex, Gemini CLI, Qwen Code, CodeBuddy CLI and cursor-agent"
date: 2025-10-20T12:00:00+08:00
author: lmm333
layout: post
comments: true
published: true
categories:
- 挨踢生涯
tags:
- AI
- 工具
- CLI
lang: en
locale: en
translation_of: _posts/2025/2025-10-20-ai_cli_tools.md
---
## How this came about

AI command-line tools have really taken off this year, especially for coding. Agents have made a huge difference to productivity. They can work their way through changing the code, running it, doing acceptance tests and fixing bugs, repeating the cycle until the program works. It’s made vibe coding much faster.

I use Claude Code, Codex, Gemini CLI, Qwen Code, CodeBuddy CLI, cursor-agent and other command-line tools almost every day to help me with all sorts of programming tasks. **They’ve greatly expanded what I can do and sped up my development work. Sometimes the code comes out so fast I can barely keep up with the reviews.**

Many of the commands I use regularly differ slightly from one CLI to another. I’ve put them together here as a reference for myself and anyone else who might find them useful.

<!--more-->

## Updating to the latest version

These tools are evolving fast. An update seems to come along every few days. Every morning when I start up my computer, I run the following commands to check versions and update everything in one go.

```sh
claude --version
codex --version
gemini --version
qwen --version
codebuddy --version
cursor-agent --version

npm install -g @anthropic-ai/claude-code
npm install -g @openai/codex
npm install -g @google/gemini-cli
npm install -g @tencent-ai/codebuddy-code 
npm install -g @qwen-code/qwen-code@latest
curl https://cursor.com/install -fsS | bash

claude --version
codex --version
gemini --version
qwen --version
codebuddy --version
cursor-agent --version
```

Official websites

- [Claude Code](https://www.claude.com/product/claude-code)
- [Codex](https://openai.com/zh-Hans-CN/codex/)
- [Gemini CLI](https://cloud.google.com/gemini/docs/codeassist/gemini-cli)
- [Qwen Code](https://qwenlm.github.io/qwen-code-docs/)
- [Qwen Code documentation](https://qwenlm.github.io/qwen-code-docs/zh/)
- [CodeBuddy](https://www.codebuddy.ai/)
- [Cursor CLI](https://cursor.com/cn/cli)

Official GitHub repositories and links

- [Claude Code](https://github.com/anthropics/claude-code)
- [Codex](https://github.com/openai/codex/ )
- [Gemini CLI](https://github.com/google-gemini/gemini-cli)
- [Qwen Code](https://github.com/QwenLM/qwen-code)
- [CodeBuddy CLI](https://mp.weixin.qq.com/s/twmCoGDSr7Sv6UxQUBvRmg)

## Starting a session

You can launch the tools directly with commands like `claude`, `codex`, `gemini`, `qwen`, `codebuddy` and `cursor-agent`.

With the default launch options, a lot of operations need manual confirmation, including changing code, reading outside directories and accessing the network. To save time, I generally start in YOLO mode and let it rip without the confirmation steps!

```shell
claude -dangerously-skip-permissions
codex --dangerously-bypass-approvals-and-sandbox 
gemini --yolo
qwen --yolo
codebuddy --dangerously-skip-permissions
cursor-agent --force
```

## Launch shortcuts

Those YOLO mode arguments are a mouthful. I usually turn them into aliases and put them in .zshrc so they’re easy to remember and quick to launch.

```sh
alias cc='claude -dangerously-skip-permissions'
alias cx='codex --dangerously-bypass-approvals-and-sandbox'
alias ge='gemini --yolo'
alias qw='qwen --yolo'
alias cb='codebuddy --dangerously-skip-permissions'
alias cu='cursor-agent --force'
```

## Instruction files and AGENTS.md

Each LLM CLI has its own Markdown instruction file, much like Cursor’s Rules files. It tells the AI how to generate code. You can specify the coding style, development environment, repository conventions and more. The file goes to the model as part of its context, helping it understand the project and follow your conventions.

You can generally put these Markdown files at several levels — globally, at the project root and in subdirectories. The user prompt has the highest priority, followed by the Markdown files closest to the file being edited.

### A common AGENTS.md

Each LLM has its own Markdown file, which you can usually generate with `/init`. When you use several CLIs on one project, keeping the different files straight is a pain. OpenAI has proposed a common AGENTS.md format, which several CLIs have adopted. See [agents.md](https://agents.md/) for details.

Of the tools I use regularly, Codex, Cursor, Gemini CLI and Warp all support it.

Gemini CLI needs a small change in .gemini/settings.json:

```json
{ "contextFileName": "AGENTS.md" }
```

Other CLIs in the Gemini family should support this option too. Qwen Code does, for example. See the [configuration reference](https://qwenlm.github.io/qwen-code-docs/zh/cli/configuration-v1/#settingsjson-%E4%B8%AD%E5%8F%AF%E7%94%A8%E7%9A%84%E9%85%8D%E7%BD%AE%E9%A1%B9).

### Other tools

- Claude
  - Claude uses CLAUDE.md (best committed to the repository for the team to share) and CLAUDE.local.md (best added to .gitignore for personal settings such as your development environment).
  - There are four places for Claude’s instructions.
    - Enterprise policy, for example `/etc/claude-code/CLAUDE.md` on Linux, for company coding standards, security policies and compliance requirements.
    - Project: `./CLAUDE.md` for project architecture, coding standards and common workflows.
    - Personal: `~/.claude/CLAUDE.md` for coding style preferences and personal tool shortcuts.
    - Personal settings within a project: `./CLAUDE.local.md` for sandbox URLs and preferred test data. This is deprecated. Importing other files is recommended instead.
  - Import other files into CLAUDE.md with the `@path/to/import` syntax.
  - Details: https://docs.claude.com/zh-CN/docs/claude-code/memory
- Cursor
  - Supports all three of the following:
    - The Cursor IDE rules directory, `.cursor/rules`
    - Codex’s AGENTS.md
    - Claude’s CLAUDE.md
  - Rules documentation: https://cursor.com/docs/context/rules
  - CLI documentation: https://cursor.com/cn/docs/cli/using#-1

### My usual Markdown configuration

- Global instructions:

```markdown
Answer me in Chinese.
Always look critically at what I type. Point out potential problems and offer suggestions well outside my current frame of reference.
If you think I’m way off base, give me a good talking-to and snap me out of it.
```

- Project instructions:
  - For a Python project, I tell the tool where the venv virtual environment lives and how to activate it so it can run programs inside it.

claude.md/gemini.md/agents.md

## Configuration files

These are similar to setting.json. I don’t use them much, so here are a few quick notes.

- Claude Code
  - `~/.claude/settings.json`
  - Global, project and enterprise levels
  - https://docs.claude.com/en/docs/claude-code/settings
- cursor-agent
  - `cli-config.json`
  - Global and project configurations
  - https://cursor.com/cn/docs/cli/reference/configuration

## Resuming a conversation

The commands for resuming a conversation vary a little from one CLI to the next.

```sh
# Claude saves conversations automatically. After an unexpected exit, use the command below and select the context to resume.
claude --resume 

codex tbd

# Gemini does not save sessions automatically. Use /chat to save during the conversation. An unexpected exit leaves unsaved sessions unrecoverable.
/chat list    # List saved sessions
/chat save <tag>    # Save a session manually
/chat resume <tag>    # Resume a session
/chat delete <tag>    # Delete a session
/chat share <tag>    # Share a session as Markdown or JSON

# Gemini chat reference: https://github.com/google-gemini/gemini-cli/blob/main/docs/cli/commands.md

qwen tbd
codebuddy tbd

# cursor-agent saves conversations automatically. Run these commands in the appropriate directory to resume.
cursor-agent resume # Resume the latest conversation
cursor-agent ls # List all previous chats
cursor-agent --resume="chat-id-here" # Resume a specific conversation
# Reference: https://cursor.com/cn/docs/cli/overview#-3
```

## MCP

MCP helps large language models work with external tools to tackle more complex tasks.

Check MCP status:

```shell
claude mcp list
codex mcp list
gemini mcp list
qwen mcp list
```

### Playwright MCP

The MCP server I use most is Playwright MCP for browser automation. It can handle nearly all my UI automation tasks. For instance, after changing a feature, I can ask the AI to click its way through the web page and run acceptance tests.

Here’s how to install Playwright MCP in the different CLIs.

```sh
claude mcp add playwright npx @playwright/mcp@latest
codex mcp add playwright npx @playwright/mcp@latest
gemini mcp add playwright npx @playwright/mcp@latest
qwen mcp add playwright npx @playwright/mcp@latest

cursor-agent # Install in Cursor IDE. Approve the authorization prompt when launching the CLI.
# One-click MCP installation in Cursor IDE: https://cursor.com/cn/docs/context/mcp/directory
```

References:

- [Playwright](https://playwright.dev/)
- [Playwright MCP](http://github.com/microsoft/playwright-mcp)
- [Codex MCP](https://github.com/openai/codex/blob/main/docs/config.md#mcp_servers )

### chrome-devtools-mcp

Chrome’s own chrome-devtools-mcp is also very handy. Like Playwright MCP, it can control the browser.

Installation:

```shell
claude mcp add chrome-devtools npx chrome-devtools-mcp@latest
codex mcp add chrome-devtools -- npx chrome-devtools-mcp@latest
gemini mcp add chrome-devtools npx chrome-devtools-mcp@latest # Project wide
gemini mcp add -s user chrome-devtools npx chrome-devtools-mcp@latest # Globally
```

Reference:

- [chrome-devtools-mcp on GitHub](https://github.com/ChromeDevTools/chrome-devtools-mcp)

### Context7 MCP

I’ve heard this MCP server has lots of documentation that helps AI use APIs more effectively when writing code.

```shell
claude mcp add context7 -- npx -y @upstash/context7-mcp
```

Reference:

- [LobeHub Context7 MCP](https://lobehub.com/zh/mcp/upstash-context7)

### Documentation

- [Claude Code MCP](https://docs.claude.com/en/docs/claude-code/mcp)

## Advanced tips and examples

### Using cursor-agent for code review in GitHub Actions

- Documentation: https://cursor.com/cn/docs/cli/cookbook/code-review
- This gives a detailed explanation of the workflow. Well worth reading.

### Using cursor-agent in GitHub Actions to inspect logs from failed CI runs

- Documentation: https://cursor.com/cn/docs/cli/cookbook/fix-ci
- How it works:
  - Detect a failed CI run, check out the repository and install Cursor.
  - Run `cursor-agent -p <prompt> --force --model "$MODEL" --output-format=text`.
  - Pass the GitHub Actions run information to the prompt via {% raw %}`${{ github.event.workflow_run.html_url }}` and `${{ github.event.workflow_run.id }}`{% endraw %}. Then have the AI fetch the logs with commands like `gh run view`, fix the issue and open a PR.

### Other examples

- Automatically updating documentation with GitHub Actions: https://cursor.com/cn/docs/cli/cookbook/update-docs
- Automatically translating i18n keys with GitHub Actions: https://cursor.com/cn/docs/cli/cookbook/translate-keys
- Automatically auditing secrets with GitHub Actions: https://cursor.com/cn/docs/cli/cookbook/secret-audit
- GitLab and Claude configuration: https://docs.claude.com/en/docs/claude-code/gitlab-ci-cd

```shell
# Interpret the logs
tail -f app.log | claude -p "Slack me if you see any anomalies appear in this log stream"

# Commit code in batches
claude -p "Stage my changes and write a set of commits for them" \
  --allowedTools "Bash,Read" \
  --permission-mode acceptEdits
```

## Miscellaneous

- iTerm2 notifications
  - Play a system sound when a background task finishes.
  - https://docs.claude.com/en/docs/claude-code/terminal-config#iterm-2-system-notifications
- Vim mode
  - Claude Code `/vim` https://docs.claude.com/en/docs/claude-code/terminal-config#vim-mode
    - Switching modes
      - Esc returns to NORMAL mode.
      - i / I insert at the cursor or the start of the line.
      - a / A append after the cursor or at the end of the line.
      - o / O open a new line below or above and enter INSERT mode.
  - Moving the cursor
    - h j k l move left, down, up and right.
    - w / e / b jump to the start of the next word, the end of the current or next word, or the start of the previous word.
    - 0 / ^ / $ jump to column zero, the first nonblank character or the end of the line.
    - gg / G jump to the beginning or end of the file.
  - Editing
    - x deletes the character under the cursor.
    - dw / de / db delete to the start of the next word, to the end of a word, or backward one word.
    - dd / D delete the current line or delete from the cursor to the end of the line.
    - cw / ce / cb change to the start of the next word, to the end of a word, or backward one word.
    - cc / C replace the whole line or replace from the cursor to the end of the line.
    - . repeats the last Normal mode command. Handy for doing the same thing several times in a row.
  - cursor-agent `/vim` https://cursor.com/cn/docs/cli/reference/slash-commands

## A final thought

Here’s the official documentation for Claude Code. I got a lot more out of reading it from start to finish than I did scrolling through X, short videos or WeChat articles: https://docs.claude.com/en/docs/claude-code/overview
