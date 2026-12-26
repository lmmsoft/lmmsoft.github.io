---
title: "Technical Notes on WeChat Bots"
date: 2024-03-01T20:00:00+08:00
author: lmm333
comments: true
published: true
categories:
  - 挨踢生涯
tags:
  - 微信
  - 机器人
layout: post
lang: en
locale: en
translation_of: '_posts/2024/2024-03-01-wechat_robot_technical.md'
---

## In a nutshell

- ChatGPT's arrival sparked a wave of WeChat bots built as wrappers around it. These are my notes from looking into WeChat bots recently. A bit messy. I'll tidy them when I have time.
- Three technical approaches to WeChat chatbots: the WeChat Web API protocol, hooks in the desktop client and accessibility features in the Android client.


## Three approaches

- WeChat Web: protocol/API
- WeChat for PC: DLL hooks
- WeChat for Android: Android Accessibility (including multi-device control)

<!--more-->

## Approach 1. Exploring API protocols

### Q1. Does WeChat have a public chatbot API?

### Q2. If not, what private APIs exist?

### 1. WeChat Web

1. https://wx.qq.com
2. Since late June 2017, integrations based on WeChat Web have faced a high likelihood of login restrictions. Typically you can't sign in to WeChat Web but mobile and other platforms are unaffected. Check by scanning the code at https://wx.qq.com and seeing whether you can sign in.
3. Since 2018 the web API has been unable to create group chats or automatically add members.

```
2017:
For your account security, this WeChat account can no longer sign in to WeChat Web. You can use WeChat for Windows or Mac to sign in on a computer. WeChat for Windows: https://pc.weixin.qq.com WeChat for Mac: https://mac.weixin.qq.com
New accounts: definitely no!
Old accounts: possibly no!
```

#### Reference projects

- https://github.com/littlecodersh/ItChat Well-known WeChat Web protocol framework
- https://github.com/youfou/wxpy Builds on itChat to improve usability

### 2. UnionTech UOS

- Deepin Linux https://www.deepin.org/index/zh
- https://www.chinauos.com/
  ![img.png](/images/2024/2024-03-01-wechat-robot-technical/01_uos.png)

### Q3. Which domestic processors are there and what instruction sets do they use?

```
x86: Hygon licenses from AMD, Zhaoxin from VIA.
Arm: Kunpeng and Phytium use the Arm instruction set under license from the British company Arm.
Loongson uses MIPS.
Sunway uses Alpha.

An introduction
Compatible with x86, ARM, MIPS and SW architectures.
Supports seven domestic CPU brands: Loongson, Sunway, Kunpeng, Kirin, Phytium, Hygon and Zhaoxin.
Partnerships with over 40 domestic computer manufacturers. Adapted for more than 180 models including laptops, desktops, all-in-ones and tablets.
Software: Over 800 apps in the store. Partnerships with more than 300 Chinese software developers including iFlytek, Kingsoft and NetEase. Over 600 commercial desktop applications supported. Seamless migration of common Windows applications via Wine.
Peripherals: Compatible with mainstream printers, scanners, document cameras, card readers, RAID and HBA cards and more. Partnerships with over 80 peripheral manufacturers. Support for more than 1,300 third-party peripherals.
```

![img.png](/images/2024/2024-03-01-wechat-robot-technical/02_cn_os.png)

WeChat support

- Linux: All CPU architectures supported, but problems saving chat history.
- Wine (Windows): CPU constraints limit support to processors such as Phytium, Hygon, Zhaoxin, Intel and AMD.
- Android：

Problems

```
On Linux you currently sign in using Tencent's packaged version of WeChat Web. How painful is this web version to use? Let me tell you.
1. You can't sign in normally. First you have to register your public IP address, organization name or WeChat ID with Tencent. 
2. This version doesn't support voice calls, video calls or saving chat history.

Essentially Tencent added an operating system version check to the WeChat client listed by UnionTech. If it detects an activated copy of UOS you can sign in without joining Tencent's allowlist.
```

WeChat on UOS is just the web version wrapped in Electron. <em>Translation note: Instructions for bypassing sign-in restrictions and related tooling links are omitted.</em>

