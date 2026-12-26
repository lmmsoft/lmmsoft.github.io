---
title: "Clever Ways to Use Large Language Models — A Few Case Studies"
date: 2024-05-19T00:00:00+08:00
author: lmm333
comments: true
published: true
categories:
- 挨踢生涯
tags:
- ChatGPT
- 豆包
- Kimi
layout: post
lang: en
locale: en
translation_of: '_posts/2024/2024-05-19-how_to_use_ChatGPT.md'
---

Today I gave a talk at the eastern region gathering of Qichang’s private advisory board on using large language models. I walked through several examples of how Chinese AI apps can make work more efficient, mirroring my phone screen throughout. It went down well. Here’s the outline.

## 0. Before We Start
Please download the Doubao and Kimi AI Assistant mobile apps ahead of time. We’ll have a few hands-on challenges to see who finishes first. If you haven’t downloaded Kimi AI Assistant, you can also use its WeChat mini program directly.

![P0.jpg](/images/2024/2024-05-19-how_to_use_ChatGPT/P0.jpg)
<!--more-->
## 1. A Quick Poll (Exactly Ten People Voted)
1. Hands up if you’ve heard of ChatGPT 🙋🏻‍♀️ (100%)
2. Who’s used any large language model app, Chinese or international? (70%)
3. Who’s used ChatGPT? The official site, a third-party wrapper, or the API all count. (40%)
4. Who’s used GPT-4? (30%, all paying ChatGPT Plus subscribers)
5. Who’s used GPT-4o? (30%, just released last week)
6. Who’s used AI to generate images? (60%)
7. How often? Occasionally, often, or couldn’t live without it? (20% couldn’t live without it, all programmers. 10% often, a product manager. 70% occasionally.)
8. What do you use it for? For example, I use GitHub Copilot to write code at work. In daily life I dictate to Doubao and have it polish my words. I also pay for ChatGPT Plus to write emails and WeChat posts.

### What Is ChatGPT? By chatgpt.com
```
ChatGPT is an advanced conversational model developed by OpenAI. Built on the GPT-4 architecture, it can understand and generate natural language text. Here are some key features:

Natural language processing. ChatGPT can understand and generate text in many languages, including Chinese and English. It can answer questions, write articles, generate code, and more.

Versatility. ChatGPT has applications in customer service, content creation, tutoring, translation, and more.

Continuous learning. ChatGPT is trained on large volumes of text, learning language patterns and knowledge that help it provide useful answers.

Conversation. ChatGPT is designed to interact with users in dialogue, keeping track of context throughout a conversation to provide coherent responses.

Improvements and updates. OpenAI continually improves ChatGPT, updating the model and adding features to make it more capable and useful.

In short, ChatGPT is a powerful language model that can provide help and support in many settings.
```
![P1.png](/images/2024/2024-05-19-how_to_use_ChatGPT/P1.png)

### Introducing Kimi, by kimi.ai
- 
- An AI assistant developed by Moonshot AI
- Particularly good at conversations in Chinese and English
- Complies with the laws of the People’s Republic of China and company rules

### What Can Doubao Do? By doubao.com

I can do all sorts of things! I can answer questions on education, technology, economics, politics, and lots more, and give detailed, professional answers in fields like medicine, academia, and scientific research. I can write copy and come up with themes for you, whether you want something lively or full of philosophical insight. I can even write code, compose essays, and solve math problems step by step. Whenever you need anything, just ask!

## 2. Popular Large Language Model Apps

| Model | Country | Developer | Distinguishing feature |
| -------------- | ------ |-----------------|------------|
| ChatGPT | US | OpenAI | Best on the planet |
| Claude | US | Anthropic | No. 2 in the US |
| Gemini | US | Google DeepMind | No. 3 in the US |
| Perplexity | US | Perplexity AI | Search augmentation |
| ERNIE Bot | China | Baidu | Excellent Chinese model |
| Tongyi Qianwen | China | Alibaba | Excellent Chinese model |
| Doubao | China | ByteDance | Conversational AI |
| Kimi | China | Moonshot AI | Longest context, search augmentation |
| iFlytek Spark | China | iFlytek | Excellent Chinese model |
| ChatGLM | China | Beijing Academy of Artificial Intelligence | Excellent Chinese model |

