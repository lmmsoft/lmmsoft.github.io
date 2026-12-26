---
title: "Fixing Persistent 404s After Changing WordPress Permalinks and Configuring Redirects"
date: 2016-06-30 23:52:58 +0800
comments: true
categories: 挨踢生涯
keywords: 404 cache wordprss link
layout: post
lang: en
locale: en
translation_of: '_posts/2016/2016-06-30-wordpress-404-redirct-cache-plugin.markdown'
---

I lost a lot of time to this tonight. In the end it was a caching issue. Let me get the whole story down.

I'm moving the blog and wanted nicer URLs before setting up redirects. In the WordPress dashboard I changed the permalink structure from domain/title/ to domain/year/month/day/title. To my surprise it didn't work. I remembered it working before. Why now?

Every search result blamed missing redirect rules. I had them and they were correct. I'm on SAE with nginx, so I can't edit .htaccess. Instead I use SAE's own AppConfig and edit config.yaml in the app directory like this.

``` plain
---
name: lmm333
version: 1
handle:
- rewrite: if (!is_file() && !is_dir() && path ~ "^/(.*)") goto "index.php/$1"
```

My configuration was correct, exactly like the solutions online. The home page links all switched to the new format with year, month and day, but clicking still produced a 404. Typing in the old URL without the date worked. I spent ages utterly baffled.

Eventually I thought to look for a cache.

1. I edited the site configuration file to force a refresh. No effect.

2. I looked for a WordPress caching plugin like wordpress-cache. I went through every active plugin. Nothing.

3. Suddenly at the top of the plugin list I noticed something I'd never seen before, “Drop-ins.” I clicked, and sure enough there was a file called object-cache.php, apparently SAE's memcache plugin. I went into wp-content and forcibly deleted the file. Instant cure~!
