#!/bin/bash
cd "E:/AI Training/cui-member-skill"
LOG=logs/xl_batch12.log
id="$1"; url="$2"; title="$3"
echo "=== $id flock start $(date +%H:%M:%S)" >> "$LOG"
flock logs/whisper.global.lock uv run skills/process_video.py "$url" --video-id "$id" --title "$title" --channel-key "xiao_lin_shuo" >> "$LOG" 2>&1
rc=$?
if [ $rc -eq 0 ]; then echo "=== $id OK $(date +%H:%M:%S)" >> "$LOG"; else echo "=== $id FAILED rc=$rc $(date +%H:%M:%S)" >> "$LOG"; fi
exit $rc
