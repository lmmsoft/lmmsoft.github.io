---
title: "Fixing the Synology Web Clipper Login Issue"
date: 2023-01-11T20:00:00+08:00
author: lmm333
comments: true
published: true
categories:
- 挨踢生涯
tags:
- 群晖
- Synology
layout: post
lang: en
locale: en
translation_of: '_posts/2023/2023-01-11-fix_synology_web_clipper_login_issue.markdown'
---

### English Version:

I met login issue when Synology Web Clipper plugin(for DS Note) was auto upgraded to lastert version(v3.0.116) by Chrome browser on Dec 2022.

Many users met the same issue and comment on chrome webstore, but no official reply yet.

I think it was because of the newest v3 release, so I tried to delete latest v3 version and install an old v2 version, it works~!

You can download v2.0.111 crx file which was released on June 2022 by this [link](https://www.crx4chrome.com/go.php?p=305957&i=pcfbfimijgibligmbglggnbiobgjgmbk&s=zs9xSBGT8DO2s&l=https%3A%2F%2Ff6.crx4chrome.com%2Fcrx.php%3Fi%3Dpcfbfimijgibligmbglggnbiobgjgmbk%26v%3D2.0.111), or find more versions from this [page](https://www.crx4chrome.com/history/10755/).

Have a good day~!

### Translated from the Chinese version

Lately (December 2022) I've been unable to sign in to Synology Web Clipper, the extension for saving web pages to Synology DS Note. Even people who were already signed in can't clip pages anymore. It's completely unusable.
<!--more-->
I checked the Chrome Web Store and found lots of people reporting the same thing in Chinese, English, Russian and other languages. Clearly I wasn't alone.

The reviews didn't offer a solution, so I investigated on my own. My prime suspect was v3.0.116, released on December 30, 2022!

Digging through the release history, I found v3.0.115 from December 25, 2022, preceded by v2.0.111 from June 13, 2022.

The jump from v2 to v3 probably involved a major upgrade. Chances are that's where things broke!

My guess is that the Christmas Day release had a bug and they put out a fix on December 30. It didn't quite work, but the developers left for the New Year holiday. Meanwhile Chrome updates extensions automatically, so lots of users were affected.

I tried rolling back to v2.0.111 and signed in successfully!

Download v2.0.111 from [this link](https://www.crx4chrome.com/go.php?p=305957&i=pcfbfimijgibligmbglggnbiobgjgmbk&s=zs9xSBGT8DO2s&l=https%3A%2F%2Ff6.crx4chrome.com%2Fcrx.php%3Fi%3Dpcfbfimijgibligmbglggnbiobgjgmbk%26v%3D2.0.111). First remove the latest extension in Settings, then drag the downloaded crx file into the browser to install it. It worked for me!

You can also look [here](https://www.crx4chrome.com/history/10755/) for other older versions to try.

Hope this solves your problem ^^ If it worked, please leave a comment or a like below. Thanks!

### My comments on Chrome App Store:

If you meet login issue after 2022-12, you can try to downgrade to previous version. Please refer my post for solution and download link: https://lmmsoft.github.io/fix_synology_web_clipper_login_issue/
If you started having trouble signing in after the end of 2022, the new version is probably to blame. Here's my fix: https://lmmsoft.github.io/fix_synology_web_clipper_login_issue/

