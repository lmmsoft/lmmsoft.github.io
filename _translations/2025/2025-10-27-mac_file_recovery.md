---
title: "How I Recovered Accidentally Deleted Photos from a Memory Card on macOS"
date: 2025-10-27T00:00:00+08:00
author: lmm333
layout: post
comments: true
published: true
categories:
- 挨踢生涯
tags:
- MacOS
- 恢复
lang: en
locale: en
translation_of: _posts/2025/2025-10-27-mac_file_recovery.md
---
## In a nutshell

I used PhotoRec on my Mac to recover photos that had been accidentally deleted from a memory card.

<!--more-->

## An accidental format

A few days ago, one of the kids was playing with the camera menu and accidentally formatted the memory card. There were lots of photos on that card that I hadn’t gotten around to backing up. They were all gone.

As soon as I realized what had happened, I pulled the card out. I didn’t want any new pictures overwriting the old files and ruining my chances of getting them back. It was an ordinary TF card. Sure enough, when I plugged it into the computer there wasn’t a single photo on it, just a few initialization files the camera had created automatically.

## Looking for a way to recover the photos

I use macOS, so I started searching for “how to recover a formatted memory card on a Mac.” The sheer volume of ads and sponsored articles was astonishing. Most were for paid software. I tried a few programs and wasn’t happy with any of them. Eventually I came across a free tool that’s been around for years — PhotoRec. It’s part of the open-source TestDisk suite. There’s no charge, just a suggestion that users make a donation to support the project.

## PhotoRec is free and surprisingly powerful

PhotoRec is a command-line recovery tool. It’s in the same family as Disk Drill, which has a graphical interface. Disk Drill is friendlier to newcomers, but the free edition limits you to 500 MB of recovered data and restricts the file types. PhotoRec looks plain, but you get the full set of features for free. If you’re comfortable with the command line, it’s extremely efficient.

## Installing and launching it on macOS

PhotoRec came as a compressed archive. I unpacked it and found several command-line programs inside. The first time I double-clicked to launch it, macOS displayed a security warning and blocked it. I had to open System Settings → Privacy & Security and allow the program to run manually.

On the second launch, the program said it needed root privileges or it might not be able to access the physical disk. I opened Terminal and typed:

```shell
sudo <drag the program here to insert its path>
```

After pressing Return I entered my password to grant permission. The system also brought up dialogs asking for access to all files and so on. Once I confirmed, there was the familiar black command-line screen.

## Recovering the files

PhotoRec is pretty straightforward to use.

Choose a disk. It lists all available disks and partitions, including hard drives, USB drives and memory cards. I selected the TF card.

Choose the file system. The program asked how the card was formatted. Mine was FAT32, so I selected “FAT/Other.”

Choose an output directory. This step matters a lot. Don’t save recovered files back to the same card or you’ll overwrite the original data. I created a new folder in my home directory on the computer and used that as the destination.

Once I’d made those choices, PhotoRec began scanning sector by sector. There wasn’t much in the way of fancy progress graphics, but it was fast. A little over ten minutes later, the scan was done. The output folder now held hundreds of photos and videos, along with a few miscellaneous files.

## How it compared with other tools

Before trying PhotoRec I’d also tried Disk Drill. The interface was easier to use, but in my case the free version only let me preview the files. Actually recovering them would have cost several dozen US dollars. I gave up on Disk Drill and switched to PhotoRec, which gave me almost the same recovery results without costing me a cent.

## What I thought of it

PhotoRec is a good fit for anyone with a little computer experience. It has no graphical interface, but the command-line steps are clear and the recovery results are solid. It works offline and doesn’t force you to pay. The whole process felt a little geeky, but I got back every photo the kids had accidentally erased.

I wrote this little note partly to record how I got through a minor crisis and partly to recommend a practical, refreshingly fair tool. When you think all is lost, PhotoRec just might help you get those precious memories back.

## References

[Synology’s illustrated guide to recovering files accidentally deleted from a Synology NAS with PhotoRec](https://kb.synology.cn/zh-cn/DSM/tutorial/How_can_I_use_PhotoRec_to_recover_files_accidentally_deleted_from_my_Synology_NAS)

[PhotoRec Chinese homepage and download](https://www.cgsecurity.org/wiki/PhotoRec_CN)

[PhotoRec English homepage](https://www.cgsecurity.org/wiki/photoRec)

[TestDisk source on GitHub](https://github.com/cgsecurity/testdisk)
