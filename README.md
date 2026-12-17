# Payslip Generator & Payroll Split · PaySlice

Payslip generator and payroll split: split a payroll sheet into one payslip per employee, protect each with its own password, draft one email per person, and check headcount and totals. Salary data stays local, never sent to the AI.

## Features

- Split one payroll sheet into a payslip per employee, keeping headers and merged cells
- Protect each payslip with its own password: random per person, or from the ID number
- Draft one email per employee for you to review and send
- Check that headcount and every amount column's total match the original sheet
- Salary data stays on your computer and never goes to the AI model

# 工资条拆分与工资表加密 · PaySlice

把一张工资总表（.xlsx）拆成每人一份工资条：保留原表的标题、多级表头、样式、合并单元格和列宽，每份单独加打开密码，
逐人生成邮件草稿（.eml，不自动发送），并核对人数和每个金额列的合计与总表一致。

- **只在本机处理**：工资表在你的电脑上读取、拆分、加密，不上传任何服务器；交给 AI 模型的只有列名、行号、人数和核对是否通过，
  **工资数据不经过模型**。
- **先确认、再拆分**：先预览识别出的表头行（标题行 + 多级表头）、姓名列、邮箱列和员工人数，你确认表头行范围后才拆分。
- **核对不过就不输出**：人数、每份工资条重新打开后的逐格内容、每个金额列的合计（与总表员工行之和、总表合计行）任何一项对不上，
  一个文件都不写，并说明哪里对不上。
- 结果供参考，发出前请抽查几份（需人工复核）。

## 能做什么

| 能力 | 说明 |
| --- | --- |
| 一人一表 | 每份工资条 = 表头行 + 本人那一行，样式表原样沿用；纵向合并的格子（如部门）把值填进本人行；公式换成算好的值 |
| 不串人 | 只保留被拆的那张工作表；每份文件重建共享字符串，文件里找不到别人的姓名、证件号、邮箱、工号 |
| 打开密码 | 加密方式与 Excel“用密码进行加密”相同（ECMA-376 Agile，AES-256 + SHA-512）。规则：每人随机密码（推荐，密码清单单独保存）、身份证号后 6 位、某一列的后几位、某一列的值、不加密 |
| 邮件草稿 | 每人一封标准 .eml（附件就是本人的工资条），在 Outlook、Apple 邮件、Thunderbird 等里打开、检查后自己发送 |
| 核对清单 | `核对结果.txt`（人数和每列合计）、`核对清单.csv`（每人一行）、`发送清单.csv`（收件人、主题、附件） |

输出目录长这样（以 2026 年 11 月为例）：

```
工资条-11月/
  工资条/2026年11月工资条_张三.xlsx …
  邮件草稿/2026年11月工资条_张三.eml …
  核对结果.txt  核对清单.csv  发送清单.csv
工资条-11月-密码清单.csv      ← 只有随机密码时才有，在输出目录外面，请通过另一个渠道发给本人
```

## 怎么用

### 在智能体里（DeepSeek Harness、Claude Code、Cursor、Codex）

直接说“把这张工资表拆成工资条，每人随机密码”。智能体会：

1. 调 `preview_payroll` 看结构，告诉你表头行、员工人数和识别出的列，请你确认；
2. 你确认后调 `split_payroll` 拆分到一个新文件夹；
3. 告诉你写了几份、核对是否全部通过、密码清单在哪里。

MCP 工具：

| 工具 | 作用 |
| --- | --- |
| `preview_payroll` | 预览工资表结构（表头行、列名和角色、人数、合计行、跳过的行），不返回姓名和金额 |
| `split_payroll` | 按确认过的表头行拆分、加密、写邮件草稿和核对清单；核对不过就不写任何文件 |
| `create_sample_payroll` | 写一份虚构数据的示例工资表，用来试用 |
| `open_payslice` | 打开本机页面（只监听 127.0.0.1），在页面里看真实数据、确认表头、拆分、下载 |

在 DeepSeek Harness 里还可以：预览一个 .xlsx 时点右侧工具栏的 PaySlice 按钮，在右侧栏里打开这张表；或用 `/payslice <文件>` 看结构。

### 本机页面

```sh
payslice serve --open          # 打印并打开 http://127.0.0.1:<端口>/
```

页面三步：选择 .xlsx（或“用示例工资表试试”）→ 看预览、核对表头行、勾选“我核对过了” → 选密码规则、拆分，
看核对表，下载“工资条和邮件草稿（zip）”和单独的“密码清单”。地址加 `?demo=1` 直接打开示例。
没有 Pro 时可以免费处理 5 张自己的工资表，无需登录：同一张表两小时内预览、改设置、拆分都算同一次，内置的示例工资表不计次。用完后处理新工资表需要 Pro（¥19.9 终身买断，海外 $5，7 天无理由退款）：页面直接显示微信收款码，付款后立即开通，之后可以绑定邮箱。那时示例工资表仍能看到完整的预览和拆分核对表，只是不能下载文件。

### 命令行

```sh
payslice sample --out 示例工资表.xlsx
payslice preview --file 工资表.xlsx                     # 加 --json 输出结构化结果
payslice split --file 工资表.xlsx --header-rows 1-3 --out 工资条-11月 --password random
```

`--password` 可选：`random`、`random:10`、`id-last6`、`last:<列名>:<位数>`、`column:<列名>`、`none`。
其他选项：`--sheet`、`--name-column`、`--email-column`、`--period 2026年11月`、`--subject "{月份}工资条"`、`--from`、
`--password-file`、`--ignore-total-row`（合计行不是简单求和时）。

## 须知

- 只支持 .xlsx。老式 .xls / WPS 的 .et 请先另存为 .xlsx；带打开密码的总表请先去掉密码。
- 公式要有算好的值：用程序生成、没在 Excel/WPS 里打开保存过的表，请先打开保存一次。
- 身份证号后几位容易被同事猜到（后 6 位是出生日 + 顺序码 + 校验码），更推荐每人随机密码，并通过另一个渠道发送密码；
  邮件正文里不要写出密码规则。
- 邮件草稿带“未发送”标记（`X-Unsent: 1`）。经典 Outlook 打开后是可编辑的草稿；新版 Outlook、Mac 版 Outlook 可能当作已收邮件显示，
  这时用“转发”或把附件拖进新邮件即可。
- 加密后的工资条用 Excel 打开会要求输入密码；WPS 打开加密文件请先用一两份试过再批量发送。
- 本工具不发送邮件、不保存你的工资数据；页面里的下载内容只在内存里保留 30 分钟。

## Install

### DeepSeek Harness

```bash
dsh plugin --profile web add dsh-payslip-payroll-split-payslice
```

### Claude Code, Codex and Cursor

```bash
npx -y payslip-payroll-split-payslice-mcp@latest install
```

The same program also runs as `payslice mcp` after install. Files stay on this computer.

## Example

Open the product page for a worked example and the current version: https://zhiyuanv.com/payslice.html

```bash
payslice --help
```
