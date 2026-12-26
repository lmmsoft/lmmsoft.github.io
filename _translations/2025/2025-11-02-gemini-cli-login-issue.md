---
title: "Troubleshooting Gemini CLI Login: What Tripped Me Up About GOOGLE_CLOUD_PROJECT_ID and How I Fixed It"
date: 2025-11-02T00:00:00+08:00
author: lmm333
layout: post
comments: true
published: true
categories:
  - 挨踢生涯
tags:
  - Gemini
  - CLI
  - Google Cloud
lang: en
locale: en
translation_of: _posts/2025/2025-11-02-gemini-cli-login-issue.md
---
## The short version

After an upgrade, Gemini CLI made me sign in again. With my main Google account I kept getting the error `This account requires setting the GOOGLE_CLOUD_PROJECT or GOOGLE_CLOUD_PROJECT_ID env var`. After some digging and experimentation, I traced it to an old Google Cloud project associated with the account. Switching to an account that had never enabled the Gemini API let me sign in without a hitch.

<!--more-->

## Background

For the last few months I’d been using Gemini CLI to write code and ask quick questions. It had been reliable. Two days ago, after I upgraded to the latest version, the terminal prompted me to log in again. I followed the instructions, opened my browser and completed OAuth on Google’s authorization page. The callback page said `Login successful`. Everything looked fine. Here’s Google’s example of the [successful authentication page](https://developers.google.com/gemini-code-assist/auth/auth_success_gemini?hl=zh-cn).

![Google’s successful login callback page](/images/2025/2025-11-02-gemini-cli-login-issue/gemini-cli-auth-success.png)

But the CLI immediately threw this error:

```
Failed to login. Message: This account requires setting the GOOGLE_CLOUD_PROJECT or GOOGLE_CLOUD_PROJECT_ID env var. See https://goo.gle/gemini-cli-auth-docs#workspace-gca
```

I tried several times with the same result. That pointed to a problem during the subsequent checks between the local CLI and my account.

![Gemini CLI login error 403](/images/2025/2025-11-02-gemini-cli-login-issue/gemini-cli-login-error.png)

## What I tried

1. **Checking whether it was a known issue.** I looked through the official [google-gemini/gemini-cli](https://github.com/google-gemini/gemini-cli) GitHub repository. Others had reported exactly the same error. In [#3001](https://github.com/google-gemini/gemini-cli/issues/3001), a maintainer suggested setting the `GOOGLE_CLOUD_PROJECT_ID` environment variable.
2. **Trying a suggestion from the official forum.** A [thread](https://support.google.com/gemini/thread/353383847/gemini-cli-login-issue?hl=en) on Google’s support forum suggested deleting the `.gemini` configuration in my home directory and starting over. It did absolutely nothing. The CLI still gave me the same error. That advice was a red herring for me.
3. **Looking for other developers’ experiences.** On Twitter/X, quite a few developers, including [@imvihv](https://x.com/imvihv/status/1937885189168070911) and [@kiwiflysky](https://x.com/kiwiflysky/status/1937884993709363232), were complaining about login failures tied to Workspace account restrictions and project associations.

Taken together, the evidence pointed away from the local cache and strongly toward the account’s Google Cloud project associations.

## A temporary fix with serious side effects

Following the advice in issue #3001, I exported the project ID in my terminal before logging in.

```shell
export GOOGLE_CLOUD_PROJECT_ID=gen-lang-client-0698601424
```

You can find the project ID on the Google Cloud Console welcome page, in the “Project ID” field at the top right of the console home page. See the Google Cloud Console link below for an example.

When I ran `gemini login` again, verification did go through.

In practice, though, this solution has three obvious drawbacks.

- **The environment variable doesn’t persist.** You have to run `export` every time you restart the terminal unless you put it in `~/.bashrc` or `~/.zshrc`. That gets old fast.
- **You have to enable the Gemini API.** The CLI can only make further calls once the API has been enabled for the account in the Google Cloud project. That can trigger billing. Some people reported losing their free quota after enabling it, with both their 200 daily Pro model calls and their free Flash calls showing up on the project bill.
- **It’s hard to tell what you’ll be charged.** My project had been created automatically when I tested Vertex AI. I hadn’t set up a payment method, so I hadn’t been charged yet. Once I linked a credit card, though, I’d have little control over what came next.

Here’s what the Costs page in the console looked like after I enabled the Gemini API. It prompted me to “Link a billing account to this project.” The page said I could keep using it, but the billing rules were still unclear, so the risk remained.

![Google Cloud Console Costs page after enabling the Gemini API](/images/2025/2025-11-02-gemini-cli-login-issue/gemini-cli-gcp-cost.png)

### Set the project ID without enabling the API and you’ll get a 403

If you follow issue #3001 and set `GOOGLE_CLOUD_PROJECT` or `GOOGLE_CLOUD_PROJECT_ID` but forget to enable the Gemini API in the console, you get a 403 straight away.

```json
✕ [API Error: [{
      "error": {
        "code": 403,
        "message": "Gemini for Google Cloud API has not been used in project gen-lang-client-0698601424 before or it is disabled. Enable it by visiting https://console.developers.google.com/apis/api/cloudaicompanion.googleapis.com/overview?project=gen-lang-client-0698601424 then retry. If you enabled this API recently, wait a few minutes for the action to propagate to our systems and retry.",
        "errors": [
          {
            "message": "Gemini for Google Cloud API has not been used in project gen-lang-client-0698601424 before or it is disabled. Enable it by visiting https://console.developers.google.com/apis/api/cloudaicompanion.googleapis.com/overview?project=gen-lang-client-0698601424 then retry. If you enabled this API recently, wait a few minutes for the action to propagate to our systems and retry.",
            "domain": "usageLimits",
            "reason": "accessNotConfigured",
            "extendedHelp": "https://console.developers.google.com"
          }
        ],
        "status": "PERMISSION_DENIED",
        "details": [
          {
            "@type": "type.googleapis.com/google.rpc.ErrorInfo",
            "reason": "SERVICE_DISABLED",
            "domain": "googleapis.com",
            "metadata": {
              "containerInfo": "gen-lang-client-0698601424",
              "activationUrl": "https://console.developers.google.com/apis/api/cloudaicompanion.googleapis.com/overview?project=gen-lang-client-0698601424",
              "consumer": "projects/gen-lang-client-0698601424",
              "service": "cloudaicompanion.googleapis.com",
              "serviceTitle": "Gemini for Google Cloud API"
            }
          }
        ]
      }
    }
  ]
```

Here’s the corresponding terminal screenshot showing that the Gemini API isn’t enabled.

![403 error when the Gemini API is disabled](/images/2025/2025-11-02-gemini-cli-login-issue/gemini-cli-403-json.png)

Setting the variable alone won’t do it. The service status on Google Cloud matters just as much.

All in all, this was a stopgap. For me, the risks far outweighed the benefits.

## What finally worked reliably: switching Google accounts

After ruling out the environment variable approach, I tried signing in with a personal account that had never had a Gemini project set up in Google Cloud.

1. I signed out with `gemini logout` and cleared the `~/.gemini` directory.
2. I completed OAuth in the browser with my backup Google account.
3. Back in the terminal I ran `gemini login`. This time there was no prompt for a project ID and I could get straight to work.

In my tests, login was as smooth as in the old version as long as the account had no previous Gemini API association or Workspace restrictions. For anyone who needs to keep using their main account, there’s no official risk-free fix yet. We’ll have to wait for a future CLI update.

## Practical suggestions from Codex

I later consulted the troubleshooting advice from gpt-5-codex. It’s fairly comprehensive and helps explain what changed in the login flow.

1. **Check the project ID first.** Sign in to [Google Cloud Console](https://console.cloud.google.com/), select or create a project and note its project ID, such as `my-gemini-playground`.
2. **Pass it to the CLI through an environment variable.** For a temporary session, run `export GOOGLE_CLOUD_PROJECT=my-gemini-playground` (or use `GOOGLE_CLOUD_PROJECT_ID`). To make it persistent, put the same line in your shell configuration, such as `~/.zshrc`. If necessary, run `gcloud config set project my-gemini-playground` to keep gcloud and the CLI in sync.
3. **Check the variable before logging in.** Run `echo $GOOGLE_CLOUD_PROJECT` before retrying `gemini login`. If it still fails, check whether a disabled API is causing the 403.
4. **Check permissions and API status.** The first time you use the project, enable Vertex AI / Gemini API in the console and make sure the account has at least Editor permissions. If you use multiple terminals, remember to set the same variable in each session.
5. **Don’t delete the `.gemini` directory by mistake.** The key issue is missing project context. Deleting the local cache won’t help.

## Takeaways

- The `GOOGLE_CLOUD_PROJECT_ID` error stems from an old project or Workspace restrictions. The local cache isn’t the culprit.
- Exporting `GOOGLE_CLOUD_PROJECT_ID` lets you sign in temporarily, but you have to enable the Gemini API, which may mean charges and lost free quota.
- At the moment, switching to a Google account that hasn’t enabled the Gemini API is the most reliable solution I’ve found.

If you’ve hit the same problem, I’d first check whether you’ve enabled a related project in Google Cloud. Then decide whether to accept the billing risk and keep using it or switch accounts temporarily while you wait for an official fix.

## References

- [Example of a successful Gemini CLI login callback](https://developers.google.com/gemini-code-assist/auth/auth_success_gemini?hl=zh-cn)
- [Official Gemini CLI repository](https://github.com/google-gemini/gemini-cli)
- [Issue #3001: Gemini CLI login requires GOOGLE_CLOUD_PROJECT_ID](https://github.com/google-gemini/gemini-cli/issues/3001)
- [Google support forum: Gemini CLI login issue](https://support.google.com/gemini/thread/353383847/gemini-cli-login-issue?hl=en)
- [Example project in Google Cloud Console (sign-in required)](https://console.cloud.google.com/welcome?project=gen-lang-client-0698601424)
- [Community discussion on X, part 1](https://x.com/imvihv/status/1937885189168070911)
- [Community discussion on X, part 2](https://x.com/kiwiflysky/status/1937884993709363232)
