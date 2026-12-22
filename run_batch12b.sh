#!/bin/bash
cd "E:/AI Training/cui-member-skill"
LOG=logs/xl_batch12b.log
: > "$LOG"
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
run qCn3WRG36Sc "https://www.youtube.com/watch?v=qCn3WRG36Sc" "聊聊英国首富 ｜Dyson的故事"
run Vo8pEe615eQ "https://www.youtube.com/watch?v=Vo8pEe615eQ" "私募风投大佬都在怎么玩？【小Lin干货】"
run CudzwXZHoaM "https://www.youtube.com/watch?v=CudzwXZHoaM" "英语得多好才能进华尔街？口语 发音 听力 单词量要什么水平？"
run h4idVAkqslE "https://www.youtube.com/watch?v=h4idVAkqslE" "华尔街那些人到底在干什么？【小Lin干货】"
run C366hnsI8UI "https://www.youtube.com/watch?v=C366hnsI8UI" "数据行业大揭秘！DA/BA/DS都是啥？【小Lin干货】"
echo "=== ALL DONE $(date +%H:%M:%S)" >> "$LOG"