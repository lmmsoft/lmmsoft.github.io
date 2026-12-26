---
title: "Now Hackers Have Held My Data for Ransom Too"
date: 2024-05-28T12:00:00+08:00
author: lmm333
comments: true
published: true
categories:
- 挨踢生涯
tags:
- 黑客
- 数据库
layout: post
lang: en
locale: en
translation_of: '_posts/2024/2024-05-28-hacked_for_ransom.md'
---
![hacked.png](/images/2024/2024-05-28-hacked_for_ransom/hacked.png)

## In a nutshell
I've seen plenty of stories online about hackers demanding ransom. I never thought today would be my turn!
<!--more-->

## What happened

This morning Mom woke up to find that an open-source tool I'd set up wasn't working. It was holding up her research, so she asked me to fix it right away.

I tried it and sure enough, it was down. First I logged in to the remote virtual machine. The services were running normally.

Then I tried the admin page and couldn't sign in. The password couldn't have changed, so I suspected the database.

![log.png](/images/2024/2024-05-28-hacked_for_ransom/log.png)

The database container logs were full of messages like `[Warning] Access denied for user 'Test'@'94.232.45.152' (using password: YES) `. The IP addresses varied but the attempts came in a concentrated burst, one a second. I looked up a few of the IPs. Denmark 🇩🇰, the Netherlands 🇳🇱, Belarus 🇧🇾 and elsewhere. It looked like a brute-force attack.

I connected to MariaDB using DataGrip. The connection worked, but the tables were gone. Had the database been corrupted?

I refreshed the connection and spotted an extra database called README_TO_RECOVER_TNA. That didn't look good!

It had one table called README. I opened it and found a single row (I've hidden the attacker's details).

![db.png](/images/2024/2024-05-28-hacked_for_ransom/db.png)

```
I have backed up all your databases. To recover them you must pay 0.007 BTC (Bitcoin) to this address: xxx . Backup List: XXX. After your payment email me at xxx@airmail.cc with your server IP (20.x.x.x) and transaction ID and you will get a download link to your backup. Emails without transaction ID and server IP will be ignored. 
```

The attacker claimed to have backed up my data. Pay 0.007 bitcoin and email the relevant details, and I'd get a link to download the backup.

At today's price of 68,000 USDT per bitcoin, that's about 476 USDT, roughly 3,500 yuan.

## What to do and what I learned
1. Should I pay? No. There's no guarantee I'd get a download link. I might just get scammed again.
2. Do I have backups? No.
3. Did I lose much? No, just a small amount of usage data from some open-source software. Nothing too important. I can live with rebuilding the service.
4. Why did I get hit? Mainly because I used **the default password in the open-source project's tutorial** when setting up the service. I actually started with a custom password, but ran into connection issues. Switching back to the default worked, so I left it at that.
5. A lucky break. Managed cloud databases are expensive, so I'd recently been planning to move all my data into this self-hosted database running in a container on the VM. Thank goodness I was lazy and kept putting it off. The losses would have been devastating.
   There's a reason cloud providers charge what they do. A few clicks get you security and backups. Hosting it yourself saves money but takes a lot of learning and tinkering. Even if AI cuts the study time, there's still plenty of fiddling around to do!
6. Next up, I have several other personal databases, quite a few of them wide open. Time to add backups, change passwords and ports, and step up security!

What would you do in my shoes? Got a better approach? I'd love to hear it in the comments!
