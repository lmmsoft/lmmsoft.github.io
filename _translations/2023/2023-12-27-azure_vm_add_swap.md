---
title: "Adding Swap to Improve Performance on a Free Azure VM"
date: 2023-12-27T12:00:00+08:00
author: lmm333
comments: true
published: true
categories:
- 挨踢生涯
tags:
- Azure
- VM
layout: post
lang: en
locale: en
translation_of: '_posts/2023/2023-12-27-azure_vm_add_swap.md'
---

Azure’s free VM comes with one core, 1 GB of RAM, and no swap by default. A gigabyte really isn’t enough. Apps get killed.

Since the disk is an SSD, adding a modest amount of swap should help make better use of physical memory and keep apps from getting killed, with relatively little performance overhead.

I added 2 GB of swap to my 1 GB VM. It’s running well so far. It’s been ages since any of the apps I launch directly from the command line got killed.

<!--more-->

To add swap to an Ubuntu VM on Azure, follow these steps:
1. Use `sudo fallocate -l [size]G /swapfile` to create a swap file of the desired size. For example, to create a 2 GB file:

```bash
sudo fallocate -l 2G /swapfile
```
3. Set the permissions with `sudo chmod 600 /swapfile`.
3. Set up the file as a swap area with `sudo mkswap /swapfile`.
4. Enable it with `sudo swapon /swapfile`.
5. Add `/swapfile none swap sw 0 0` to `/etc/fstab` to load the swap file automatically at boot.

The main point of adding swap is to use some disk space as virtual memory when physical memory runs short, keeping the OS from killing programs.

The **advantage** is better use of physical memory. The **downside** is a performance hit, since disk access is much slower than RAM.

In general, a little extra swap helps keep the system stable. Too much can slow it down.

As a rule of thumb, swap should be at least as large as physical memory so the entire contents of RAM can be dumped to swap if memory runs short.

I’d recommend roughly as much swap as RAM. For example, with 1 GB of RAM, try 1 or 2 GB of swap.
