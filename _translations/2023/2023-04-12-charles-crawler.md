---
title: "Capturing Traffic with Charles on macOS and Writing a Ticket Watcher with ChatGPT"
date: 2023-04-12T00:00:00+08:00
author: lmm333
comments: true
published: true
categories:
- 挨踢生涯
tags:
- 爬虫
- chatgpt
- MacOS
layout: post
lang: en
locale: en
translation_of: '_posts/2023/2023-04-12-charles-crawler.md'
---
# TL;DR
- I used Charles on macOS to capture requests and ChatGPT to help me write a crawler. The code took less than an hour and I got exhibition tickets that very day!

# 1. Background
Here's what happened. 

The China Academy of Art by West Lake in Hangzhou put on an exhibition called “The Enduring Splendor of the Song,” a top-notch collection of treasures of Chinese painting by Song dynasty masters. 

The show was wildly popular and tickets nearly impossible to get! This Sunday was the last day.

I'd bought two Sunday tickets in advance, planning to go with Mom. Turns out Mom isn't remotely interested in art and was adamant we should take the girls to Anji to see pandas on Sunday 🐼

I wanted to see the exhibition and take the girls to see pandas. The perfect solution was to return the Sunday tickets, go to the exhibition Saturday and see pandas Sunday.

Unfortunately the show was so popular that when I checked again on Tuesday the whole week was sold out.

While I was agonizing over what to do, I discovered you could return tickets. I tried returning Mom's Sunday ticket and the inventory went up instantly. “1 ticket remaining.”

Great! If other people's returns go straight back on sale, I'll write a bot to watch for tickets~
<!--more-->

# 2. Software used
- Charles v4.6.3
- Python v3.11
- ChatGPT's free GPT-3.5 model

# 3. Installing Charles
- Charles is a cross-platform traffic capture tool for Windows, macOS and Linux. Download the version you need.
- Official download: https://www.charlesproxy.com/download/
- Free 30-day trial. After that I'd recommend paying for a license. Support legitimate software!
- *Translation note: License circumvention instructions are omitted.*
 

# 4. Configuring Charles

## Installing the root certificate
- How it works
  - To inspect encrypted HTTPS requests, a traffic capture tool needs its certificate installed and trusted on your computer. That lets it act as an intermediary that the browser trusts.
- Installation steps
  - Charles menu: Help → SSL Proxying → Install Charles Root Certificate
  - Keychain Access opens. Follow the order shown below. 1. System 2. Charles Proxy CA certificate 3. Trust 4. Always Trust
  - Close the window and a password prompt appears. Enter your computer password and click OK. The certificate is now installed and trusted.

![img.png](/images/2023/2023-04-12-charles_crawler/cert.png)

## Starting capture
- Once the certificate is installed, open Charles → Proxy and select macOS Proxy.
- With the proxy on, Charles records browsing activity.
- You should now see all network requests in Charles. If recording hasn't started, click Proxy → Start Recording to start manually.

![img_1.png](/images/2023/2023-04-12-charles_crawler/macos_proxy.png)

## Enabling HTTPS inspection for all sites
- Charles doesn't decrypt the requests by default. The responses look like gibberish. You need to add the sites you want to inspect manually. Here I used a wildcard to add all sites.
- Click Proxy → SSL Proxying.
- In the window that opens click Add under SSL Proxying, set Host to * and Port to 443 and click OK.
- All HTTPS requests are now decrypted.

![img.png](/images/2023/2023-04-12-charles_crawler/https.png)

That completes the Charles setup for the capture below. If anything's unclear this video explains it in detail https://www.zhihu.com/zvideo/1409544387408424960

# 5. Capturing requests
- Normally you'd search for “China Academy of Art Museum” in WeChat on your phone, tap Reservations, select a date and buy immediately if tickets are available.
- Capturing phone traffic is slightly more involved. Install a certificate and set the phone's network proxy to the computer, usually on port 8888.
- I used desktop WeChat here for the same steps as on mobile. Charles can capture the traffic directly. Much easier.

