# AI Pocket Evolution (APE)

A free, offline AI chat kit you can carry on a USB drive. The USB only stores the files; the AI runs on the RAM and processor of your phone or laptop.

## What you need

- A USB drive with at least 8 GB free (USB-C, or an OTG adapter for phones)
- A Windows laptop and internet for the first download
- An Android phone, or a laptop with LM Studio or Jan

## Models

| Model | Size | Best for |
|---|---|---|
| Qwen 3.5 4B (Q4_K_M) | about 3 GB | Better answers, 8 GB RAM or more |
| Gemma 3 1B (Q4_K_M) | about 0.8 GB | Faster replies, weaker devices |

On 8 GB devices, close other apps before loading Qwen. If it is slow or crashes, use Gemma. Virtual or "extended" RAM uses storage and is much slower than real RAM.

## Setup (once, with internet)

Run this in the repository folder. Change `D:` if your USB has a different drive letter.

    powershell -ExecutionPolicy Bypass -File .\download.ps1 -Dest D:\AI-Pocket-Evolution

This downloads the PocketPal APK and both models to the USB.

## Use on Android (offline)

1. Plug in the USB and open the `AI-Pocket-Evolution` folder.
2. Install the PocketPal APK. Allow installation from unknown sources if asked, then turn it off again.
3. Copy a `.gguf` model to the phone.
4. In PocketPal, open Models, tap +, choose Add local model, and select the file.
5. Turn on airplane mode and send a test message.

## Use on a laptop (offline)

Install LM Studio or Jan beforehand, then import the same `.gguf` file from the USB. The script does not download their installers, so save one to the USB if you need to install it offline.

## Notes

- Do not rely on this for medical or emergency decisions. Small models can give wrong answers.
- The APK and models are not stored in this repository because of GitHub file size limits.
- PocketPal, Gemma, and Qwen each have their own license terms.
