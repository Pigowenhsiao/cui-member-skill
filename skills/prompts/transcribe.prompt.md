---
mode: 'agent'
description: '將本地 YouTube 音訊轉為文字稿'
---

## 任務：語音轉文字

本指令處理已下載的本地音訊。若輸入是 YouTube 影片而非音訊檔，應改用 `/process`，由流程先檢查字幕，再決定是否需要下載音訊與轉錄。

確認目標 `.mp3` 存在且尚無完整文字稿後，在專案根目錄執行：

```bash
uv run skills/transcribe.py "${input:audioFilePath}"
```

轉錄模式由 `.env` 的 `WHISPER_MODE` 控制：`local`（預設）、`openai` 或 `azure`。本機模式的裝置與運算類型由 `WHISPER_DEVICE`、`WHISPER_COMPUTE_TYPE` 設定；Apple Silicon macOS 使用 MLX，其餘平台使用 faster-whisper。API 模式需有相應憑證。勿假設 CUDA 一定可用，不要為掩蓋錯誤而改用未設定的後端。

確認成功輸出與音訊同名的 UTF-8 `.txt`。保留完整內容與段落順序，不摘要、不節錄；若轉錄錯誤，回報實際錯誤並保留既有檔案。後續分析依 `skills/templates/summarize_template.md` 產生報告，文字稿完成本身不代表影片已標記為 `complete`。
