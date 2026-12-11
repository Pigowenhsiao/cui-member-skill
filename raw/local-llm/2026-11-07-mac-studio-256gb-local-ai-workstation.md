# Mac Studio 256G 深度体验：从 0 到 1 部署一台本地大模型驱动的全能 AI 工作站

> Source: https://www.youtube.com/watch?v=sAUk7YoONRE
> Collected: 2026-11-07
> Published: 2026-10-28

> Extraction note: This raw source contains the YouTube title and description, not a full transcript. yt-dlp reported no subtitles or automatic captions; `agent-reach transcribe` could not run because no Groq or OpenAI API key is configured. Summary claims below are limited to the description.

## Video metadata

Channel: 碳基生物退役指南  
Duration: 26:47

## Original description

为了给桌面做减法，我用一台 256GB 统一内存的 Mac Studio 接管了工作台上的全部 AI 创作任务。

我先改造了外置 SSD 的散热，并对比了内外置 SSD 的读写速度，然后把配置 Mac Studio 的过程整理成了开源的一键配置工具。我还实测了 Qwen3.8-27B 原版 BF16 和 Qwen3.8 Flash Next 在 200K 长上下文与 MTP 加速下的真实吞吐，以及前端代码能力；随后在 Mac Studio 本地部署了文生图 (Qwen Image 2.1 Pro)、AI 音乐 (Yue2) 和视频生成模型 (MiniMax H3)，并让 Hermes Agent 独立调度这些本地模型制作出一支完整的 MV。视频最后我还测试了 30 核 CPU 的视频渲染速度，并总结了实战中踩过的三个大坑。

#macstudio #本地部署大模型 #本地大模型
#qwen3.8-flash #qwen3.8-27b #minimaxh3
#localai #localllm #大模型本地推理