## 3. The Basics
- Roughly how it works (predicting the next character based on probabilities)
- A demo of basic operations

## 4. Uploading Documents
- Kimi, for example, accepts 50 files of up to 100 MB each. Formats include PDF, Word, Excel, PowerPoint, TXT, images, and more.
- Example: Upload 50 résumés and ask it to find computer science graduates who’ve worked at major tech companies like Alibaba, ByteDance, or Tencent.
![gif2.gif](/images/2024/2024-05-19-how_to_use_ChatGPT/P4_upload.gif)

---

### Q4. Which investment categories came up at the last Qichang talk, and what advice was given for each?
- At this point I shared a PDF of the verbatim transcript of the previous talk in the group chat.
- Everyone tried it on the spot. First person to post a screenshot of the correct answer in the group won a small gift.

- A4.1. WeChat mini program (the best option, with direct file uploads)
  - Open the Kimi AI Assistant mini program.
  - Tap “Upload document” at bottom right, then “Choose from WeChat chat history.”
  - Select the group, then the PDF in the group chat.
  - Enter the prompt “Which asset types were mentioned and what investment advice was given for each? Summarize in a table.”
- A4.2. Demo using the iPhone app (on Android you can send the file straight from WeChat to Kimi without saving it first, which is easier):
  - Open the PDF in WeChat.
  - Tap the three dots at top right.
  - Tap “Open in another app.”
  - Choose “Save to Files.”
  - Open the Kimi AI Assistant mobile app.
  - In a new conversation tap the plus sign “+” at bottom right. 
  - Tap “Files.”
  - Select the file you just saved.
  - Enter the prompt “Which asset types were mentioned and what investment advice was given for each? Summarize in a table.”

![Q1.PNG](/images/2024/2024-05-19-how_to_use_ChatGPT/Q1.PNG)
![Q1_2.png](/images/2024/2024-05-19-how_to_use_ChatGPT/Q1_2.png)

---

## 5. Summarizing Content
- With Kimi, for example, you can submit a URL and ask it to summarize the page.
- Example: What major events did Lan Qichang experience last year, and how did they turn out? 
- Find Mr. Lan’s 2023 year-end review on his WeChat account, send the link https://mp.weixin.qq.com/s/gLk3mC_tMacMEupJDPsbNg to Kimi, and enter “What major events did Lan Qichang experience last year, and how did they turn out?”

