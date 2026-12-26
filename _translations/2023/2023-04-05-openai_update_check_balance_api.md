---
title: "OpenAI Has Changed How You Check Your API Balance (Python Code Included)"
date: 2023-04-05T00:00:00+08:00
author: lmm333
comments: true
published: true
categories:
- 挨踢生涯
tags:
- OpenAI
- ChatGPT
layout: post
lang: en
locale: en
translation_of: '_posts/2023/2023-04-05-openai_update_check_balance_api.md'
---
# TL;DR
OpenAI has changed how you check your API balance. The old api_key method no longer works. You now need a session key.

# Background

New OpenAI accounts come with $18 in free API credits for “learning” (read: getting a free ride). How do you check what’s left?

The standard way is to sign in at https://platform.openai.com/account/usage. If you rotate through several accounts and API keys, signing into each account in turn gets tedious. Can you check via the API?

**Yes, you can.**
<!--more-->
# The Old API and the Error

The old API was https://api.openai.com/dashboard/billing/credit_grants. All you had to do was put your api_key in the headers. Here are examples in curl and Python.

```shell
curl -X GET https://api.openai.com/dashboard/billing/credit_grants \
         -H "Content-Type: application/json" \
         -H "Authorization: Bearer sk-xxxxxxxxxxxx"
```

```python
import requests

api_key = "sk-xxxxxxxxxxxx"
url = "https://api.openai.com/dashboard/billing/credit_grants"
headers = {
    "Content-Type": "application/json",
    f"Authorization": f"Bearer {api_key}"
}

response = requests.get(url, headers=headers)
print( response.json())
```

Before April, both the curl command and the Python script above returned the balance just fine. They also doubled as a way to check whether an account had been suspended (in which case you’d get *This key is associated with a deactivated account.*). A few days ago they suddenly started returning a 403 error:

```python
{
  'error': {
    'message': 'Your request to GET /dashboard/billing/credit_grants must be made with a session key (that is, it can only be made from the browser). You made it with the following key type: secret.',
    'type': 'server_error',
    'param': None,
    'code': None
  }
}
```

The error says, “Requests must use a session key, which means you can only open this in a browser.”

That would seem to mean that from now on the only way to check your API balance is at https://platform.openai.com/account/usage. Is the API really out of the question?

**No, it isn’t.**

# Using the New API

After some experimenting, I found that all I needed to do was replace the api_key with a session key.

## Where Do You Find Your Session Key?
You can find your session key by inspecting requests from your own session at https://platform.openai.com/account/usage.

Press F12 to open the browser’s developer tools and find the credit_grants request under Network.

Look for authorization under Headers. The Bearer sess-xxxx value that follows is your session key.

P.S. You can also see the balance under Response. The format is the same as the API response below.

![Finding your session key](/images/2023/2023-04-05-openai_update_check_balance_api/2023-04-05-openai_update_check_balance_api-01.png)


## New API Example in Shell
```shell
curl -X GET https://api.openai.com/dashboard/billing/credit_grants \
         -H "Content-Type: application/json" \
         -H "Authorization: Bearer sess-xxxx"
```

## New API Example in Python
```python
import requests

session_key = "Bearer sess-xxxx"
url = "https://api.openai.com/dashboard/billing/credit_grants"
headers = {
    "Content-Type": "application/json",
    f"Authorization": f"Bearer {session_key}"
}

response = requests.get(url, headers=headers)
print(response.json())
```

I tested this myself and it worked. Here’s a sample response:
```json
{
  "object": "credit_summary",
  "total_granted": 0.0,
  "total_used": 0.0,
  "total_available": 0.0,
  "grants": {
    "object": "list",
    "data": []
  }
}
```

# Has Generative AI Officially Gone Paid Across the Board?

An account I registered last week should have come with $18 in free API credits. No such luck. As in the example above, the API returned "total_granted": 0.0. The total grant was zero. The screenshot below shows $0 under Free trial usage on the website too.

![Checking the balance on the website](/images/2023/2023-04-05-openai_update_check_balance_api/2023-04-05-openai_update_check_balance_api-02.png)

I looked around the OpenAI forums and found several explanations:
1. Some say registering multiple accounts on the same machine leaves the later ones with no API quota.
2. Others say that if the phone used to receive the verification code was used to register another account before, subsequent accounts can use ChatGPT but get no API quota.
3. Still others point to a wave of suspensions after April 1. Some accounts had a working $18 credit before April 1 that suddenly dropped to zero afterward.
4. And now even a regular new account gets just $5 in free credit instead of $18.

It seems to be related to the recent wave of suspensions. With the AI image service Midjourney starting to charge and OpenAI suddenly tightening its restrictions, maybe the free ride is officially over and the era of paying for all AI-generated content has begun. Enjoy it while it lasts~

## Stack Overflow Question
I’ve posted this as an answer to [“API to get current balance $$/tokens”](https://stackoverflow.com/questions/75703189/api-to-get-current-balance-tokens/75942443#75942443) on Stack Overflow. An upvote would help more people find it!