- Here's the ticket search page inside WeChat. Every time slot shows “0 remaining.”
![img_2.png](/images/2023/2023-04-12-charles_crawler/ticket_status.png)

- Open Charles and look at the page's requests in Sequence.
- If the sheer number of requests from your computer makes your eyes cross, use Filter in the middle of the window and type taoart, a keyword from the URL.
- Here's the capture. Note the circled items.
- There are two kinds of requests, /ticket/ajax-ticket-date.htm and /ticket/ajax-time.htm.
- Judging by the returned JSON below, ajax-ticket-date.htm corresponds to ticket type selection above, and ajax-time.htm to session selection. The latter has the availability data we're after.

![img_3.png](/images/2023/2023-04-12-charles_crawler/charles_ui.png)

# 6. Writing a Python crawler
Now we've captured the specific request we can write a crawler to poll for tickets, notify us when one appears and then place the order manually. (Automated ordering involves payment. A bit tricky and I don't have the energy for it right now.)

## Finding the curl command
In Charles right-click the request we want (here /ticket/ajax-time.htm) → Copy cURL Request.
![img_5.png](/images/2023/2023-04-12-charles_crawler/copy_curl.png)

## Testing curl
Open Terminal, paste the curl request you just copied and hit Return. If you get JSON like the screenshot below, {"success": true, ...}, the request works as is.
![img_4.png](/images/2023/2023-04-12-charles_crawler/curl.png)

## Asking ChatGPT to turn curl into Python requests code
- Ask ChatGPT to convert the curl command to Python. Here's a sample prompt. 

```text
Please convert the following curl request to Python code.
"""
curl -H "Host: ws.taoart.com" -H "Accept: application/json, text/javascript, */*; q=0.01" -H "X-Requested-With: XMLHttpRequest" -H "Sec-Fetch-Site: same-origin" -H "Accept-Language: zh-CN,zh-Hans;q=0.9" -H "Sec-Fetch-Mode: cors" -H "Content-Type: application/x-www-form-urlencoded; charset=UTF-8" -H "Origin: https://ws.taoart.com" -H "User-Agent: xxx" --compressed "https://ws.taoart.com/ticket/ajax-time.htm"
"""
```

- Tip: If you use a proxy to access ChatGPT it may conflict with Charles, leaving only one working at a time.
- Here's ChatGPT's response. It gave me working Python code straight away.
![img_7.png](/images/2023/2023-04-12-charles_crawler/chatgpt_curl.png)

Here's the generated code (some private information replaced with ******).

```python
import requests

headers = {
    "Host": "ws.taoart.com",
    "Accept": "application/json, text/javascript, */*; q=0.01",
    "X-Requested-With": "XMLHttpRequest",
    "Sec-Fetch-Site": "same-origin",
    "Accept-Language": "zh-CN,zh-Hans;q=0.9",
    "Sec-Fetch-Mode": "cors",
    "Content-Type": "application/x-www-form-urlencoded; charset=UTF-8",
    "Origin": "https://ws.taoart.com",
    "User-Agent": "Mozilla/5.0 (Macintosh; Intel Mac OS X 10_15_7) AppleWebKit/605.1.15 (KHTML, like Gecko) MicroMessenger/6.8.0(0x16080000) MacWechat/3.7(0x13070010) Safari/605.1.15 NetType/WIFI",
    "Referer": "https://ws.taoart.com/ticket/buy-ticket.htm?informationId=1279&enterpriseId=612&timestamp=1681314089730&******",
    "Sec-Fetch-Dest": "empty",
    "Cookie": "******"
}

data = {
    "informationId": "1279",
    "ticketId": "12595",
    "planType": "1",
    "viewDate": "2023-04-16"
}

url = "https://ws.taoart.com/ticket/ajax-time.htm"

response = requests.post(url, headers=headers, data=data)

print(response.text)
```

Copy it into your Python development environment. I use PyCharm but another IDE or Jupyter Notebook works too. Ran perfectly straight away! ChatGPT is the GOAT!

