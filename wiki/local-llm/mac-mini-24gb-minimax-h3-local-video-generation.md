# Mac mini 24GB 本地 MiniMax H3 影片生成

> Sources: [AI 策略室 YouTube video](https://www.youtube.com/watch?v=VzO6PZeEkT8)（2026-11-04）；Whisper medium CUDA transcription（2026-11-07）
> Raw: [YouTube description](../../raw/local-llm/2026-11-07-mac-mini-minimax-h3-description.md); [Full Whisper Chinese SRT](../../raw/local-llm/2026-11-07-mac-mini-minimax-h3-whisper-zh-subtitles.md)
> Updated: 2026-11-07

## Overview

影片以 M5 Pro、24GB 記憶體的 Mac mini 示範透過 vpipe 在本機執行 MiniMax H3，完成文字生影片及圖生影片。作者展示 8 秒直式影片約 11 分鐘生成，並用文字生影片接續圖生影片重做一支官方時裝廣告。這是特定機器、版本與設定下的創作者實測，不是跨平台基準。

## 模型與執行環境

影片將 MiniMax H3 描述為可同時生成影像與聲音的影片模型。作者稱官方 API 最高可生成 2K、最長 15 秒；開源版預設畫質為 768p，影片指出開源版尚未包含 2K 升頻部分。其對 API 價格及模型能力的描述是影片中的說法，未在本次獨立驗證。

作者比較 ComfyUI、h3.c 與 vpipe 等 Mac 本機路徑，最後示範 vpipe，稱其為 Apple 晶片設計，並提供已接好的 H3 工作流程。影片稱最低需 16GB 記憶體及 macOS 26，權重可置於硬碟並串流載入；記憶體不足時流程會拒絕執行。這些需求與相容性應以 vpipe 及模型目前文件為準。

## 安裝與生成流程

影片示範下載免費的 vpipe Manager、指定工作資料夾、啟動伺服器，再透過瀏覽器介面載入 H3 工作流程及模型權重。作者稱首次準備需約 180GB 可用空間，完成後模型約占 65GB；首次下載與安裝約花 4 小時，視網路而定。這些數字是該次安裝經驗。

第一個文字生影片示範以 544×960 直式尺寸、192 格（8 秒）生成，24GB Mac mini 約花 11 分鐘。提示詞將人物、動作、鏡頭寫在畫面部分，並把音效及配樂描述放在聲音部分。

時裝廣告案例將原本 15 秒、8 個鏡頭的影片分成兩段，約在 7.5 秒處切開：先文字生影片，再從第一段擷取畫面作為第二段圖生影片的參考，以維持人物及服裝一致，最後合併兩段。影片並排展示官方付費 API 與本機生成結果，但未提供足以重現的完整模型、量化及推理參數。

## 後製與硬體選擇

作者提及可用 FlashVSR 放大至 1080p、用 Whisper 處理字幕，並以 Qwen3-TTS 和 ACE-Step 製作旁白及配樂。影片沒有提供完整的後製設定。

作者比較同一段 5 秒影片：64GB M4 Pro 用時 17 分多鐘，24GB M5 Pro 約 5 分半；據此建議預算優先投入晶片，標準畫質工作流 24GB 可用，想提高畫質時再考慮增加記憶體，並預留較大的儲存空間。以上是作者單次測試與個人選購建議，不能推廣成其他模型、解析度或軟體堆疊的效能結論。字幕對入門機型名稱辨識不確定，因此不列具體型號。

## 授權與證據限制

影片作者稱該開源模型在台灣可用於小型商業用途、發布時應標示 AI 生成，並稱美國、歐盟、英國及韓國不在其所述授權範圍。這是作者對授權的轉述，不是法律意見；使用前應直接核對模型目前的 LICENSE 及適用地區規範。

YouTube 未提供可用字幕或自動字幕。本次以 Whisper medium、NVIDIA GeForce RTX 4060 Laptop GPU（CUDA）轉錄，取得 83 段時間戳字幕；繁體校訂版依影片主題修正模型、工具及硬體術語，未逐句重新聽音，仍可能有誤。原始 ASR 字幕保持不變。

## Sources

- [MiniMax H3 announcement](https://www.minimax.io/blog/minimax-h3)
- [MiniMax H3 open model](https://huggingface.co/MiniMaxAI/MiniMax-H3)
- [MiniMax H3 license](https://huggingface.co/MiniMaxAI/MiniMax-H3/blob/main/LICENSE)
- [vpipe repository](https://github.com/tgo-app-dev/vpipe) and [H3 usage notes](https://github.com/tgo-app-dev/vpipe/blob/main/docs/MINIMAX-H3.md)
- [vpipe Manager releases](https://github.com/tgo-app-dev/vpipe/releases)
- [ComfyUI](https://github.com/comfyanonymous/ComfyUI), [h3.c](https://github.com/antirez/h3.c), and [Mac mini specifications](https://www.apple.com/tw/mac-mini/specs/)

## See Also

- [Mac Studio 256GB Local AI Workstation](mac-studio-local-ai-workstation.md)
- [繁體校訂字幕](../../docs/AI技術教學/20261104%20-%20Mac%20mini%20M5%20Pro%2024G%20本地%20AI%20影片生成%20-%20VzO6PZeEkT8/VzO6PZeEkT8.zh-TW.corrected.srt)
