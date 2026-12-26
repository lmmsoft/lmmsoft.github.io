---
title: "Setting Up copilot-gpt4-service"
date: 2024-01-31T00:00:00+08:00
author: lmm333
comments: true
published: true
categories:
- 挨踢生涯
tags:
- GPT-4
- copilot
- next
layout: post
lang: en
locale: en
translation_of: '_posts/2024/2024-01-03-setup_copilot-gpt4-service.md'
---
## In a Nutshell
Last night I used the open-source GitHub project https://github.com/aaamoon/copilot-gpt4-service to set up a proxy for using GPT-4 for free. Here’s how I did it.

## Background
You need a GitHub Copilot account first. Copilot is GitHub’s GPT-4-powered coding assistant, with plugins for VS Code and IntelliJ. Paying GitHub Pro users, education users, and active open-source contributors generally have access. I happen to have it, so I could go ahead.

## How the Plugin Works
The GitHub Copilot plugin sends your code and its context to the GitHub Copilot server, which calls a GPT-3.5 or GPT-4 model and returns the result to help you write code.

This open-source project works on much the same principle. It gets authorization for the GitHub Copilot API and proxies API calls, effectively giving you GPT-4 at no extra cost.

## Setup Overview

(P.S. The project is obsolete, so I’ve left out a chunk here.)

## Other Things to Know
- GitHub Copilot only supports GPT-4 and GPT-3.5-turbo. If you select gpt-4-32k-0613, you’re actually using GPT-3.5-turbo. [Source](https://github.com/aaamoon/copilot-gpt4-service/issues/254)

## References 🔗
- copilot-gpt4-service project https://github.com/aaamoon/copilot-gpt4-service
- copilot-gpt4-service documentation in Chinese https://github.com/aaamoon/copilot-gpt4-service?tab=readme-ov-file
- NextChat project https://github.com/ChatGPTNextWeb/ChatGPT-Next-Web/
- NextChat documentation in Chinese https://github.com/ChatGPTNextWeb/ChatGPT-Next-Web/blob/main/README_CN.md
