# STATUS_2026-10-26_AI-tutorial-playlist.md

## 本次變更

執行 `/process`，並額外處理播放清單：
`https://www.youtube.com/playlist?list=PLwN0b0nVFyUgxmwZGDjwzCXHJT2luSiH8`。

先比對 `logs/download.log`、`docs/download_log.md` 與既有 `docs/` 產物，15 個影片 ID 均無既有紀錄或輸出；逐支下載後，`logs/download.log` 新增 15 筆（第 147–161 行）。播放清單為 101事務所的 AI 教學內容，歸檔至既有分類 `docs/AI技術教學/`，避免與美投財經內容混放。

每支影片均產生 MP3、中繼資料 JSON、逐字稿與摘要；摘要檔名包含影片標題與影片 ID：

- 2026-10-11 `ABUd4-0TR7w`：`docs/AI技術教學/20261011 - 不再害怕數學！只要手機拍照，NotebookLM+Antigravity把課本變成引導解題的AI 家教、學霸筆記、3D解說動畫、測 - ABUd4-0TR7w/ABUd4-0TR7w.mp3`、`ABUd4-0TR7w.info.json`、`ABUd4-0TR7w.txt`、`不再害怕數學！只要手機拍照，NotebookLM+Antigravity把課本變成引導解題的AI 家教、學霸筆記、3D解說動畫、測 - ABUd4-0TR7w - summary.md`
- 2026-08-18 `9wUzv9SoHvg`：`docs/AI技術教學/20260818 - 不用買書了! 10分鐘、3步驟，用Antigravity 做出 1萬字多益互動單字卡 - 9wUzv9SoHvg/9wUzv9SoHvg.mp3`、`9wUzv9SoHvg.info.json`、`9wUzv9SoHvg.txt`、`不用買書了! 10分鐘、3步驟，用Antigravity 做出 1萬字多益互動單字卡 - 9wUzv9SoHvg - summary.md`
- 2026-08-02 `neGHZeESa4k`：`docs/AI技術教學/20260802 - 高手這樣準備英文考試! NotebookLM+Antigravity 用課本照片量產5種測驗題+3種教材，100%對準大考命題趨勢 - neGHZeESa4k/neGHZeESa4k.mp3`、`neGHZeESa4k.info.json`、`neGHZeESa4k.txt`、`高手這樣準備英文考試! NotebookLM+Antigravity 用課本照片量產5種測驗題+3種教材，100%對準大考命題趨勢 - neGHZeESa4k - summary.md`
- 2026-06-07 `mul1ufHGGVE`：`docs/AI技術教學/20260607 - 【NotebookLM+Gemini】AI幫你改履歷、陪你模擬面試，一次搞定 - mul1ufHGGVE/mul1ufHGGVE.mp3`、`mul1ufHGGVE.info.json`、`mul1ufHGGVE.txt`、`【NotebookLM+Gemini】AI幫你改履歷、陪你模擬面試，一次搞定 - mul1ufHGGVE - summary.md`
- 2026-05-15 `PPjCOGSuF1k`：`docs/AI技術教學/20260515 - [AI Studio] 一刀未剪，實測AI真人語音互動模擬面試，深挖你的回答。 - PPjCOGSuF1k/PPjCOGSuF1k.mp3`、`PPjCOGSuF1k.info.json`、`PPjCOGSuF1k.txt`、`[AI Studio] 一刀未剪，實測AI真人語音互動模擬面試，深挖你的回答。 - PPjCOGSuF1k - summary.md`
- 2026-04-12 `FmnwKAZGVls`：`docs/AI技術教學/20260412 - 不再怕講英文！只要跟AI聊天，Gemini 把真人發音單字卡變成24小時 AI口說教練、精準評分、口音友善 輕鬆開口說英文、打破完 - FmnwKAZGVls/FmnwKAZGVls.mp3`、`FmnwKAZGVls.info.json`、`FmnwKAZGVls.txt`、`不再怕講英文！只要跟AI聊天，Gemini 把真人發音單字卡變成24小時 AI口說教練、精準評分、口音友善 輕鬆開口說英文、打破完 - FmnwKAZGVls - summary.md`
- 2026-03-15 `QEzuRApO6fA`：`docs/AI技術教學/20260315 - 不要再死背單字！只要跟AI聊天，NotebookLM+ Gemini 把7000單字變成24小時 AI記憶教練、強迫記憶單字卡、精 - QEzuRApO6fA/QEzuRApO6fA.mp3`、`QEzuRApO6fA.info.json`、`QEzuRApO6fA.txt`、`不要再死背單字！只要跟AI聊天，NotebookLM+ Gemini 把7000單字變成24小時 AI記憶教練、強迫記憶單字卡、精 - QEzuRApO6fA - summary.md`
- 2026-02-12 `hr8dDOMxwzM`：`docs/AI技術教學/20260212 - 我如何用NotebookLM+ Gemini 破解大考英文得分盲點，以人類經驗否決AI建議，打造4周極限衝刺計畫 課本拍照作教材還 - hr8dDOMxwzM/hr8dDOMxwzM.mp3`、`hr8dDOMxwzM.info.json`、`hr8dDOMxwzM.txt`、`我如何用NotebookLM+ Gemini 破解大考英文得分盲點，以人類經驗否決AI建議，打造4周極限衝刺計畫 課本拍照作教材還 - hr8dDOMxwzM - summary.md`
- 2026-01-22 `I40w0CiP-5k`：`docs/AI技術教學/20260122 - 不要再補英文了！只要手機拍照，NotebookLM+ Gemini 把課本變成24小時 AI 家教、學霸筆記、測驗題、真人發音單字 - I40w0CiP-5k/I40w0CiP-5k.mp3`、`I40w0CiP-5k.info.json`、`I40w0CiP-5k.txt`、`不要再補英文了！只要手機拍照，NotebookLM+ Gemini 把課本變成24小時 AI 家教、學霸筆記、測驗題、真人發音單字 - I40w0CiP-5k - summary.md`
- 2025-07-14 `0xw17fRNV6I`：`docs/AI技術教學/20250714 - 【Gemini 2.5 Flash】日本泡麵怎麼吃？AI 直接看包裝，解釋給我聽 - 0xw17fRNV6I/0xw17fRNV6I.mp3`、`0xw17fRNV6I.info.json`、`0xw17fRNV6I.txt`、`【Gemini 2.5 Flash】日本泡麵怎麼吃？AI 直接看包裝，解釋給我聽 - 0xw17fRNV6I - summary.md`
- 2025-02-12 `bY-lX_S5_9Y`：`docs/AI技術教學/20250212 - 2025一定要學會 Google Gemini 2.0- 七個腦洞大開的AI使用方法 勝過ChatGPT、Perplexity - bY-lX_S5_9Y/bY-lX_S5_9Y.mp3`、`bY-lX_S5_9Y.info.json`、`bY-lX_S5_9Y.txt`、`2025一定要學會 Google Gemini 2.0- 七個腦洞大開的AI使用方法 勝過ChatGPT、Perplexity - bY-lX_S5_9Y - summary.md`
- 2025-01-25 `xhx5XDLH_ts`：`docs/AI技術教學/20250125 - AI 將取代真人教練？ 現場實測Google Gemini 2.0 即時網球賽分析 AI跟你一起看比賽 - xhx5XDLH_ts/xhx5XDLH_ts.mp3`、`xhx5XDLH_ts.info.json`、`xhx5XDLH_ts.txt`、`AI 將取代真人教練？ 現場實測Google Gemini 2.0 即時網球賽分析 AI跟你一起看比賽 - xhx5XDLH_ts - summary.md`
- 2025-01-06 `Fxne2FgHerQ`：`docs/AI技術教學/20250106 - AI將終結真人教學 AI取代人類講師 現場實測Google Gemini 2.0 即時視訊教學 AI教你用Canva做簡報 - Fxne2FgHerQ/Fxne2FgHerQ.mp3`、`Fxne2FgHerQ.info.json`、`Fxne2FgHerQ.txt`、`AI將終結真人教學 AI取代人類講師 現場實測Google Gemini 2.0 即時視訊教學 AI教你用Canva做簡報 - Fxne2FgHerQ - summary.md`
- 2024-12-20 `Pbx268YJYJY`：`docs/AI技術教學/20241220 - Google Gemini 2.0 也有眼睛啦 Google AI Gemini 2.0 視力 實測 過目不忘的超級AI助手 - Pbx268YJYJY/Pbx268YJYJY.mp3`、`Pbx268YJYJY.info.json`、`Pbx268YJYJY.txt`、`Google Gemini 2.0 也有眼睛啦 Google AI Gemini 2.0 視力 實測 過目不忘的超級AI助手 - Pbx268YJYJY - summary.md`
- 2024-12-14 `GwCE1mdIl1A`：`docs/AI技術教學/20241214 - ChatGPT 竟然看得見我了？！ 史上最強 AI 語音助理登場！ - GwCE1mdIl1A/GwCE1mdIl1A.mp3`、`GwCE1mdIl1A.info.json`、`GwCE1mdIl1A.txt`、`ChatGPT 竟然看得見我了？！ 史上最強 AI 語音助理登場！ - GwCE1mdIl1A - summary.md`

