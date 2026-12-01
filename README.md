# 阳仔skill · Yangzai Skill

> 版本 v1.3 · 2026-12-01

**手机三步装好（豆包）**：下载 → 豆包「技能 → 添加 → 上传技能」→ 选 zip。详见 [手机安装](#手机安装豆包三步)。

一条命令（支持 skills 的客户端）：

```bash
npx skills add Spidey-98/yangzai-skill
```

装不上？看 [INSTALL.md](INSTALL.md) 或在线安装页 **https://spidey-98.github.io/yangzai-skill/**。

> 一个给 AI agent 用的中文社交 skill：把「这句话怎么回」「这次约会怎么安排」「我心态崩了」「展示面怎么拍」拆成**可执行的一步 + 判断依据 + 停止条件**。
>
> A Chinese-language dating & social skill for AI agents. Not a script collection — a decision procedure with evidence labels and stop conditions.

[![License: CC BY-NC-SA 4.0](https://img.shields.io/badge/License-CC%20BY--NC--SA%204.0-lightgrey.svg)](LICENSE)
[![skills.sh](https://img.shields.io/badge/npx%20skills%20add-Compatible-green)](https://skills.sh)
[![豆包](https://img.shields.io/badge/%E8%B1%86%E5%8C%85-%E5%8E%9F%E7%94%9F%E6%94%AF%E6%8C%81-1a73e8)](platforms/doubao.md)

---

## 它解决什么

大多数「恋爱话术」的问题是：给一句台词，不告诉你**什么时候用、什么时候该停**。这个 skill 反过来：

- 先判断你现在在哪个阶段（开场 / 话题 / 情绪 / 暧昧 / 邀约 / 收尾）
- 再给**一句**可发的回复，标「示例，不是台词」
- 最后给**停止条件**：什么信号出现时，你就不要再推进

它不教你打压、服从测试、冷暴力、假装有伴侣。不是道德姿态，是这些做法在真实关系里会反噬——`references/06-case-library.md` 里写了为什么。

## 谁能装

| 你在哪里用 | 安装方式 |
|---|---|
| 终端、编辑器 | [运行命令或复制项目规则](INSTALL.md#终端和编辑器) |
| Claude 网页、豆包、Kimi | [上传技能或文档](INSTALL.md#上传技能) |
| 其他网页、手机、智能体、API | [复制核心卡或添加知识](INSTALL.md#提示词和知识) |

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

## 手机安装（豆包，三步）

中国用户最常用的是豆包和 DeepSeek 手机版，两者情况不同：

| App | 能不能装 | 怎么做 |
|---|---|---|
| **豆包** | ✅ 原生支持 SKILL.md | 下载 `dist/yangzai-skill.zip` → 豆包 App「我的 → 插件·技能 → 技能 → 添加 → 上传技能」→ 选这个 zip |
| **DeepSeek 手机版** | ❌ 没有技能/系统提示入口 | 复制 `dist/core-card.md`，新对话第一段粘进去，再问问题 |

豆包装好之后，在对话里点技能卡片上的「使用」，或者直接说「用阳仔skill 看看这句话怎么回」。

扫码在手机上打开安装页：

<img src="assets/qr.svg" alt="安装页二维码" width="160">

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
