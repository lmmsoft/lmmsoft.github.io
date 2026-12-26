---
title: "Shanghai Telecom, a Public IP and a Home NAS — Getting Admin Access and Setting Up DMZ Forwarding"
date: 2023-03-12T00:00:00+08:00
author: lmm333
comments: true
published: true
categories:
- 挨踢生涯
tags:
- 群晖
- nas
- 电信
layout: post
lang: en
locale: en
translation_of: '_posts/2023/2023-03-12-china_telecommunication_shanghai_public_ip.md'
---

I recently brought my Synology NAS from Hangzhou to Shanghai. After some tinkering I finally got a public IP working for the NAS. Here are my notes.

## The problem
I've got a genuine Synology NAS. I'd configured a DDNS name like xxx.i234.me in its settings. After the move that name stopped working.

That left QuickConnect as my only way to reach the NAS from outside. QuickConnect has limited functionality. As I understand it, it can only map what's running on ports 5000/5001. That ruled out a lot of other fun stuff~ I needed a public IP to fix this.


## How I got a public IP
<!--more-->
- According to the guides, just call 10000 and ask to have it enabled.
- I called 10000 to report a broadband fault. The automated system reset the broadband settings over the phone (obviously no help in my case), then arranged a technician visit.
- The technician calls before coming over. I told him he could skip the visit and just do two things remotely.
  - First, help me get the superadmin password for my optical network terminal (ONT).
  - Second, enable a public IP.
- He was very helpful. He sent me the ONT superadmin password right away and the public IP took effect immediately. I didn't even have to restart the router. 
- He then tactfully asked me to contact him by WeChat or phone in future instead of calling the fault line. Fault reports cost him money…

## Using the public IP
- Once you have a public IP, configure port forwarding and you can access NAS services with public IP:port.
- The public IP changes, so you'll want DDNS too. Synology's free xxx.i234.me domain and DDNS service are easy to remember and use~ Set them up under Control Panel → External Access → DDNS.

## Getting the superadmin password and what it's for
- My ONT is a Huawei HG8245.
- I used a similar ONT at home in Hangzhou. The password format changed over time.
- Usually you can get the superadmin password by asking the technician or calling customer service.
  - *Translation note: Password details and links to password-cracking guides have been omitted.*
   
- Signing in as superadmin gives you a much wider range of ONT settings.
- The most useful one for me is DMZ. Like port forwarding, it can expose a port on the local network through a public port so I can reach my NAS.
  - A regular administrator can configure port forwarding, but you have to configure each port separately. That's tedious even for Synology's defaults, 5000 and 5001. Every new service needs its own setting too.
  - DMZ requires superadmin access but only needs setting up once. For instance, send all incoming requests to 191.168.1.2. Whatever the port, forward straight to the same port on that machine. No more individual setup.
  - The downside is that it only forwards to one machine. With several machines you have to configure forwarding separately for each port on each one.

## Blocked ports
- China Telecom blocks ports 80 and 443 by default. If you need them, getting them opened through normal channels is extremely difficult.
- A WeChat official account backend needs port 80 or 443. When I set mine up I couldn't receive messages no matter what I tried. Only later did I realize the blocked ports were the problem.
- Solutions
  - Use port forwarding and choose ports other than 80/443, such as 8000/8443. (8080 seems to be blocked too.)
  - If you absolutely need 80 you can use a tunnel such as frp or ngrok. The request goes to port 80/443 on an external IP or site and then gets forwarded back to a different port on the local network.

## Finally
Here's a good guide I'd recommend, [Getting a Public IP from Shanghai Telecom, Bridging the ONT, IPTV Support and Whether It Slows Things Down](https://aray.cn/archives/14135).

## Update, January 9, 2024 — NAT loopback
After enabling the public IP, configuring DMZ forwarding and finally enabling Synology's built-in DDNS, I could use a domain name and port to reach services on the NAS.

Then I ran into a problem. From outside the network I could access NAS services using the domain name and port. From inside the network the same combination failed. I had to use the local address and port.

For instance, from outside I can reach the Synology DSM admin interface at http://xxx.i234.me:5000 but on the local network http://xxx.i234.me:5000 fails. I have to use http://192.168.1.x:5000 instead.

A bit of searching turned up the key term “NAT loopback.” The router doesn't support NAT loopback, so devices inside can't reach local services through their public domain name.

I found an excellent [article](https://www.yangge.net/1193.html) covering three solutions.

1. **Edit the hosts file**
> Map the domain name directly to the internal IPv4 address to force local resolution. It's easy to set up, but you have to do it on every device and it only suits devices that stay put. Fine for a desktop at home, awkward for a laptop you take out.
2. **Configure port loopback on the router**
> The catch is that your router has to support it. I couldn't find a setting on my China Telecom ONT, a ZTE ZXHN F450A.
3. **Local DNS**
> Use Synology's built-in application to set up local DNS and add name resolution rules. Then change DNS on your laptop or phone. Choose the local DNS server first and a public DNS server like 114.114.114.114 or 8.8.8.8 second. Now you can use the domain name to reach local services from inside. The drawbacks are configuring devices individually and possible disruption when the Synology restarts.
