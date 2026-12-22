#!/bin/bash
cd "E:/AI Training/cui-member-skill"
LOG=logs/xl_batch12.log
run() {
  local id="$1" url="$2" title="$3"
  for attempt in 1 2; do
    echo "=== $id attempt $attempt $(date +%H:%M:%S)" >> "$LOG"
    if uv run skills/process_video.py "$url" --video-id "$id" --title "$title" --channel-key "xiao_lin_shuo" >> "$LOG" 2>&1; then
      echo "=== $id OK" >> "$LOG"; return 0
    fi
    echo "=== $id FAILED attempt $attempt" >> "$LOG"
    sleep 5
  done
  echo "=== $id GAVEUP" >> "$LOG"
}
run h4idVAkqslE "https://www.youtube.com/watch?v=h4idVAkqslE" "华尔街那些人到底在干什么？【小Lin干货】"
run C366hnsI8UI "https://www.youtube.com/watch?v=C366hnsI8UI" "数据行业大揭秘！DA/BA/DS都是啥？【小Lin干货】"
run CudzwXZHoaM "https://www.youtube.com/watch?v=CudzwXZHoaM" "英语得多好才能进华尔街？口语 发音 听力 单词量要什么水平？"
run ERK34RQq9YU "https://www.youtube.com/watch?v=ERK34RQq9YU" "聊聊市场营销/广告的玩法 (原来你这么值钱!)"
echo "=== ALL DONE $(date +%H:%M:%S)" >> "$LOG"