## 驗證結果

- 15/15 影片均完成下載、歸檔、轉錄及摘要；目錄檢視確認每支影片的四個輸出檔均存在且非空。
- 13 支使用 YouTube 自動字幕（zh-TW／zh）；`9wUzv9SoHvg`、`PPjCOGSuF1k` 無可用中文字幕，改以 GPU Whisper medium 轉錄。
- 三組獨立內容審查合計 15/15 通過；未發現摘要與逐字稿矛盾、關鍵步驟無依據或明顯辨識誤讀。
- CUI 最新 ID `-KEiJYRL4H4` 已在先前紀錄完成下載、轉錄及摘要；本次掃描因現有 Cookies 無效而無法讀取會員內容。美投侃最新 ID `DiDuGTf_-0g` 已有處理紀錄與摘要。依 `/process` 條件，兩頻道皆無需重新下載，因此略過 `/compare`、Gist 同步及 Vault 封存。

## 仍失敗／風險

字幕端點對部分語言回覆 429 或無 zh-Hant／zh-TW 軌；已改用實際可用的字幕語言，兩支無中文字幕者以 Whisper 補齊。ASR 仍可能有專有名詞錯誤，摘要已提醒以原影片核對。

Docker Linux 容器直接執行無獨立依賴宣告的 `uv run` 時，會嘗試安裝 `pyproject.toml` 中僅支援 Windows 的 PyTorch wheel；字幕轉錄以 `uv run --no-project` 執行，兩支 Whisper fallback 使用容器內 GPU runtime，未使用主機 Python 執行專案程式。

## 下一步

下次掃描小翠會員內容前更新 YouTube Cookies。只有當 `/scan_cui` 或 `/scan_meitou` 發現新影片並產生摘要時，再執行 `/compare`、Gist 同步與 `sync_vault.py`；本次未推送或封存。