# 512GB DDR3 伺服器以雙 Tesla V100 執行 DeepSeek

> Sources: ZZ Dream（2026-11-08）；Whisper medium CUDA transcription（2026-11-09）
> Raw: [YouTube 影片說明](../../raw/local-llm/2026-11-09-deepseek-ddr3-v100-description.md); [原始 Whisper 時間戳逐字稿](../../raw/local-llm/2026-11-09-deepseek-ddr3-v100-whisper-transcript.md)
> Corrected subtitle: [繁體中文校訂字幕](../../docs/AI技術教學/20261108%20-%20幾百G的%20DeepSeek，竟然被洋垃圾給跑起來了，速度快得出乎意料！%20-%20-h-ID81xnsc/-h-ID81xnsc.zh-TW.corrected.srt)
> Updated: 2026-11-09

## Overview

ZZ Dream 用一台雙路 Xeon、512GB DDR3 記憶體的舊伺服器，搭配 Tesla V100 與 Strata，測試本機執行 DeepSeek-V4.1-Flash-1017。影片說明稱單張 V100 約 19 tokens/s，雙卡最高約 33.5 tokens/s；另一項測試以 IQ3_S 量化執行超過 400GB 的模型，速度約 16.7 tokens/s。這些數字是創作者在特定機器與設定下的測試，不是可直接套用的效能基準。

## 硬體與模型配置

影片列出的主機板為 Inventec B600GG1-10G，使用兩顆 Intel Xeon E5-2698B v3、16 根 32GB DDR3 ECC RDIMM，總計 512GB 記憶體，並安裝兩張 NVIDIA Tesla V100。系統為 Ubuntu Linux，推理框架為 Strata。創作者在系統監控中看到 536GB 記憶體，並將差異歸因於 Linux 的統計口徑；這是影片中的解釋，本文未獨立核實。

這套方案不是把數百 GB 權重全部放進顯示卡記憶體，而是利用系統 RAM 與分層推理執行大型量化模型。影片以 DeepSeek-V4.1-Flash-1017 測試 IQ2_XS 與 IQ3_S，並提到 256K 上下文。說明文字稱 IQ3_S 模型超過 400GB，逐字稿中報出約 423GB。

## 效能與調校

單卡測試初期約 9 到 14 tokens/s，低於 OpenCode 預估的約 20 tokens/s。創作者排查後發現，記憶體插滿時主機板預設把 DDR3 頻率降到 800，而模組標示可達 1600；他在 BIOS 固定頻率後再測。影片說明將單張 V100 的結果概括為約 19 tokens/s。

另一個瓶頸是本機 Web UI 佔用 CPU 執行緒，拖慢推理。創作者改由另一台電腦透過區域網路連線，再測得雙 V100 最高約 33.5 tokens/s。對 423GB 的 IQ3_S 模型，影片報告約 16.7 tokens/s。逐字稿未能清楚交代每項測試使用的完整引擎版本、並行方式、提示內容與計時方法，因此不同測試間不宜直接比較。

## 舊伺服器的實作限制

B600GG1-10G 的記憶體插槽與 PCIe 插槽距離太近，標準尺寸顯示卡無法直接安裝，必須使用延長線。主機板只有兩個 USB 埠且沒有網卡，作者另接 USB 網路裝置；安裝第二張 V100 時也加裝風扇改善散熱。影片提到風扇噪音很大，雙卡配置仍有進一步調校空間。

這個案例展示的是用大量 DDR3 RAM、量化和分層推理換取執行大型模型的可能性。實際是否划算，仍取決於舊伺服器的取得成本、功耗、記憶體頻寬、顯示卡與 PCIe 配置、噪音，以及使用者能否自行處理相容性問題；影片沒有提供完整功耗與總成本測試。

## 證據限制

YouTube 沒有提供字幕或自動字幕。原始逐字稿由 OpenAI Whisper medium 在 NVIDIA GeForce RTX 4060 CUDA 上產生，共 251 段帶時間戳文字；繁體校訂版修正模型、主機板、記憶體與推理框架等辨識錯誤，未逐句對照音訊。RDIMM/UDIMM 附近有一處依硬體配置推定的校正，仍可能有誤。模型版本、效能數字與故障原因均為影片作者的說法，未獨立重跑或驗證。

## See Also

- [Mac Studio 256GB Local AI Workstation](mac-studio-local-ai-workstation.md)
- [Mac mini 24GB Local MiniMax H3 Video Generation](mac-mini-24gb-minimax-h3-local-video-generation.md)
