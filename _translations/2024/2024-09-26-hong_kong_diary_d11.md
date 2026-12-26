---
title: "Hong Kong Diary, Day 11 — A Proxy Back to the Mainland, Smart Homes and Morning Routines"
date: 2024-09-26T12:00:00+08:00
author: lmm333
comments: true
published: true
categories:
- 珊瑚海兔
tags:
- 香港
- 日记
- ipsec
- HomeAssistant
- 米家
- 晨间习惯
layout: post
lang: en
locale: en
translation_of: '_posts/2024/2024-09-26-hong_kong_diary_d11.md'
---
![03_ronalodo.JPG](/images/2024/2024-09-26-hong_kong_diary_d11/03_ronalodo.JPG)
Thursday, September 26, 2024. Sunny.

# 1. An urgent need to get “back home”
In the days since arriving in Hong Kong I've become increasingly convinced I need an internet proxy back to the mainland. Two things in particular have been affecting me.
<!--more-->

- With an overseas IP address I can't watch licensed content on many mainland video sites, particularly live sports like the Chinese Super League and AFC Champions League. Even sports news apps like Zhibo8 hide some animated images and features for overseas IPs. Some news stories open to a blank screen.
- Uploads to services like Baidu Netdisk and Aliyun Drive are throttled in Hong Kong. People online say Hong Kong providers impose all sorts of restrictions on those services to limit bandwidth to the mainland. I can barely download or play files from my drives anymore either. I'm a heavy Baidu Cloud VVIP user. All my phone photos back up automatically. On the mainland I often got 1 Mb/s, but lately backups have been crawling. Often a whole night passes and they're still not done. Speed is near zero or just a few tens of K.

A proxy back to the mainland seems a good way to solve both problems. Watch videos as if I'm on the mainland and speed up cloud storage considerably.

## 2. A bumpy ride setting up the proxy

Back in Shanghai I could get a public IPv4 address and set up a VPN home for Mom using the NAS. Once DDNS was configured, a few clicks in Synology's packages did it. Back in Nanjing they only gave us a public IPv6 address, which made things tricky. Now the NAS has moved to Hong Kong and I need a cloud server.

I bought Alibaba Cloud's special 99-yuan-a-year server. Two megabits of bandwidth with no separate traffic charges. Enough to get by for videos and file uploads. I tried a one-click Trojan setup script first, but some components repeatedly failed to download.

Then I tried a one-click IPsec script. More problems, but after some fiddling I finally got it working. One snag was the security group created by the ECS quick setup. The default port options only allowed TCP. I had to create one manually to choose UDP. Also the username and password changed when the container restarted, which took a bit of configuration. In the end I pointed a subdomain at the server, ran the one-click script in a container, found the username and password in the logs and opened the necessary UDP ports. With a proxy back to the mainland I can now use domestic sports and video sites normally when needed. In theory Baidu Cloud should reach 2M/8 = 250 KB/s. In practice it's between 50 and 100. Maybe Alibaba Cloud servers face some of the same restrictions as Aliyun Drive. Usable, anyway.

## 3. A few smart home connection hiccups

Today I also got several smart ceiling lights online at home. Mom bought Mijia ceiling lights from the 350 and 450 series. Theoretically they support HomePod directly. Just scan the activation code in the manual to connect. But we lost some of the manuals during installation and even the ones we had wouldn't pair. Frustrating.

I had to connect them to Mijia first and planned to set things up in Home Assistant from there. One light stubbornly refused to connect and then stopped lighting up altogether. After a wait and cycling the circuit breaker it came back. Three of the four lights are online now. One still won't connect. A shame to leave the job half finished!

![02_messi.JPG](/images/2024/2024-09-26-hong_kong_diary_d11/02_messi.JPG)

## 4. Sea Bunny's tears

Sea Bunny cried a lot today. Coming home from school at noon she cried all the way from the stop where Grandma picked her up. She cried at nap time, cried when they went out to play and cried again at dinner back home. Grandma thinks Sea Bunny needs practice handling disappointment. Maybe Coral got a sticker and Sea Bunny didn't. Hard to tell why she was crying. In the end we resorted to TV to keep them occupied at dinner. A LEGO cartoon about toy robots on Netflix on Apple TV finally settled them. I only just discovered LEGO has animated series too. That's how you should expand a franchise! How did I never hear about them on the mainland?

## 5. A Stanford professor's morning routine

Today I also looked into the morning routine of Stanford neuroscience professor Andrew Huberman. First thing on waking he drinks a glass of plain water, then a glass of water with sea salt. Next he walks outside for ten to fifteen minutes without sunglasses to let sunlight reach his eyes and wake his body up. Then a cold shower for conditioning. He waits an hour or two after getting up for coffee, then fasts for a long stretch to stay productive, eating five hours after waking.

Lots of people on YouTube swear by this routine and report results after trying it. Others think it only suits single men because married parents and employees have little control over their time. Someone like Huberman who runs his own media operation can get by with ninety minutes of high-quality research a day, but it's hard for people with fixed office hours. I like the schedule. Working remotely gives me more freedom now and the school run already gives me ten minutes of sunlight every morning. The basics are in place. Maybe I'll try it sometime.