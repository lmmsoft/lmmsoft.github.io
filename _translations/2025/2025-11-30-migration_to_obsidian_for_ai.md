---
title: "I’ve Moved My Notes to Obsidian to Work Better with AI"
date: 2025-11-30T12:00:00+08:00
author: lmm333
layout: post
comments: true
published: true
categories:
- 挨踢生涯
tags:
- Obsidian
- AI
- 笔记
- 工具
- 工作流
lang: en
locale: en
translation_of: _posts/2025/2025-11-30-migration_to_obsidian_for_ai.md
---
## Finally getting around to the move

Today I officially moved my note-taking system to Obsidian. I’d known about it for ages but never quite committed to using it systematically. Lately I’ve been seeing lots of people share their experiences. With my year-end review coming up, I also needed to organize notes scattered across Apple Notes, OneNote and a few other places. I finally put the move on my calendar.
<!--more-->

## What drove me away from OneNote

For the past decade I’ve kept a huge table in OneNote for each year. Each day gets a row, with columns for one big thing, three medium-sized things, five small things and so on. But the desktop client is the only place I can use OneNote reliably. Sync often fails on mainland Chinese networks, and fonts and formatting keep going wrong. When I started a new annual table at the beginning of this year, I was already thinking about alternatives but couldn’t settle on one. Recently I sent ChatGPT a screenshot of the table. It suggested three options — Notion, Apple Notes plus Numbers, or Obsidian. That finally convinced me to switch.

## Why plain text makes such a difference with AI

I’ve been trying out all sorts of AI command-line tools lately. They’re astonishingly efficient at handling plain-text files like those in a code repository. My old notes, on the other hand, lived in separate proprietary systems that were hard for AI to work with. Obsidian’s local Markdown files are effectively a code repository I can manage and analyze straight from the command line. Take the date and day of the week for every row in those ten years of tables. I used to fill them in by hand. Now I can have AI write the code to generate them in seconds. That’s what sold me on Obsidian.

## Syncing across my Apple devices

I mainly use an iPhone and a Mac, so I installed Obsidian on both and set up a shared vault in iCloud. This creates an Obsidian folder in iCloud with a subfolder for the vault. I initialized the vault on my phone, wrote a few quick “hello world” files and opened the same directory on my Mac to check. Sync was fast and the whole process went pretty smoothly.

## Two layers of backup: live sync with iCloud and a cold backup on GitHub

With iCloud taking care of everyday sync, I ran `git init` in the vault directory on my Mac and pushed it to a private GitHub repository as a cold backup. iCloud keeps day-to-day edits in sync in real time. Every so often I run `git add .` and `git push` on the computer. It’s convenient and gives me some peace of mind.

## A whole year’s calendar template in seconds

To see the time savings right away, I asked Codex CLI to generate 2026.md. I wanted a table covering January 1 through December 31 with each date and day of the week filled in, plus slots for early morning, later in the morning, noon, afternoon and evening. It was done in seconds. I used to fill out each month in advance by hand. Now I can do the whole thing in one go. While I was at it, I had it finish 2025-12.md too, so I could switch over smoothly at the end of the year.

## The folders and files are taking shape

I’ve created directories like `00_inbox`, `01_year` and `02_clip` in the vault and filed my annual schedules there. The apps, sync and cold backups all work. With the basics in place, I can start writing and keeping records in Obsidian for real.

## Next up: old notes and new tools

I plan to export the last ten years of annual tables from OneNote as CSV, convert them to Markdown tables and import them into Obsidian. I also want to play with official and community plugins for clipping content, as well as browser extensions.

For Apple Notes, I’m considering moving the data manually or using an export tool. Once I’ve brought all that old material together, I’ll keep refining my workflow.
