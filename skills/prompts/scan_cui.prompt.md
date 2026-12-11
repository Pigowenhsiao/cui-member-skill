---
mode: 'agent'
description: '掃描並處理小翠時政財經尚未完成的影片'
---

## 任務：掃描小翠時政財經

從專案根目錄執行單一頻道掃描：

```bash
uv run skills/list_new_videos.py --channel cui --format json
```

確認命令成功且輸出為有效 JSON。只處理 `groups[].videos[]` 中的影片；`total: 0` 才代表目前沒有待處理影片。Cookie、網路、解析或其他錯誤都必須回報，不能當成空結果。不要用 `logs/download.log` 判斷是否完成；掃描器只會略過 SQLite 狀態已標記為 `complete` 的影片。

對每支待處理影片，將 JSON 中的 `url`、`id`、`title` 與 `channel_key` 原樣傳給：

```text
uv run skills/process_video.py "<url>" --video-id "<id>" --title "<title>" --channel-key "<channel_key>"
```

以參數陣列安全傳遞值。處理器先取得可用字幕，只有字幕缺失或下載失敗才下載音訊並轉錄。處理成功後閱讀完整 `.txt`；若同資料夾尚無報告，依 `skills/templates/summarize_template.md` 產生繁體中文報告，不覆寫既有內容。報告存在後再執行同一命令並附加 `--mark-summarized`，讓處理器確認文字稿與報告後標記完成。`transcript_ready` 仍是待處理狀態。

單獨執行 `/scan_cui` 時只處理小翠頻道；不要掃描美投頻道、產生跨頻道比較或執行同步。逐支回報已處理、失敗與輸出路徑。
