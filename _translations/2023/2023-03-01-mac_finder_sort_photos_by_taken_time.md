---
title: "How Do I Sort Photos by Date Taken in Finder on a Mac?"
date: 2023-03-01T12:00:00+08:00
author: lmm333
comments: true
published: true
categories:
- 挨踢生涯
tags:
- mac
- finder
layout: post
lang: en
locale: en
translation_of: '_posts/2023/2023-03-01-mac_finder_sort_photos_by_taken_time.md'
---
When organizing photos, you often want to sort them by the time they were taken.

That's easy on Windows. Customize the columns in File Explorer and you can sort by the date and time recorded in each photo's Exif data.
![windows](/images/2023/2023-03-01-mac_finder_sort_photos_by_taken_time/mac_finder_sort_photos_by_taken_time_1.png)

macOS has sorting too, but very few column options. You can sort by file creation time, with no option for the Exif capture time.

Here's the problem. When you copy photos to your computer, the creation time can reflect when the file was copied instead of when you took the picture.
![mac](/images/2023/2023-03-01-mac_finder_sort_photos_by_taken_time/mac_finder_sort_photos_by_taken_time_2.png)


So is there a built-in way to sort photos by date taken in Finder on macOS?
<!--more-->
After some searching, my conclusion is **no!**

You can use the Photos app. If you want to stick with Finder, you'll need a third-party tool!

![app](/images/2023/2023-03-01-mac_finder_sort_photos_by_taken_time/mac_finder_sort_photos_by_taken_time_3.png)

My free pick is EXIF Renamer.
- Official site: [https://www.qdev.de/?location=mac/exifrenamer](https://www.qdev.de/?location=mac/exifrenamer)
- Download: [https://www.qdev.de/download.php?file=ExifRenamer.dmg](https://www.qdev.de/download.php?file=ExifRenamer.dmg)
![app_setting](/images/2023/2023-03-01-mac_finder_sort_photos_by_taken_time/mac_finder_sort_photos_by_taken_time_4.png)

Features (in a nutshell, tiny but fully equipped)
- Free
- Customizable filenames. I use [time + original filename].
- Batch renaming
- Drag and drop

Here's my format string.
> %P%Y-%M-%D_%h-%m-%s%S_%o%C%F

That gives me prefix_year-month-day_hour-minute-second_suffix_oldfilename.extension.


References
- https://discussions.apple.com/thread/251162651
- https://meta.appinn.net/t/topic/24837
- https://www.qdev.de/?location=mac/exifrenamer
- https://blog.andylain.com/2022/05/mac-exif-renamer.html
