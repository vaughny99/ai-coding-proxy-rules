# AI Coding Proxy Rules（AI 编程工具精选分流规则集）

> 开箱即用的 **Cursor / Claude / ChatGPT / Gemini / GitHub Copilot / Windsurf** 分流规则与终端排障脚本，适用于 **FlClash、Clash Verge Rev、Mihomo、Shadowrocket（小火箭）**。
>
> **English**: Ready-to-use routing rule-sets for AI coding tools (Cursor, Claude, ChatGPT, Gemini, GitHub Copilot, Windsurf) to prevent regional `403` blocks while keeping low-latency Hong Kong routes for regular dev traffic.

---

## 解决什么痛点？

很多开发者日常习惯用**香港节点**（延迟低、开 GitHub / 查文档快），但 OpenAI、Anthropic（Claude）与部分 Gemini / Cursor 接口长期限制香港 IP，导致：

- 网页或 IDE 报 `403 Forbidden` / `Service not available in your region`；
- 手动切去美国节点后，所有普通网页延迟又变高；
- 浏览器能打开，但 Cursor 终端、`git`、`curl` 一直连接超时。

本仓库的规则集将 **AI 编程相关域名单独定向到美国 / 日本 / 新加坡策略组**，其余日常开发流量继续走香港低延迟节点，一次配置长期省心。

---

## 规则文件清单（支持直接在线订阅）

| 文件 | 格式 / 适用客户端 | Raw 在线订阅地址 |
| --- | --- | --- |
| [`rules/ai-coding-domain.yaml`](./rules/ai-coding-domain.yaml) | Mihomo / FlClash / Clash Verge（`behavior: domain`，推荐，查询更快） | `https://raw.githubusercontent.com/vaughny99/ai-coding-proxy-rules/main/rules/ai-coding-domain.yaml` |
| [`rules/ai-coding.yaml`](./rules/ai-coding.yaml) | Mihomo / FlClash / Clash Verge（`behavior: classical`） | `https://raw.githubusercontent.com/vaughny99/ai-coding-proxy-rules/main/rules/ai-coding.yaml` |
| [`rules/shadowrocket-ai.list`](./rules/shadowrocket-ai.list) | iOS Shadowrocket / Surge 规则列表 | `https://raw.githubusercontent.com/vaughny99/ai-coding-proxy-rules/main/rules/shadowrocket-ai.list` |
| [`templates/flclash-ai-override.yaml`](./templates/flclash-ai-override.yaml) | FlClash / Mihomo 覆写模板示例 | — |
| [`templates/powershell-proxy-check.ps1`](./templates/powershell-proxy-check.ps1) | Windows PowerShell 一键检测 AI API / GitHub 连通性脚本 | — |

当前已覆盖服务：**Cursor、Claude / Anthropic / Claude Code、ChatGPT / OpenAI / Codex、Google Gemini / AI Studio / NotebookLM、GitHub Copilot、Windsurf / Codeium、Perplexity、xAI Grok、Groq、OpenRouter、HuggingFace、Poe、Replicate、v0**。

---

## 快速使用

### 1. FlClash / Clash Verge Rev / Mihomo

在你的覆写配置（Override / 扩展配置）中加入以下片段，将 `AI-US` 替换为你订阅里的美国/日本/新加坡节点组名称：

```yaml
rule-providers:
  ai-coding:
    type: http
    behavior: domain
    format: yaml
    url: "https://raw.githubusercontent.com/vaughny99/ai-coding-proxy-rules/main/rules/ai-coding-domain.yaml"
    path: ./ruleset/ai-coding-domain.yaml
    interval: 86400

rules:
  - RULE-SET,ai-coding,AI-US
```

### 2. iOS Shadowrocket（小火箭）

1. 打开 Shadowrocket → **配置** → 编辑当前 `.conf` 配置文件；
2. 在 `[Rule]` 顶部添加规则集引用（将 `AI-US` 替换为你的美区策略组名）：

```ini
RULE-SET,https://raw.githubusercontent.com/vaughny99/ai-coding-proxy-rules/main/rules/shadowrocket-ai.list,AI-US
```

### 3. Windows 终端 / Cursor 排障一键检测

遇到「浏览器能开，但 Cursor 或 PowerShell 报错」时，通常是因为未开启客户端 **TUN 模式**，或出口 IP 触发了 `403`。可直接运行仓库内的检测脚本：

```powershell
# 测试当前系统 / TUN 网络
.\templates\powershell-proxy-check.ps1

# 或临时指定本地代理端口（例如 7890）
.\templates\powershell-proxy-check.ps1 -ProxyPort 7890
```

---

## 配套图文排障文档

更详细的原理说明、报错排查步骤与客户端配置避坑指南整理在配套文档站 **[AI Coding Kit](https://aicodingkit.org/)**：

- [2026 Cursor / Claude / ChatGPT 地区限制（403 / Unavailable）排查与稳定分流配置指南](https://aicodingkit.org/guides/cursor-claude-chatgpt-403-routing-guide/)
- [FlClash 实用配置技巧：延迟测速误区、订阅缓存清理与晚高峰排障清单](https://aicodingkit.org/guides/flclash-ai-rules-and-stability-tips/)
- [Windows / macOS / Android 跨境网络客户端怎么选？一键客户端与 FlClash 实操对比](https://aicodingkit.org/guides/one-click-client-vs-clash-guide/)
- [跨境办公与 AI 编程线路怎么选？香港三网优化、美西直连与「假专线」避坑实测](https://aicodingkit.org/guides/hk-optimized-vs-us-direct-choosing-guide/)

---

## 实测环境与反馈

- 本仓库规则长期在 **香港三网优化 + 美西独立主力节点** 环境下实测维护，配套客户端下载与节点状态参考见 [aicodingkit.org/status](https://aicodingkit.org/status/)。
- 如果有新增 AI 编程工具域名（如新的 IDE / API 端点）需要补充，欢迎直接提 Issue 或 PR。
