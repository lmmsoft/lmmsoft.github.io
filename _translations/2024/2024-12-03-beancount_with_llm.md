---
title: "Still Entering Expenses by Hand? AI Makes Beancount So Much Faster I'm Sold"
date: 2024-12-03T12:00:00+08:00
author: lmm333
comments: true
published: true
categories:
- 挨踢生涯
tags:
- beancount
- AI
layout: post
lang: en
locale: en
translation_of: '_posts/2024/2024-12-03-beancount_with_llm.md'
---
![head_img.jpeg](/images/2024/2024-12-03-beancount_with_llm/head_img.jpeg)

# My bookkeeping history
A few years ago I learned from the great [byvoid](https://byvoid.com/zht/blog/beancount-bookkeeping-1/) how to keep accounts with Beancount. It's a plain-text double-entry bookkeeping tool, perfect for programmers. Keeping records gave me a clear picture of my spending. I had no idea until I wrote it down. I spent way more than I'd imagined XD
<!--more-->
Entering everything by hand was a hassle at first. Later I installed Fava, a graphical interface with IDE-style autocomplete that made things much easier. Still, there were so many daily purchases that entering a month's worth by hand was tedious. I even wrote a program to help organize statements exported from Alipay and WeChat, but it was still a pain and I didn't keep it up.

# Back to bookkeeping
After moving to Hong Kong, our living costs went up and we started spending more than we earned. People here also use a lot of cash. If you don't record a purchase right away, it's hard to trace later. So I decided to start keeping accounts again to see where the money was going.

I started in September, full of ambition and recording everything daily. By October I was struggling to keep up. Weekend bookkeeping sessions often ran over an hour. In November I left the whole lot until the end of the month. Slow, boring, painful and inefficient. Was I about to give up again?

# A little help from a large language model
The other day an idea struck me. Could a large AI model help with my bookkeeping? I'd tell it which accounts I use most, give examples and ask for a specific output format. Ideally I could paste the code straight into Fava without editing.

I experimented with the Chinese model Doubao. After several rounds of prompt tweaks it worked beautifully. I could pretty much dictate a purchase and get exactly the output I wanted. Here's the prompt.

~~~
You're an expert in Beancount scripts. Generate ledger entries for the situations I describe. Return only the entries, no further explanation. Here are the predefined accounts.

; Liabilities:
2023-01-01 open Liabilities:CreditCard:Master:1234  HKD 
1970-01-01 open Liabilities:CreditCard:BOC:5678

; Assets:
1970-01-01 open Assets:Cash                           ; Cash
2023-01-01 open Assets:Card:BDT                       ; Octopus card

; Expenses
1970-01-01 open Expenses:Food:Fruit
1970-01-01 open Expenses:Food:Cooking:Meat
1970-01-01 open Expenses:Food:Cooking:Vegetable
1970-01-01 open Expenses:Home:ElectricityBill
2020-01-01 open Expenses:Child:Toy                  ; Toys
2024-01-01 open Expenses:Child:Education            ; Classes

Frequent merchants include the wet market, 7-Eleven, Qdama, Kai Bo Food Supermarket and Wellcome.

Sample output format
```beancount
2024-11-10 * "Wellcome" "Vegetables and pineapple"
  Expenses:Food:Cooking:Vegetable                     +19.9 HKD
  Expenses:Food:Fruit                                 +27.9 HKD
  Liabilities:CreditCard:Master:9766                  -47.8 HKD
```
~~~

The basic prompt is **role + task + predefined accounts + sample output format**. That last part is especially useful. It gets the model to put its response in a code block I can copy with one click on the web and paste into Fava.

# Using the model to keep my books
Here's how I use it. First I paste the prompt into Doubao. Then I read out receipts using **voice input**. Even with something complicated like a Sam's Club receipt for hundreds of yuan and a long itemized list, I can dictate it accurately in one go and the model handles it all.

Sample input (speech-to-text result)
```
November 24, 2024, shopping at Sam's Club in Shenzhen. Fermented milk 59.9 yuan, antler mushrooms 12.9, bottled water 42.8, rapeseed 19.9, sugarcane chunks 39.9, broccoli 17.8, shelled chestnuts 68, bamboo shoots 69.8, prunes 56.9, lettuce 12.9, young greens 11.9, fresh buttermilk flavored fermented milk 46.9, Swiss roll 59.9, cheese buns 39.8, Lay's chicken breast crisps 69.9, baby spinach 13.9, dried shrimp 27.8, cured black pork sausage 75.9, asparagus 32.9, honey sweet potatoes 23.8, triple cheese bagels 23.8, white mushrooms 16.9. Total 868.57 yuan, paid with a Bank of China card.
```
Sample output
```beancount
2024-11-24 * "Sam's Club Shenzhen" "Assorted goods"
  Expenses:Food:Snack                                +59.9 CNY
  Expenses:Food:Cooking:Vegetable                    +12.9 CNY
  ...
  Liabilities:CreditCard:BOC:1234                  -868.57 CNY
```

# Why voice bookkeeping works so well
Paste the prompt once and you can keep dictating for ages in the same conversation. It's really efficient.

I can even read out several receipts or transactions from several dates in one go and the model sorts them out accurately. That speeds things up enormously!

Voice input also means I no longer have to sit down at the computer when I get home to do the accounts. After each shopping trip I can dictate the receipt straight into the model's phone app. Back home I just copy, paste and check everything in batches.

Doing everything by voice with a little fine-tuning makes bookkeeping much faster and more pleasant. It takes away the fatigue and repetitive work of the old method!

Take November's bills. With the model's help I finished the lot in under an hour. The old way often took three hours or more. 

# Cash receipts in Hong Kong
This works especially well for everyday grocery receipts. It's a great fit for life in Hong Kong, where we often pay cash and get paper receipts.

It works just as well for other spending, like weekend entertainment. If you have lots of expense types, you can make a few prompts for different situations and swap in the relevant details to keep the context length down. Or use a model with a longer context window. This amount of text should be no problem.

# Electronic payments on the mainland
On the mainland most purchases go through Alipay or WeChat Pay. It should work to export the ledger as a CSV at a set time each week or month, let the model convert it and check the result by hand. With careful prompt tuning you could automate the process or even build a pipeline to run it on its own. I'll share more when I've had more experience with it. 