## Approach 2. WeChat hooks on PC

### Q. Who has experience controlling Windows applications?

A. Windows security engineers, hackers, game cheat developers and others.

![img.png](/images/2024/2024-03-01-wechat-robot-technical/03_cloud_class.png)


## Approach 3. Controlling WeChat on Android

### Q1. Why Android instead of iOS?

### Q2. Have you heard of multi-device control?

### How it works

- Subclass AccessibilityService.
- Listen for system events, service feedback (vibration, speech, sound) and package names (in other words, applications).

### Reference material

- Using accessibility features to grab red packets 🧧
- https://www.cnblogs.com/happyhacking/p/6368888.html

### Reference projects

- TBD

### Requirements

- A specific version of WeChat and a Windows machine

### Auto.js

- https://pro.autojs.org/

![img.png](/images/2024/2024-03-01-wechat-robot-technical/04_auto_js.png)

Introduction

- A JavaScript runtime and development environment on Android with accessibility service support. Aims to be something like JSBox and Workflow.
- Features

```
Easy-to-use automation functions built on accessibility services
Recording and playback from a floating window
A more advanced and powerful selector API for finding, traversing, inspecting and operating on-screen controls. Similar to Google's UiAutomator framework. You can use it for mobile UI testing too.
JavaScript scripting with code completion, variable renaming, code formatting, find and replace and more. Doubles as a JavaScript IDE.
Write interfaces in E4X and package JavaScript into APK files to develop small utilities.
Root access enables more powerful tapping, swiping and recording features and shell commands. Recordings can generate JS or binary files, with fairly smooth playback.
Functions for capturing the screen, saving screenshots and finding colors and images.
Works as a Tasker plugin. Together with Tasker it handles everyday workflows.
Includes a UI analyzer like Android Studio's Layout Inspector for examining hierarchy and bounds and retrieving information about controls.
```

- Main differences from Key Wizard and similar software

```
Auto.js focuses on automation and workflows that make everyday life and work easier. For example muting notifications automatically when a game starts, or starting a WeChat video call with a particular contact in one tap. (A question on Zhihu raised how hard it is for older people to navigate all the steps to video call their children.)
Auto.js has better compatibility. Coordinate-based tools like Key Wizard and Script Wizard often run into screen resolution issues. Auto.js uses controls and avoids that problem.
Most Auto.js tasks don't require root. Only functions for tapping or swiping at precise coordinates need root.
Auto.js also supports building interfaces, so it's more than a scripting tool.
JS to DEX / running Auto.js scripts in an SO library
```

### AutoX.js

- JavaScript automation software that doesn't require root
- http://doc.autoxjs.com/#/
- https://github.com/kkevsekk1/webpack-autojs

### hamibot

- https://hamibot.com/

![img.png](/images/2024/2024-03-01-wechat-robot-technical/05_hamibot.png)

![img.png](/images/2024/2024-03-01-wechat-robot-technical/06_hamibot.png)

## Open questions

- What ways are there to get WeChat chat history for analysis?
- How can we collect articles from WeChat official accounts?


```
## 1. WeChat Web solutions

- itchat
    - Project: https://github.com/littlecodersh/ItChat
    - API list: https://itchat.readthedocs.io/zh/latest/api/ The official docs cover plenty of advanced uses. Worth reading.

- https://github.com/wechaty/wechaty
- The original author on the evolution of Wechaty
    - Videos
        - https://wechaty.js.org/2017/01/06/wechaty-101-presentation/
        - https://v.youku.com/v_show/id_XMjQ3NjUxMjAwOA==.html
        - https://v.qq.com/x/page/l03679h2u9s.html
    - Slides https://docs.google.com/presentation/d/13oUOIEnzdLWO6KZWztD_pMuu22AQ3SIMjk2wp8f-f18/edit?pli=1#slide=id.g1a884bdff6_0_212



- Auto.js (service suspended)
    - Official site: https://pro.autojs.org/
    - Project: https://github.com/clearw5/Auto.js

- Updated version of AutoJS: AutoXJS
    - http://doc.autoxjs.com/
    - https://github.com/kkevsekk1/AutoX
    - https://github.com/kkevsekk1/webpack-autojs
```