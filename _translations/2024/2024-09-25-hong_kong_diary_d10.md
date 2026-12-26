---
title: "Hong Kong Diary, Day 10 — Tinkering with HomeKit, Home Assistant, Apple TV, and Xiaomi Home"
date: 2024-09-25T12:00:00+08:00
author: lmm333
comments: true
published: true
categories:
- 珊瑚海兔
tags:
- 香港
- 日记
- HomeAssistant
- 米家
layout: post
lang: en
locale: en
translation_of: '_posts/2024/2024-09-25-hong_kong_diary_d10.md'
---
![00_jacky_chen.JPG](/images/2024/2024-09-25-hong_kong_diary_d10/00_jacky_chen.JPG)
Wednesday, September 25, 2024

I’ve been in Hong Kong a little over a week. Over the last few days I’ve managed to get the smart devices at home talking to one another. It’s amazing how cheerful a little extra convenience can make you. We now have Tuya, Apple Home, Xiao Ai, Tmall Genie, and more, all working together to brighten up daily life.

<!--more-->

## Tuya Smart Plugs with UK Sockets

Our rental came with old-fashioned all-in-one window air conditioners. No remotes, just rotary switches like the ones on a microwave. They’re awkward to operate. I thought a smart plug might make life easier by letting me schedule on and off times, say an automatic shutoff at two in the morning.

I took a few wrong turns at first. My original plan was to reuse my mainland-standard smart plugs by converting Hong Kong’s UK-style socket to a mainland one, plugging in the smart plug, then converting back to a UK socket for the air conditioner. That was an awful lot of fuss and the thought of three adapters in series worried me. Then I discovered you can buy UK-style smart plugs on the mainland for under 40 yuan each. Once I’d had them forwarded to Hong Kong I just plugged them in, connected them, and they were ready to use. So handy! They use Tuya Smart’s technology. Tuya’s R&D team is in Huace Center, just a five-minute walk from my home in Hangzhou.

![01_pa_kui_ao.JPG](/images/2024/2024-09-25-hong_kong_diary_d10/01_pa_kui_ao.JPG)

## HomeKit and Home Assistant 🔗

With so many smart devices, juggling a pile of apps was a pain. Mom and I both use iPhones, so I wanted to bring everything into Apple HomeKit.

Luckily I have a NAS, so I set up the open-source Home Assistant on it. It went smoothly. Just start it up with Docker. It’s a powerful tool too. I soon had our Tmall Genie, Xiao Ai, several Xiaomi smart lights, and other devices connected with very little trouble. Now I can use Siri to control things around the house by voice. Say “Turn off the bedroom air conditioner every morning at four,” for instance, and it creates a daily automation for me.

## Apple TV as a Home Hub

Once everything was connected I created a home, only to find I couldn’t share it with my family. Even setting up Family Sharing didn’t help. A little searching turned up the reason. The latest version of HomeKit no longer supports the iPad as a home hub. You need a HomePod or Apple TV, and you have to have a hub to share devices.

We happened to have an Apple TV too. It took a little special configuration. I signed in with a mainland account as the primary user and an overseas account as a secondary user. (Our iCloud family group is on the mainland service, but there are hardly any usable apps on the mainland version of Apple TV.) That let us use the Apple TV as a home hub and share devices with the family.

Now we can turn the air conditioners on and off from Control Center on our phones or by voice with Siri, and set timers too. It’s wonderfully convenient.

## More Devices

There’s also a Xiao Ai speaker with an infrared remote in the bedroom. It can connect to devices that support Bluetooth remote control, such as electric fans. The ceiling light has a 2.4 GHz switch. Later I could spend a few dozen yuan on a wireless Bluetooth switch to work with it. Finally I’d like to integrate the living room Tmall Genie more closely into this smart home setup and make things even easier.

![04_yao_ming.jpg](/images/2024/2024-09-25-hong_kong_diary_d10/04_yao_ming.jpg)

## Taking the Household Digital

Watching sports like the Chinese Super League is awkward in Hong Kong. The mainland streams won’t play because my IP address is in the wrong place. I’m planning another attempt at setting up a proxy back to the mainland using an Alibaba Cloud server. Our Hong Kong broadband is unrestricted. It came with a fixed public IP, and with DDNS it’s easy to access things from outside. Speeds are decent and the ports aren’t blocked.

Now my NAS can connect directly to services all over the world too. Time for some more tinkering to make our little household a little more digital and a little smarter. I’m looking forward to even better days ahead, full of pleasant surprises and small conveniences!