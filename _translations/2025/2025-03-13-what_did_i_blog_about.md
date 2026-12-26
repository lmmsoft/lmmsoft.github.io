---
title: "What Have I Written About in 400 Blog Posts?"
date: 2025-03-13T12:00:00+08:00
author: lmm333
comments: true
published: true
categories:
- 我的总结
tags:
- 博客
- ChatGPT
- AI
layout: post
lang: en
locale: en
translation_of: '_posts/2025/2025-03-13-what_did_i_blog_about.md'
---

## How this started

I'm approaching 400 blog posts (this is actually number 397). I enjoyed the topic roundups in [What Have I Blogged About?](https://blog.douchi.space/what-did-i-blog-about/) and [What Fields and Topics Has Tumutanzi Followed These Past 18 Years?](https://tumutanzi.com/archives/17322). I especially liked the efficient trick of putting hundreds of post titles into a plain text document and feeding it to AI to extract the main keywords. I wanted to try an analysis of my own.

## Overview
Here's ChatGPT's take on me first. Feels pretty accurate~

```
Travel — Lunar New Year road trips, travel experiences and guides for Dongguan, Shenzhen, Hong Kong and elsewhere.
Life — Activities with children, family life, shopping, cultural experiences, daily life in Hong Kong and more.
Education — Hong Kong kindergarten interviews, children's education, family education planning and more.
Technology — Applications of DeepSeek, AI tools, smart homes and other technologies.
Health — Fitness, weight loss, physical training, sports days and more.
Culture — Museum visits, book fairs, concerts and other cultural events.
Finance — Cross-border financial matters such as document renewal in Hong Kong, visas and international driving permits.
Sports — Marathons, triathlons, football matches and more.
Career — Career planning, workplace experiences, data engineering and more.
Food — Dining experiences, local specialties and meals on the road.
Tech tools — Artificial intelligence (AI) applications, smart devices, software tools and more.
```

<!--more-->

## Getting the data

Here's how I did the analysis.