### Q5. How did Lan Qichang’s investments do last year? Show returns and investment advice for each asset class in a table.
A5. Find the 2023 investment review on Lan Qichang’s official account, copy the link (https://mp.weixin.qq.com/s/fcyD3qpxLU4cAJHRmo6UNg), and send it to Kimi. Enter “Which major asset classes does the author mention? What were the returns and what’s his view of each? Summarize in a table.”
![Q2.png](/images/2024/2024-05-19-how_to_use_ChatGPT/Q2.png)

---

## 6. Search Augmentation
- Training data has a cutoff date. What about things that happened after that?
 - Some models, including Bing, Perplexity, Kimi, and Doubao, have search augmentation. When you ask a question, the model runs its own search and distills the results into an answer.

### Q6. Which five-star hotels opened in Shanghai in April 2024?
A6. A traditional search engine struggles to answer this directly. A model with search augmentation can do it easily. Just ask. If the answer isn’t satisfactory, try rephrasing the question.

![Q3.png](/images/2024/2024-05-19-how_to_use_ChatGPT/Q3.png)

---

## 7. Prompts
- There are lots of tricks to writing prompts. People who know how to use them can solve complex problems.

### Q7. Which large language model powers the Mingming Ruyue Wrapper Bot in our group?
A7. If you ask “Which large language model are you?” directly, the system prompt may influence it to answer “I’m a wrapper model.” A little adjustment to the prompt can get you the answer.

---

## 8. Voice Input
- Doubao’s voice mode, for example, lets you dictate efficiently. It also has a phone call mode that leaves your hands free.
- Example: Let the girls “chat on the phone” with Doubao.
- Example: “Call” Doubao on my bike ride home from work and finish the day’s diary entry. (It’s awkward to use your hands while riding. Call mode is hands-free.)

### Q8. Write a diary entry about today’s talk in classical Chinese, around 100 characters.
- A8. Briefly describe what we covered today by voice and ask it to polish the account and render it in classical Chinese.
![P8_wyw.jpg](/images/2024/2024-05-19-how_to_use_ChatGPT/P8_wyw.jpg)

---

## 9. Drawing
- Demo of creating and editing an image with Doubao.
- Demo of creating an image and editing a specific area with GPT-4.

### Q9. Draw today’s gathering as a cartoon. A small gift for whoever gets closest to the actual scene.
- A9. Sample prompt: Draw the gathering in Hayao Miyazaki’s cartoon style, showing the speaker and the audience. The audience sits around a tea table with cups on it. There’s a projector behind the speaker.

- Here are three sample images I made beforehand. The first two were drawn by DALL-E in ChatGPT and the third by Doubao.
![Q6_P1.jpg](/images/2024/2024-05-19-how_to_use_ChatGPT/Q6_P1.jpg)
![Q6_P2.JPG](/images/2024/2024-05-19-how_to_use_ChatGPT/Q6_P2.JPG)
![Q6_P3.JPG](/images/2024/2024-05-19-how_to_use_ChatGPT/Q6_P3.JPG)

- I took a photo with my phone at the event and asked DALL-E to turn it into a cartoon, shown below. Since purple was the suggested dress code today, I then had it rework the picture in purple tones:
- ![p9_1.jpg](/images/2024/2024-05-19-how_to_use_ChatGPT/p9_1.jpg)
- ![p9_2.jpg](/images/2024/2024-05-19-how_to_use_ChatGPT/p9_2.jpg)

- Here’s what everyone made at the event. Lots of creativity. The last image was voted the best by the group and won a small gift.
![w9_01.JPG](/images/2024/2024-05-19-how_to_use_ChatGPT/w9_01.JPG)
![w9_02.JPG](/images/2024/2024-05-19-how_to_use_ChatGPT/w9_02.JPG)
![w9_04.JPG](/images/2024/2024-05-19-how_to_use_ChatGPT/w9_04.JPG)
![w9_05.JPG](/images/2024/2024-05-19-how_to_use_ChatGPT/w9_05.JPG)
![w9_06.JPG](/images/2024/2024-05-19-how_to_use_ChatGPT/w9_06.JPG)
![w9_07.JPG](/images/2024/2024-05-19-how_to_use_ChatGPT/w9_07.JPG)
![w9_08.JPG](/images/2024/2024-05-19-how_to_use_ChatGPT/w9_08.JPG)
![w9_09.JPG](/images/2024/2024-05-19-how_to_use_ChatGPT/w9_09.JPG)
![w9_10.JPG](/images/2024/2024-05-19-how_to_use_ChatGPT/w9_10.JPG)
![w9_11.JPG](/images/2024/2024-05-19-how_to_use_ChatGPT/w9_11.JPG)
![w9_12.JPG](/images/2024/2024-05-19-how_to_use_ChatGPT/w9_12.JPG)
![w9_13.JPG](/images/2024/2024-05-19-how_to_use_ChatGPT/w9_13.JPG)
![w9_14.JPG](/images/2024/2024-05-19-how_to_use_ChatGPT/w9_14.JPG)
![w9_15.JPG](/images/2024/2024-05-19-how_to_use_ChatGPT/w9_15.JPG)
![w9_16.JPG](/images/2024/2024-05-19-how_to_use_ChatGPT/w9_16.JPG)
![w9_17.JPG](/images/2024/2024-05-19-how_to_use_ChatGPT/w9_17.JPG)

- Presenting the prize for best image 🏆
![w9_99_best.JPG](/images/2024/2024-05-19-how_to_use_ChatGPT/w9_99_best.JPG)
![w9_award.JPG](/images/2024/2024-05-19-how_to_use_ChatGPT/w9_award.JPG)