Notice data = {} in the code. That's the request body, with information we need like the ticket ID and date. Look at a few different requests to spot the pattern and make changes as needed.

On this simple site I could just swap out the date 2023-04-16 for, say, 2023-04-15.

```python
data = {
    "informationId": "1279",
    "ticketId": "12595",
    "planType": "1",
    "viewDate": "2023-04-16"
}
```

## Parsing the response
- The response is JSON. Convert it to a Python dict with response.json() and parse the contents.
- Here's my sample code to print any available tickets.
```python
js_dict = response.json()

exports = js_dict['exports']
for export in exports:
    if export['surplus'] != '余量:0':
        print(f"Found tickets: {export['name']}, {export['surplus']}, grab them now! ")
```

## Polling at intervals
- Each request finishes in under a second. You could send one every 60 seconds until the program stops.
- A simple way is an infinite while True loop with a sleep after each fetch until you get a ticket.
- You can also tell ChatGPT what you need and have it write the code.
- For instance I asked “Optimize the code above to run every 30 seconds.” ChatGPT wrote a while True loop with sleep, just what I had in mind.

![img_8.png](/images/2023/2023-04-12-charles_crawler/chatgpt_time.png)

```python
import time

while True:
    response = requests.post(url, headers=headers, data=data)
    print(response.json())
    time.sleep(30)
```

# 7. Notifications
- Once the machine spots tickets it needs to notify us so we can buy in time.
- You could use any instant messenger, email or even a phone call. Don't be shy. Try putting the request to ChatGPT.
- I asked ChatGPT 
> “Write some Python code to call me with a reminder. My mobile number is 138-1234-5678.” 
- ChatGPT came up with code to make a call through Twilio.
- Then I followed up. 
> “Twilio can't call mobile numbers in mainland China. Please switch to a provider that works in China.” 
- ChatGPT said “In mainland China you can use the phone service provided by Yunzhixun” and supplied sample code.
- I checked Yunzhixun's official site and ChatGPT was right. They offer texts and calls. But registration and verification were a pain (business license, minimum 500-yuan top-up and so on) so I left it there.
- To combat phone fraud, domestic voice call services are now tightly regulated. Registration requires a business license. Individuals can't use them.


- I know DingTalk bots fairly well so I asked ChatGPT for sample code.
![img_9.png](/images/2023/2023-04-12-charles_crawler/chatgpt_ding.png)

```python
import requests
import datetime

# DingTalk bot webhook URL
webhook_url = "https://oapi.dingtalk.com/robot/send?access_token=YOUR_ACCESS_TOKEN_HERE"

# Get the current time
current_time = datetime.datetime.now().strftime("%Y-%m-%d %H:%M:%S")

# Build the request data
data = {
    "msgtype": "text",
    "text": {
        "content": f"The current time is {current_time}"
    }
}

# Send a POST request to the DingTalk bot API
response = requests.post(webhook_url, json=data)

# Print the response
print(response.text)
```
- Create a bot in a DingTalk group, replace YOUR_ACCESS_TOKEN_HERE above and the code is ready to use.

# Safety
- I was concerned about my WeChat account being blocked. *Translation note: Account restriction avoidance details are omitted.*
- To avoid hammering the ticket server with excessive requests and looking like an “attack,” I set the polling interval to 180 seconds.

# Final code
- Here's the crawler combined with notifications, ready to run. It sends a DingTalk message when it finds tickets.
- GitHub: https://github.com/lmmsoft/crawler/blob/main/ticket.py
![img.png](/images/2023/2023-04-12-charles_crawler/ding_group.png)

# Next time
- Did I get tickets in the end? And beyond getting my own tickets, how could this make money? Watch for my next posts~
- If you're interested in ChatGPT, follow this official account too. I'll keep sharing what I learn and offer some account perks~

# About the author
- Bright as the Moon, code monkey at a big internet company and a CRUD BOY with years on the job. Learning ChatGPT lately in the hope of doing things I couldn't before and stretching my limits.
