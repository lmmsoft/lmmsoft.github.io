---
title: "Hands-On AI, Part 1 \u2014 Draw Portraits of Women on Google's Cloud for Free with Just a Phone"
date: 2023-03-13T00:00:00+08:00
author: lmm333
comments: true
published: true
categories:
  - 挨踢生涯
tags:
  - AIGC
  - Stable Diffusion
  - Google Colab
layout: post
lang: en
locale: en
translation_of: '_posts/2023/2023-03-13-stable_diffusion_generate_ai_beauty.md'
---
![00.png](/images/2023/2023-03-13-stable_diffusion_generate_ai_beauty/00.png)

Tonight I learned to generate portraits of women with AI using Google Colab. Here are my notes.

<!--more-->
Prerequisite — Access to the internet beyond the Great Firewall

## Step 1. Connect to Colab
- Go to https://colab.research.google.com/
- Connect to a machine.
- Select GPU.

![01.png](/images/2023/2023-03-13-stable_diffusion_generate_ai_beauty/01.png)

## Step 2. Install dependencies
- Open a new Jupyter Notebook window.
- Create a code cell, enter the installation commands below and click Run in the upper left.
```shell
!git clone https://github.com/AUTOMATIC1111/stable-diffusion-webui
!git clone https://github.com/yfszzx/stable-diffusion-webui-images-browser /content/stable-diffusion-webui/extensions/stable-diffusion-webui-images-browser
!curl -Lo chilloutmixni.safetensors https://huggingface.co/nolanaatama/chomni/resolve/main/chomni.safetensors
!curl -Lo ulzzang-6500.pt https://huggingface.co/nolanaatama/chomni/resolve/main/ulzzang-6500.pt
!curl -Lo koreanDollLikeness_v10.safetensors https://huggingface.co/duthanhduoc/chilloutmix-set/resolve/main/koreanDollLikeness_v10.safetensors
!mkdir /content/stable-diffusion-webui/models/Lora
!mv "/content/koreanDollLikeness_v10.safetensors" "/content/stable-diffusion-webui/models/Lora"
!mv "/content/chilloutmixni.safetensors" "/content/stable-diffusion-webui/models/Stable-diffusion"
!mv "/content/ulzzang-6500.pt" "/content/stable-diffusion-webui/embeddings"
%cd /content/stable-diffusion-webui
!git checkout 91c8d0d
!pip install --upgrade pip
!COMMANDLINE_ARGS="--share --disable-safe-unpickle --no-half-vae --xformers --reinstall-xformers --enable-insecure-extension-access" REQS_FILE="requirements.txt" python launch.py

```
- Once installation finishes, you'll see a URL like xxx.gradio.live. Click it to open the Stable Diffusion web UI shown below.

![stable_diffusion_01.png](/images/2023/2023-03-13-stable_diffusion_generate_ai_beauty/stable_diffusion_01.png)

![02.png](/images/2023/2023-03-13-stable_diffusion_generate_ai_beauty/02.png)

## Step 3. Generate a portrait
- Enter positive and negative prompts in the two text boxes at the top left.
Prompts (positive) describe the woman you want to generate. For example, “You're so pretty. I like you.”
```
<lora:koreanDollLikeness_v10:0.35>,best quality ,masterpiece, illustration, an extremely delicate and beautiful, extremely detailed ,CG ,unity ,8k wallpaper, Amazing, finely detail, masterpiece,best quality,official art,extremely detailed CG unity 8k wallpaper,absurdres, incredibly absurdres, huge filesize , ultra-detailed, highres, extremely detailed,beautiful detailed girl, extremely detailed eyes and face, beautiful detailed eyes,light on face,(Hanfu:1.1),1girl
```
Negative prompts describe what you want to avoid. For example, “You're so ugly. I don't like you.”
```
sketches, (worst quality:2), (low quality:2), (normal quality:2), lowres, normal quality, ((monochrome)), ((grayscale)), skin spots, acnes, skin blemishes, bad anatomy,(long hair:1.4),DeepNegative,(fat:1.2),facing away, looking away,tilted head, {Multiple people}, lowres,bad anatomy,bad hands, text, error, missing fingers,extra digit, fewer digits, cropped, worstquality, low quality, normal quality,jpegartifacts,signature, watermark, username,blurry,bad feet,cropped,poorly drawn hands,poorly drawn face,mutation,deformed,worst quality,low quality,normal quality,jpeg artifacts,signature,watermark,extra fingers,fewer digits,extra limbs,extra arms,extra legs,malformed limbs,fused fingers,too many fingers,long neck,cross-eyed,mutated hands,polar lowres,bad body,bad proportions,gross proportions,text,error,missing fingers,missing arms,missing legs,extra digit, extra arms, extra leg, extra foot,
```
- Under Sampling method, select DPM++ SDE Karras.
- Set Width to 512, Height to 768 and CFG Scale to 7.
- On the right, set Batch count and Batch size to 1.
- Click Generate. You should see your portrait in under a minute.

![Sample output](/images/2023/2023-03-13-stable_diffusion_generate_ai_beauty/00013-1039552976-,best quality ,masterpiece, illustration, an extremely delicate and beautiful, extremely detailed ,CG ,unity ,8k wallpaper, Amaz.png)