[lmmsoft.github.io/archives](https://lmmsoft.github.io/archives/) is my archive page. All my post titles are there and I can extract them from the page source.

I used Kimi with the prompt ```Write some JS to run in the browser console that outputs a JSON list of posts including dates and titles. Here's the page's HTML format:``` plus some of the source. Context limits kept me from pasting the whole page but the structure repeats, so the AI had enough to spot the pattern.

The output was roughly like this, in JSON. A few minor issues. For instance the link URLs weren't decoded so I got hard-to-read sequences like ```%E6%88```.
```json
[
  {
    "date": "2025-02-03",
    "title": "Year of the Snake Road Trip, Day 10 — Dongguan–Shenzhen–Hong Kong. DeepSeek Teaches Me to Pack, Picking Up a Stay Permit in Futian and a New Way Back to Hong Kong",
    "link": "/snake_spring_d10_dongguan_to_hongkong/"
  },
  {
    "date": "2025-02-02",
    "title": "Year of the Snake Road Trip, Day 9 — Jiangmen–Shunde–Dongguan. China Qiaodu Museum of Overseas Chinese and Dongguan Guest House",
    "link": "/snake_spring_d9_jiangmen_to_dongguan/"
  }
]
```

Sample code
```js
// Get dates and titles for all posts on the page
const articles = document.querySelectorAll('article.post-content time');
const articleList = [];

articles.forEach((timeElement) => {
  const date = timeElement.textContent.trim(); // Get date
  const titleElement = timeElement.nextElementSibling; // Get title element
  const title = titleElement.textContent.trim(); // Get title
  const link = titleElement.getAttribute('href'); // Get link

  // Decode the link to make it more readable
  const readableLink = decodeURIComponent(link);

  articleList.push({
    date: date,
    title: title,
    link: readableLink
  });
});

// Output the list of posts as JSON
console.log(JSON.stringify(articleList, null, 2));
```

Here's where I went wrong. Following my usual data processing habits I asked for JSON and fed that to the model, only to find it introduced a lot of noise. JSON suits programmatic processing. For analysis by a language model, plain text works better.

My revised prompt went something like ```Modify the JS to output just the titles, one per line, all in one go.``` 

Sample code
```
// Get all post titles on the page
const titles = document.querySelectorAll('article.post-content a');

// Extract the title text into an array
const titleList = Array.from(titles, (titleElement) => titleElement.textContent.trim());

// Output all titles separated by line breaks
console.log(titleList.join('\n'));
```

Sample output
```
Year of the Snake Road Trip, Day 10 — Dongguan–Shenzhen–Hong Kong. DeepSeek Teaches Me to Pack, Picking Up a Stay Permit in Futian and a New Way Back to Hong Kong
Year of the Snake Road Trip, Day 9 — Jiangmen–Shunde–Dongguan. China Qiaodu Museum of Overseas Chinese and Dongguan Guest House
Year of the Snake Road Trip, Day 8 — Maoming–Kaiping–Jiangmen. New Year Calligraphy Homework, Traffic in Western Guangdong, Kaiping Watchtowers and Welcoming the God of Wealth
Year of the Snake Road Trip, Day 7 — Maoming. China's First Beach, Maoming Museum and Atour Hotel
Year of the Snake Road Trip, Day 6 — Nanning–Maoming. Money Trees, Qingxiu Mountain and Family Games on the Road
Year of the Snake Road Trip, Day 5 — New Year in Nanning. Lion Dances, Three Streets and Two Alleys, Local Food, Cycling Across Town, Langxi Night Market and Molten Iron Fireworks
Year of the Snake Road Trip, Day 4 — Qinzhou–Nanning. Qinzhou Old Street and New Year's Eve Dinner at the Renaissance
Happy New Year! I Used DeepSeek to Write Greetings and Have Three Red Packet Covers for You
。。。
```

Now I had all the titles and could start analyzing them.


## AI analysis

I tried each prompt from the original post with Kimi (poor results) and Gemini (so-so). In the end GPT-4o gave me a pretty good response. I tweaked the prompt too. Initially I just asked for keywords and got completely the wrong format. Only when I gave it the original post's example format did I get what I wanted.

Sample prompt

```
Below are blog post titles. Please extract the main keywords following the format below.

Example format
Travel — Road trips, coastal visits and national park travelogues.
Bitcoin — Frequent mentions of investing in BTC, its value, uses and experiences with cryptocurrency.
Blogging — Principles of blog writing, advertising techniques, improving page speed and more.
Internet — Online content, free services, cybersecurity and more.
Finance — Decentralized finance, currency depreciation, wealth management and more.
Technology — Building websites, cloud storage, hardware wallets and more.
Life — Travel safety, dining experiences, family life and more.
Education — Chinese schools, experiences of education in Belgium and more.
Health — Healthcare coverage, free medical care, checkups and more.
Culture — Book reviews, poetry, comparisons between cultures and more.

Original titles
。。。
```

ChatGPT output
```
Travel — Lunar New Year road trips, travel experiences and guides for Dongguan, Shenzhen, Hong Kong and elsewhere.
Life — Activities with children, family life, shopping, cultural experiences, daily life in Hong Kong and more.
Education — Hong Kong kindergarten interviews, children's education, family education planning and more.
Technology — Applications of DeepSeek, AI tools, smart homes and other technologies.
Health — Fitness, weight loss, physical training, sports days and more.
Culture — Museum visits, book fairs, concerts and other cultural events.
Finance — Cross-border financial matters such as document renewal in Hong Kong, visas and international driving permits.
Sports — Marathons, triathlons, football matches and more.
Career — Career planning, workplace experiences, data engineering and more.
Food — Dining experiences, local specialties and meals on the road.
Tech tools — Artificial intelligence (AI) applications, smart devices, software tools and more.
```

Gemini output
```
Travel — Year of the Snake road trip accounts covering Dongguan, Shenzhen, Hong Kong, Jiangmen, Shunde, Maoming, Kaiping, Qinzhou, Nanning, Yangjiang, Hailing Island and other places.
Hong Kong — Many posts about everyday life in Hong Kong, including training for the HK100 and HK50, visiting exhibitions, family activities and dining experiences.
Parenting — Repeated mentions of outings with the children in Hong Kong and Shenzhen, including museums, carnivals and farm visits.
Technology — Using DeepSeek AI tools, setting up copilot-gpt4-service, bookkeeping with Beancount and more.
Life — Renting, moving, shopping and seeing doctors in Hong Kong, meals with friends and community activities.
Education — The children's kindergarten interviews in Hong Kong and observations and reflections on the Hong Kong education system.
Health — Taking the children to see doctors in Hong Kong and observations and reflections on the healthcare system.
Culture — Visiting museums, art galleries and historic buildings and reflecting on local cultures.
Other — New Year plans, personal reviews, reading notes, technical posts and more.
```

Which one fits your impression of me better?
