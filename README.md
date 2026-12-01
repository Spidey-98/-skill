# 阳仔skill · Yangzai Skill

> 一个给 AI agent 用的中文社交 skill：把「这句话怎么回」「这次约会怎么安排」「我心态崩了」「展示面怎么拍」拆成**可执行的一步 + 判断依据 + 停止条件**。
>
> A Chinese-language dating & social skill for AI agents. Not a script collection — a decision procedure with evidence labels and stop conditions.

[![License: CC BY-NC-SA 4.0](https://img.shields.io/badge/License-CC%20BY--NC--SA%204.0-lightgrey.svg)](LICENSE)

---

## 它解决什么

大多数「恋爱话术」的问题是：给一句台词，不告诉你**什么时候用、什么时候该停**。这个 skill 反过来：

- 先判断你现在在哪个阶段（开场 / 话题 / 情绪 / 暧昧 / 邀约 / 收尾）
- 再给**一句**可发的回复，标「示例，不是台词」
- 最后给**停止条件**：什么信号出现时，你就不要再推进

它不教你打压、服从测试、冷暴力、假装有伴侣。不是道德姿态，是这些做法在真实关系里会反噬——`references/06-case-library.md` 里写了为什么。

## 谁能装

| 客户端 | 支持方式 | 怎么装 |
|---|---|---|
| **DeepSeek Harness** | 原生（`~/.dsh/skills/`） | `curl -fsSL https://raw.githubusercontent.com/Spidey-98/yangzai-skill/main/install.sh \| bash` |
| **Claude Code** | 原生（`~/.claude/skills/`） | `install.sh --dir ~/.claude/skills` |
| **Claude 网页/桌面版** | 原生（上传 zip） | 下载 [`dist/yangzai-skill.zip`](dist/yangzai-skill.zip) → Settings → Capabilities → Skills → Upload |
| **Codex CLI** | 原生（`~/.codex/skills/`） | `install.sh --dir ~/.codex/skills` |
| **ChatGPT / 自定义 GPT / Gemini Gem** | 非原生：提示词 + 知识文件 | 用 [`chatgpt/INSTRUCTIONS.md`](chatgpt/INSTRUCTIONS.md) 当系统提示，上传 [`chatgpt/KNOWLEDGE.md`](chatgpt/KNOWLEDGE.md) 当知识 |
| **豆包** | **原生**（2026-12-01 实测） | 插件·技能 → 添加 → 上传技能，传 `dist/yangzai-skill.zip`（[步骤](platforms/doubao.md)） |
| **千问 / Kimi / 元宝 / 文心** | 非原生：建智能体或文档转技能 | 设定描述贴 [`platforms/core-card.md`](platforms/core-card.md)，知识库传 `chatgpt/KNOWLEDGE.md`（[Kimi 做法](platforms/kimi.md)） |
| **DeepSeek 手机版** | 非原生：没有系统提示入口 | 每次开新对话贴核心卡，用快捷指令/文本替换自动粘贴（[做法](platforms/deepseek-mobile.md)） |
| **Cursor / Windsurf / 其他 IDE agent** | 非原生：当规则文件 | 把 `SKILL.md` 拖进项目，`AGENTS.md` 里写一句「遇到聊天/约会/心态问题先读 skills/yangzai-skill/SKILL.md」 |
| **只能聊天的网页模型** | 手动 | 把 `SKILL.md` 全文贴进对话开头 |

> 这个 skill 是纯 Markdown，没有脚本、没有依赖、没有工具调用，所以任何支持「读一个文件当指令」的模型都能用；差别只在有没有 `skills/` 这个约定目录。

## 装法（原生客户端）

```bash
# DeepSeek Harness
curl -fsSL https://raw.githubusercontent.com/Spidey-98/yangzai-skill/main/install.sh | bash

# 其他目录（Claude Code / Codex）
curl -fsSL https://raw.githubusercontent.com/Spidey-98/yangzai-skill/main/install.sh | bash -s -- --dir ~/.claude/skills

# 或者 clone 后手动复制
git clone https://github.com/Spidey-98/yangzai-skill.git
cp -r yangzai-skill/skills/yangzai-skill ~/.dsh/skills/
```

## 用完第一步：填你自己的档案

公开版**没有「你」**。打开 `references/01-profile.md`，把三条填掉：你是谁、你在做什么、你的展示面。不填也能用，但它不会替你编学历、收入、行程。

## 目录

```
skills/yangzai-skill/
├── SKILL.md                     # 路由：什么情况读哪个文件
└── references/
    ├── 01-profile.md            # 你的档案（先填）
    ├── 02-aesthetic-playbook.md # 展示面：机位、光位、文案、节奏
    ├── 03-chat-state-machine.md # 聊天阶段机 + 真实对话校准原则
    ├── 04-dating-execution.md   # 约会：选址、90 分钟动线、预算、收尾
    ├── 05-mindset-core.md       # 心态：已读不回、被拒、比较、正事冲突
    ├── 06-case-library.md       # 五种高频误判模式
    └── 07-update-protocol.md    # 新素材怎么入库、假设怎么核销
```

## 设计原则

1. **动作优先。** 每个回答先给你现在能做的一步，再讲为什么。
2. **证据分级。** 没有原话、原片、数据，就写 `[待验证假设]`，并写「缺什么 / 最小验证动作」。
3. **停止条件。** 任何建议都必须写清楚什么情况下停。
4. **不编。** 不虚构对方动机，不虚构导师原话，不虚构营业信息。
5. **成年、自愿、可退出。** 这是前置条件，不是免责声明。

## 证据来源

- 抖音/B站公开搜索结果的标题级样本（496 条：作者、标题、点赞、时长），**没有逐字稿**，所以只用「从标题与点赞分布可见……」这种表述。
- 真实聊天记录的**归纳**（公开版不含原文、代号、行号）。
- 公开可见的心理学框架：自我决定论、习得性无助、自我暴露节奏、低压力邀约。

## 关于隐私

仓库里的公开版做过脱敏：不含真实姓名、城市、学校、账号名、真实对话原文与当事人信息。构建时有一道 leak scan，任何个人标识残留会让构建失败。

## 更新

本地 skill 更新后，`tools/sync_github.sh` 会重新生成公开版（脱敏 + 泄漏扫描）→ 有变化就 commit → push。一个常驻 watcher 每 2 分钟检查一次，所以你在本地改完，几分钟内这里就会同步。版本记录见 [CHANGELOG.md](CHANGELOG.md)。

公开版永远不直接手改：改 `public-overrides/` 或源文件，再重新构建。

## 许可

[CC BY-NC-SA 4.0](LICENSE)：可自由使用、修改、分享，需署名、非商业、相同方式共享。
