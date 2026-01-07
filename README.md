# AI Pocket Evolution (APE)

Offline AI sa Android, dala sa USB. Ang specs ng phone ang gumagana; baunan lang ang USB.

## Ihanda (may internet, isang beses lang)

Sa Windows, mula sa folder ng repo (palitan ang `D:` kung iba ang letter ng USB):

    powershell -ExecutionPolicy Bypass -File .\download.ps1 -Dest D:\AI-Pocket-Evolution

## Gamitin sa phone (kahit walang internet)

1. Isaksak ang USB (USB-C o OTG).
2. I-install ang PocketPal APK mula sa `AI-Pocket-Evolution`.
3. Kopyahin ang `.gguf` sa phone: Qwen 3.5 4B (~3GB) kung 8GB RAM pataas, Gemma 3 1B (~0.8GB) kung mas mababa.
4. PocketPal > Models > + > Add local model.
5. I-test nang naka-airplane mode.

## Paalala

- Huwag umasa rito para sa gamot o diagnosis. Puwedeng mali ang sagot ng maliit na model.
- Hindi kasama sa repo ang APK at model dahil masyadong malaki para sa GitHub (100MB limit bawat file).
- May sariling lisensya ang PocketPal (MIT) , Gemma (Gemma Terms of Use), at Qwen (tingnan ang model page).
