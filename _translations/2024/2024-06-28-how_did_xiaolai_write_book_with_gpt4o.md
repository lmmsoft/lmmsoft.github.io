---
title: "Li Xiaolai Has Another Book Out! How He Wrote It with GPT-4o in One Day for Just $18"
date: 2024-06-28T12:00:00+08:00
author: lmm333
comments: true
published: true
categories:
- 挨踢生涯
tags:
- GPT
- 写书
layout: post
lang: en
locale: en
translation_of: '_posts/2024/2024-06-28-how_did_xiaolai_write_book_with_gpt4o.md'
---
![img.png](/images/2024/2024-06-28-how_did_xiaolai_write_book_with_gpt4o/img.png)

![img_1.png](/images/2024/2024-06-28-how_did_xiaolai_write_book_with_gpt4o/img_1.png)

![img_3.png](/images/2024/2024-06-28-how_did_xiaolai_write_book_with_gpt4o/img_3.png)

![img_2.png](/images/2024/2024-06-28-how_did_xiaolai_write_book_with_gpt4o/img_2.png)

![img_4.png](/images/2024/2024-06-28-how_did_xiaolai_write_book_with_gpt4o/img_4.png)

Li Xiaolai recently released a free e-book, Common American Idioms, to quite a bit of attention on Weibo. Astonishingly, he says he wrote it with GPT-4o in just one day for $18.

Curious about how he got the book out, I dug into the project Xiaolai open-sourced on GitHub. The book, audio and full code are all there.
<!--more-->
The code is written in Python in a Jupyter Notebook, so you can see results as it runs. There are a little over a hundred lines in all. Judging from the detailed comments, I suspect GPT-4 helped write the code too.

The input file is called “idioms.txt.” One idiom per line, A to Z, 1,355 lines in all.

The code reads the idioms line by line and calls GPT-4o for each one. The model returns examples, an explanation, the idiom's origins in American history and culture, and three example sentences in American English in a specified format. Put the entries together and there's the whole book, available both on the web and as an e-book.

Here's the prompt.
```
You're my English coach. I'll give you a numbered idiom. Help me translate it into a suitable explanation in Chinese.
Then explain where the idiom comes from and when to use it.
Next, give me three example sentences in American English using the idiom. Stick to everyday vocabulary and keep them fairly short.

[Overall Rules to follow]
1. Do not compress your responses.

Use the following Markdown example as your output format (follow the Overall Rules to follow).
Pay particular attention to getting the span and audio HTML tags right. Leave one space between the outside of curly quotation marks and adjacent Chinese characters.

"""
## 1. 9-to-5 

**Meaning**

“Nine to five” or “regular working hours.”

The phrase comes from the standard working day of 9 a.m. to 5 p.m., also the working hours prescribed under labor law. Today “9-to-5” has become a set expression for a regular workday and the routine and typical schedule that go with it.

This phrase originates from the standard working hours, from 9 AM to 5 PM, which are also the legally defined work hours. In modern society, "9-to-5" has become a fixed expression to describe a regular workday, indicating such a working routine and general schedule.

**Examples**

- <span lang="en">She works a typical *9-to-5* job at an office.</span> <span lang="cn">She works a typical nine-to-five office job.</span><audio controls><source src="audio/001.1.mp3" type="audio/mpeg"></audio>
- <span lang="en">I'm tired of the *9-to-5* grind and want a more flexible schedule.</span> <span lang="cn">I'm tired of the nine-to-five grind and want a more flexible schedule.</span><audio controls><source src="audio/001.2.mp3" type="audio/mpeg"></audio>
- <span lang="en">Not everyone is suited for a *9-to-5* routine.</span> <span lang="cn">A nine-to-five routine doesn't suit everyone.</span><audio controls><source src="audio/001.3.mp3" type="audio/mpeg"></audio>
"""
```
![img_5.png](/images/2024/2024-06-28-how_did_xiaolai_write_book_with_gpt4o/img_5.png)


For the audio, he used OpenAI's tts-1 model to read each idiom's three example sentences. The model offers six voices. He picked one at random each time to vary the readings. Embedding the audio in the web pages turned the book into an audiobook. You can play any example whenever you like.

After generating the clips he also combined them in groups of ten, adding transition sounds at the boundaries to make MP3s around five minutes long for listening practice.

Even better, Xiaolai thoughtfully added metadata to each audio file, including the composer (himself), album, genre and even cover art. It makes the MP3s much easier to use.

![img_6.png](/images/2024/2024-06-28-how_did_xiaolai_write_book_with_gpt4o/img_6.png)
![img_7.png](/images/2024/2024-06-28-how_did_xiaolai_write_book_with_gpt4o/img_7.png)

Judging by the timestamps on his Weibo posts, he spent an hour writing code on day one, let the model calls run overnight to generate the entire book and audio, then posted on Weibo the next morning…

TBD — The spirit of sharing and collaboration

Publishing an English book in a day sounds impossible at first. Thanks to Xiaolai's willingness to share all his code openly on GitHub, we can take his writing process apart. Once you see how it works, it's surprisingly straightforward.

We could adapt his approach and code to write books of our own too.

Technology really is changing the way we create things. Li Xiaolai's experiment gives us a glimpse of AI's enormous potential for language learning and writing books. At the same time, it raises questions worth discussing about creating work this way.
What do you think? Let's talk in the comments!

TBD：
- Post it myself
- Share on Shengcai
- Post in various groups