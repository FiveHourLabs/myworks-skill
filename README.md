# MyWorks · 个人周回顾

[FiveHourLabs](https://github.com/FiveHourLabs)　·　免费技能　·　Agent Skills

这周做了不少事，哪一项值得写进周报？用支持 Agent Skills 的工具留下你做决定的理由和可核对的结果。按一周的变化挑选、改写和导出，再把方法用到下一次工作。免费使用，笔记在本机，无需 MyWorks 账号。

**先看示例**　下载 [Start.html](skills/myworks/assets/Start.html) 原文件后在浏览器打开。页面中的读书会为虚构案例。选择时间线上的节点看看哪次决定改变了结果，再试试「确认加入周报」。网页不会自动上传文件。

## 无需 Node 或 npx 的安装

如果只是想安装 Skill，不需要 Node.js、npm、npx 或 Git。安装脚本从 GitHub 下载发布内容，覆盖前会询问，并会把旧目录改名备份。

Codex 用户也可以直接把这个网址发给 Codex，并要求使用内置的 `$skill-installer` 安装它：

https://github.com/FiveHourLabs/myworks-skill/tree/main/skills/myworks

Codex 会在执行本机写入前显示安装动作。确认后，重新开始一个会话即可使用 `$myworks`。这条路径使用 Codex 自带的 Python 安装器，不需要 npx。

macOS / Linux 的 Codex 用户

```sh
curl --fail --location https://raw.githubusercontent.com/FiveHourLabs/myworks-skill/main/install.sh -o /tmp/myworks-install.sh
sh /tmp/myworks-install.sh --agent codex
```

Claude Code 用户把命令中的 `codex` 改成 `claude-code`。需要脚本直接覆盖已有目录时再加 `--yes`。

Windows PowerShell 用户

```powershell
$installer = Join-Path $env:TEMP 'myworks-install.ps1'
Invoke-WebRequest https://raw.githubusercontent.com/FiveHourLabs/myworks-skill/main/install.ps1 -OutFile $installer
powershell -ExecutionPolicy Bypass -File $installer -Agent codex
```

这条路径适合把本页网址交给 Codex。Codex 可以读取说明、下载脚本并在执行前展示本机变更，用户确认后才会写入个人 Skill 目录。网页本身不会静默写入本机文件。

## 多种 Agent 工具的适配边界

MyWorks 的核心内容是可移植的 `skills/myworks/SKILL.md`。安装提示词不会假设工具一定是 Codex 或 Claude Code，而是要求当前 Agent 先识别自己的原生扩展方式。

- 支持 Agent Skills 目录的工具，例如 Codex、Claude Code、Qwen Code、OpenCode，直接安装 `skills/myworks`，并按工具说明选择个人目录或项目目录。
- 支持插件市场的工具，安装仓库中的插件清单。
- 使用规则文件、命令或扩展目录的工具，例如 Cursor、Windsurf、Cline、Roo Code、Kilo Code、Trae 等，作为适配目标，由当前 Agent 按工具格式映射同一份 Skill 内容。WorkBuddy 可以通过 SkillHub 或“上传技能”导入包含 `SKILL.md` 的 ZIP。
- 支持 MCP 的工具，可以另外接入本机 Bridge。公开 Vercel 页面本身不提供本机 MCP 服务。

最后一类工具的目录和配置格式各不相同。当前版本保证提示词、无 npx 安装脚本和原始 Skill 文件可用，不把每个工具都宣称为已经完成原生一键安装。后续会按真实试用反馈增加适配器和验证矩阵。

## Codex 插件安装

这个仓库同时提供 Codex 插件清单。当前 Codex CLI 可以直接使用插件市场安装，不需要 Node.js 或 npx。

```sh
codex plugin marketplace add FiveHourLabs/myworks-skill
codex plugin add myworks@fivehourlabs
```

安装后重启 Codex。ChatGPT 桌面端可以在 Plugins Directory 里选择这个市场并安装 MyWorks。公开插件目录收录仍需要单独提交审核，收录后用户可以在 ChatGPT / Codex 的插件界面安装，不再需要执行上述命令。

## 通过 Git 安装

在线安装地址为 https://github.com/FiveHourLabs/myworks-skill。

先检查[技能文件](skills/myworks/SKILL.md)与来源。在线安装需要 Git 和 Node.js 22.20 或更高版本。在运行客户端的同一环境中执行。安装前保留同名技能目录里的自定义内容，覆盖安装会替换整个目录。已手动放到 Codex 个人目录的旧版请先移出，避免同名冲突。Node.js 20 会在安装器完成复制后出现 `Map.groupBy is not a function`，请升级到 Node.js 22，或者使用上面的无 npx 安装脚本。

Claude Code 用户

```sh
npx skills@1.12.2 add FiveHourLabs/myworks-skill -g -a claude-code -s myworks --copy
```

Codex 用户

```sh
npx skills@1.12.2 add FiveHourLabs/myworks-skill -g -a codex -s myworks --copy
```

重新开一个会话。Claude Code 输入 `/myworks`，Codex 输入 `$myworks`。通过上述命令安装后，阅读器分别位于用户主目录中的 `.claude/skills/myworks/assets/Start.html` 或 `.agents/skills/myworks/assets/Start.html`。使用自定义配置时请核对实际路径。技能安装工具和 AI 客户端分别适用各自的数据政策。

## 手动安装和退出

从 GitHub 选择 **Code → Download ZIP** 后全部解压，打开 `skills/myworks/assets/Start.html`。如果拿到独立试用包，直接打开解压目录里的 `Start.html`。按「安装与使用」选择 Windows 原生、WSL 或 macOS / Linux，复制整个 `myworks` 文件夹到相应的个人技能目录。离线方案无需额外的编程运行环境。Windows 原生和 WSL 默认使用各自的主目录。

- 保存一条真实决定，确认结果有据可查。用新会话找回理由。下次有变化就追加进展。
- 从主目录 MyWorks/records 选择几份 Markdown 文件，按周和项目核对。只导出自己确认的文字和待核实项。重开前用「本地数据」下载私密备份，换设备可重新导入。
- 同一会话里可以授权关键节点记录，也可以随时暂停。触发依赖模型判断，无常驻进程。整理内容会经过所使用的模型，工作资料请遵守所在环境的规定。
- 用命令安装时可用 `npx skills@1.12.2 remove myworks -g -a claude-code` 或将末尾改为 `codex`。手动安装只移除对应技能文件夹。记录、导出和备份仍由自己保管。
- 若要反馈，请只提供脱敏概述、客户端版本和复现步骤。请勿发送笔记、工作文件或聊天原文。
