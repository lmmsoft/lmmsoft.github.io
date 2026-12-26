---
title: "Fixing Awesome-TTRSS Deployment Issues by Downgrading the Tiny Tiny RSS Image"
date: 2023-12-26T12:00:00+08:00
author: lmm333
comments: true
published: true
categories:
- 挨踢生涯
tags:
- ttrss
- rss
layout: post
lang: en
locale: en
translation_of: '_posts/2023/2023-12-26-downgrade-ttrss.md'
---

## In a Nutshell

This year I started hosting my own RSS reader using [HenryQW/Awesome-TTRSS](https://github.com/HenryQW/Awesome-TTRSS). Its all-in-one container setup combines Tiny Tiny RSS (a free, open-source RSS aggregator and reader written in PHP), OpenCC (traditional-to-simplified Chinese conversion), and Mercury (full-text retrieval). Today I fixed two deployment problems by downgrading TTRSS.

<!--more-->

## The Two Problems

### 1. mercury-parser-api Didn’t Work
The Mercury API fetches full articles from feeds that only provide headlines or summaries. It didn’t work in my deployment using the version from six months ago.

I filed [one issue](https://github.com/HenryQW/mercury_fulltext/issues/28) and [then another](https://github.com/HenryQW/Awesome-TTRSS/issues/460). Nobody replied, and I couldn’t find a fix myself. Since the core features still worked, I let it slide.


### 2. A Failed Database Migration Broke the Latest Upgrade
Someone else [reported this on GitHub](https://github.com/HenryQW/Awesome-TTRSS/issues/463) too. It’s still unresolved, and I ran into exactly the same thing.

## The Fix
Today I upgraded to the latest version. The database migration failed and the whole thing stopped working. Now I had to fix it.

After some experimentation, I settled on downgrading to the version from the start of the year. It doesn’t require a database schema migration, and the Mercury API works too.

```shell
docker pull wangqiru/ttrss:nightly-2023-01-01
```
Then just edit [docker-compose.yml](https://github.com/HenryQW/Awesome-TTRSS/blob/main/docker-compose.yml). Leave the Mercury and OpenCC images on latest. Neither has been updated in ages.

```dockerfile
version: "3"
services:
  service.rss:
    image: wangqiru/ttrss:nightly-2023-01-01
    container_name: ttrss
    ...
```

## One More Thing
While I was at it I moved the deployment from a single-core Azure VM with 1 GB of RAM to my Synology NAS. PostgreSQL is still on Azure.

The single-core machine was painfully slow. Opening a blog took well over ten seconds and often timed out. It’s much faster on the NAS.
