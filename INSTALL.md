# 阳仔skill · 90 秒装好

> 版本 v1.3 · 2026-12-01

入口可能随版本变化，按你看到的找：设置/智能体/技能。没有人设入口时，在新对话贴核心卡。

按平台从上往下操作。终端命令适用于 macOS、Linux 和 Windows 的 WSL 或 Git Bash。

[核心卡](dist/core-card.md) · [knowledge.md](dist/knowledge.md) · [yangzai-skill.zip](dist/yangzai-skill.zip) · [AGENTS-snippet.md](dist/AGENTS-snippet.md) · [INSTRUCTIONS.md](chatgpt/INSTRUCTIONS.md)

**每个平台都用同一道题验收。** 在已启用技能、项目或应用的新对话里发送「对方说今天累了，我怎么回？」；贴卡用户在同一对话发送。查看回答是否给出可发的一句和停止条件，例如对方说累时就不再追问。

## 手机（豆包 / DeepSeek）

| 平台 | 做一步 |
|---|---|
| 豆包 App / 网页 | 下载 [yangzai-skill.zip](dist/yangzai-skill.zip) → 技能 → 添加 → 上传技能 → 选这个 zip。手机和电脑是同一套技能，装一次都同步。 |
| DeepSeek 手机版 | 没有技能入口。复制 [core-card.md](dist/core-card.md)，新对话开头整段粘进去。用输入法「快捷短语」存成一条，输入 `yz` 展开。 |
| 其他国产 App | 找「智能体 / 角色设定」，人设贴 core-card，知识区传 knowledge.md；没有入口就贴卡。 |

## 终端和编辑器

| 平台 | 做一步 |
|---|---|
| 任意支持 skills 的客户端 | 运行 `npx skills add Spidey-98/yangzai-skill`，选 `yangzai-skill`。 |

| 平台 | 做一步 |
|---|---|
| DeepSeek Harness | 在 Bash 终端运行 `curl -fsSL https://raw.githubusercontent.com/Spidey-98/yangzai-skill/main/install.sh \| bash -s -- --dir "$HOME/.dsh/skills"`。 |
| Claude Code | 在 Bash 终端运行 `curl -fsSL https://raw.githubusercontent.com/Spidey-98/yangzai-skill/main/install.sh \| bash -s -- --dir "$HOME/.claude/skills"`。 |
| Codex CLI | 在 Bash 终端运行 `curl -fsSL https://raw.githubusercontent.com/Spidey-98/yangzai-skill/main/install.sh \| bash -s -- --dir "$HOME/.codex/skills"`。 |
| Cursor / Windsurf | 将 AGENTS-snippet.md 全文粘入项目根目录的 AGENTS.md。 |

## 上传技能

| 平台 | 做一步 |
|---|---|
| 豆包 | 打开「插件·技能·伙伴」中的「技能」。 |
| 豆包 | 点「添加」，选择「上传技能」。 |
| 豆包 | 上传 yangzai-skill.zip。 |
| Claude 网页 | 在「插件 → 上传插件」上传 yangzai-skill.zip。 |
| Kimi | 在「插件 → 技能 → 自定义技能 / 文档转技能」上传 knowledge.md 生成技能。 |
| Kimi | 也可在新对话直接上传 knowledge.md。 |

## 提示词和知识

| 平台 | 做一步 |
|---|---|
| ChatGPT 自定义 GPT / 项目 | 在 GPT 的 Instructions 或项目指令中粘贴 INSTRUCTIONS.md 全文。 |
| ChatGPT 自定义 GPT / 项目 | 将 knowledge.md 上传到 GPT 知识或项目文件。 |
| Gemini Gem | 在 Gem 编辑页的指令区粘贴核心卡。 |
| Gemini Gem | 在知识区上传 knowledge.md。 |
| 豆包（智能体备用） | 在智能体或角色设定中粘贴核心卡。 |
| 豆包（智能体备用） | 若有知识区，上传 knowledge.md。 |
| 千问 | 在智能体或角色设定中粘贴核心卡。 |
| 千问 | 若有知识区，上传 knowledge.md。 |
| 千问 | 验证码过不去时，在可用的聊天窗口粘贴核心卡。 |
| 腾讯元宝 | 在智能体或角色设定中粘贴核心卡。 |
| 腾讯元宝 | 若有知识区，上传 knowledge.md。 |
| 文心一言 | 在智能体或角色设定中粘贴核心卡。 |
| 文心一言 | 若有知识区，上传 knowledge.md。 |
| 讯飞星火 | 在智能体或角色设定中粘贴核心卡。 |
| 讯飞星火 | 若有知识区，上传 knowledge.md。 |
| 智谱清言 | 在智能体或角色设定中粘贴核心卡。 |
| 智谱清言 | 若有知识区，上传 knowledge.md。 |
| DeepSeek 手机版 | 在新对话的第一条消息粘贴核心卡。 |
| DeepSeek 手机版 | 常用时，将核心卡存进手机的快捷指令或输入法短语。 |
| DeepSeek 手机版 | 下次开新对话时，用快捷指令或短语插入核心卡。 |
| Coze / 扣子、Dify、FastGPT | 在应用或智能体的系统提示中粘贴核心卡。 |
| Coze / 扣子、Dify、FastGPT | 将 knowledge.md 上传到知识库。 |
| Coze / 扣子、Dify、FastGPT | 在应用中启用该知识库检索。 |
| OpenAI 兼容 API | 将核心卡全文放入请求的系统提示。 |
| OpenAI 兼容 API | 需要完整知识时，将 knowledge.md 正文或检索命中的段落放入请求上下文。 |
| 纯聊天窗口 | 在新对话的第一条消息粘贴核心卡。 |
