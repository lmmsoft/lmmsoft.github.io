---
title: "My WordPress Blog on Azure"
date: 2015-12-05T17:32:26Z
author: lmm333
categories:
  - 挨踢生涯
tags:
  - wordpress
  - azure
layout: post
lang: en
locale: en
translation_of: '_posts/2015/2015-12-05-wordpress-blog-on-azure.md'
---

## 2015-12-30 Disabled Replace-Google-Fonts

- The site took ages to load. I hit F12 and saw [the request to useso.com](https://fonts.useso.com/css?family=Lato%3A300%2C400%2C700%2C900%2C300italic%2C400italic%2C700italic&amp;subset=latin%2Clatin-ext) timing out.
- [Google's own URL](https://fonts.googleapis.com/css?family=Lato%3A300%2C400%2C700%2C900%2C300italic%2C400italic%2C700italic&amp;subset=latin%2Clatin-ext) now loads even behind the Great Firewall.
- So I deactivated the Replace-Google-Fonts plug-in.

## 2015-12-30 Updated DNS

- Moved DNS from the default, sundns.com, to dnspod.cn.
- Step 1. At sundns.com, change the DNS server to f1g1ns1.dnspod.cn.
- Step 2. At dnspod.cn, add A and CNAME records.
- Step 3. Get the awverify URL from the Azure management page and set it up in dnspod.cn, e.g. awverify.www -&gt; CNAME -&gt; awverify.lmm333wiki.azurewebsites.net. Do this for both the blog and the wiki.

## 2015-12-02 Added an archives page

- Installed the [Archivist](https://wordpress.org/plugins/archivist-custom-archive-templates/) plug-in.
- Customized the archives page in the plug-in settings.
- Added a new page containing [Archivist].

## 2015-04-30 Added view counts to each post

- Installed the latest [wp-postviews](https://github.com/lesterchan/wp-postviews/) plug-in (1.70).
- Edited Contest.php, adding &lt;?php if(function_exists('the_views')) { the_views(); } ?&gt; after &lt;span class=&quot;comments-link&quot;&gt;.

## 2015-02-07 Added Disqus

- Switched the commenting system from Wumii to Disqus. Wumii supports sign-in with Chinese accounts like QQ and Weibo, but hardly anyone commented on my posts there. Disqus is popular on WordPress and GitHub blogs so I decided to give it a try. I didn't lose many comments in the switch.

## 2015-01-31 Speeding things up

- Load times were terrible. I tried all sorts of things and finally tracked the problem down to Google Fonts being blocked by the Great Firewall.
1. Scaled the site up to two cores and 3.5 GB.
1. Enabled “Always On” in the Azure site control panel.
1. Scaled up ClearDB (MySQL) to improve SQL performance. The free plan allows 20 MB total, with 13 MB currently used by the blog and wiki together.
1. Hit F12 and watched the site load. Everything was fine, including the site itself and the photos hosted on Flickr, except that 'fonts.googleapis.com/css?family=Lato' took about 15 seconds and still got blocked by the firewall. My fix was to use [360's CDN](http://libs.useso.com/) and [this guide to slow loading at fonts.googleapis.com](http://www.amznz.com/fonts-googleapis-com-load-slow/), then install and activate a plug-in.

## 2014-09-26 Site icon

- Added Meng's favicon.ico to both the wiki and the blog. Now they have an icon.
- Deployed the icon over FTP. One catch was that the wiki and blog have the same FTP address but different user domains and passwords. File Explorer remembered the wiki username and password, so the first time around I didn't actually update the blog. I thought I was on the blog, haha.

## 2014-04-09 Theme

- Updated WordPress to 3.8.2 following [this introduction](http://blogs.msdn.com/b/azchina/archive/2014/03/03/wordpress-3-8-on-windows-azure-websites.aspx).
- Switched to the **Twenty Fourteen** theme.
- Deactivated **MobilePress**. WordPress 3.8 handles mobile devices well, and view counts and Google Ads data can now be tracked properly on mobile.
