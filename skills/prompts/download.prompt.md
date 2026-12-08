---
mode: 'agent'
description: '下載 YouTube 影片音訊與中繼資料'
---

## 任務：下載音訊

在專案根目錄執行下載器，並使用 `uv run`：

```bash
uv run skills/download_audio.py "${input:url}"
```

確認工具回報的輸出位置包含音訊檔與 `.info.json` 中繼資料；以命令實際回報為準，不自行假設路徑或改名。會員影片依 `.env` 的 `COOKIES_PATH` 或 `COOKIES_BROWSER` 設定取得登入資訊；Cookies 是敏感憑證，不要讀出、複製或提交。

`/download` 僅執行下載，不代表文字稿或摘要已完成，也不自動觸發後續處理。完整的字幕優先與可恢復流程請使用 `/process`。若下載失敗，回報實際錯誤，不要宣稱已完成或把錯誤當成沒有新影片。所有回覆使用繁體中文。
