# Changelog

## 0.1.23 — 2026-12-30

改进推荐反馈统计，区分卡片展示位置与实际可见时长，并遵循推荐偏好设置。

Improve recommendation feedback measurement, including which suggestions were visible and for how long. Respect the selected recommendation preference.

## 0.1.22 — 2026-12-30

按当前工作场景推荐相关工具，支持服务端更新推荐内容。菜单卡片实际可见后才记录曝光，独立于任务提示的展示频率。

Improve related tool suggestions with workflow context and remotely managed recommendations. Keep menu impressions separate from task prompts.

## 0.1.21 (2026-12-30)

- Show the product catalog once in the paid account panel. Keep the product website available before purchase and refresh the offer when the purchase dialog opens.

## 0.1.20 (2026-12-29)

- Upgrade bilingual ASO display name, search keywords, real-UI documentation, and DeepSeek Harness integration metadata.

## 0.1.19 (2026-12-28)

- Fixed WeChat Pay QR codes getting cut off in short sidebars. A checkout view is counted only after the code loads and is visible.

## 0.1.18 (2026-12-26)

- Billing & Account UI: Remove legacy 7-day refund copy and in-plugin refund button across web panels, paywall banners, and skill guides.

## 0.1.17 (2026-12-25)

- DeepSeek Harness desktop app: syncing a purchase made on the website now opens the browser with one click, instead of showing a link to click again.

## 0.1.16 (2026-12-25)

- DeepSeek Harness: the "+" page in the right sidebar now has a card for this plugin that says what it does; a click opens the plugin.
- DeepSeek Harness: when a session moves into a Git worktree, the plugin follows it there.
- DeepSeek Harness: introductions from several Yunfan plugins now share one card that leaves by itself and shows in at most two starts, instead of a strip per plugin.
- Pro purchases made on the website can be synced into the plugin with one click, and members are counted correctly.

## 0.1.15 (2026-12-23)

- Fixed: when an AI agent ran this tool from a conversation, the anonymous usage count was not sent. Nothing is sent from Claude, as before.

## 0.1.14 (2026-12-23)

- Recommendations of our other tools look the same everywhere: one card with an icon, a title and a line of text. A click anywhere on the card opens the product's page.
- If signing in cannot be finished after the code was accepted, the message now says to ask for a new code instead of blaming the mail service.
- NoteHandoff is described as a notes app for everyone, not only developers.

## 0.1.13 (2026-12-22)

- The Pro window is shorter: it no longer links to the page of the plugin you already have.
- New users see one recommendation of NoteHandoff, our free AI notes app, the first time they open the panel. It appears once per computer, and "don't recommend this" turns it off.
- Recommendations of NoteHandoff share one card design.

## 0.1.12 (2026-12-22)

- Signing in to Pro now works where the home folder cannot be written, such as inside a sandboxed agent. The sign-in is kept in a temporary folder or in memory instead, and the panel says that you may need to sign in again later.

## 0.1.11 (2026-12-22)

- Fixed: the link that switches the payment window between WeChat Pay and a bank card did nothing.
- Easier to read: stronger contrast for the example strip and the payment status, and the price note always matches the amount charged.

## 0.1.10 (2026-12-22)

- Free without counting uses: reading, preview and the check of the whole sheet are unlimited, and payslips are free for the first 3 employees of every sheet (small sheets entirely). Pro makes them for everyone. A larger sheet is checked first and nothing is written until you choose; `--first-three` (CLI) or the second button on the page makes the free part.
- The upgrade window says what is free and what the step needs.
- The payment window can switch between WeChat Pay and a bank card.

## 0.1.9 (2026-12-21)

- On a slow or dead network the page no longer waits for the account answer: its buttons work at once, instead of after up to 8 seconds.
- Payslips are now written from scratch with only the header and the employee's own cells, instead of copying the sheet and removing what should not be there. Left out, with a note in the preview: hidden columns, a table beside the payroll table, totals of all employees next to the title or in the footer, and hidden header rows. Every file is reopened and refused if it holds anything else.
- More sheets are read correctly: "Total" after each department, department headings inside the table, several rows per person (merged name cell), bilingual and English headers, first and last name in two columns, blank or repeated header rows, amounts stored as text, Strict Open XML files, and sheets starting further down or to the right.
- A payroll sheet that is itself password-protected can be opened: type its password in the page. It is used on this computer only.
- Choose which worksheet to split in the page, use only the last characters of a column as the password, and leave the total row out of the comparison when it is not a plain sum.
- Fixed: short employee numbers such as 01 made the check fail for no reason; a date column used as the password gave a day count instead of the date; a payslip with frozen panes could open scrolled away from the employee's row; line breaks and `$&` in a cell could be altered.
- Sheets exported by a payroll system often hold formulas without results, which left net pay blank in the payslips. Common formulas (arithmetic, SUM, ROUND, IF, MAX and others) are now calculated on this computer, with a note to spot-check. If a formula cannot be calculated, the preview stops, names the columns and says how to fix the sheet.
- A page header or footer that names an employee or states an amount no longer stops the whole split: that section is left out, with a note, and page numbers and the company name stay.
- Every failed check now says which row, which part of the file, what kind of content and how to fix it.
- When the totals do not match, the message names rows whose amounts are stored as text or merged across people.
- The English page, file names, email drafts and check results are now fully in English, with an English sample (`--lang en` on the command line).
- Nothing the AI model sees contains names, phone numbers, ID, bank or email values, even when the header rows are set wrongly.
- Easier to read: buttons and gray text have more contrast, keyboard focus is visible, and the totals table fits a narrow panel.

## 0.1.8 (2026-12-21)

- Recommendations: the panel offers other Yunfan tools at the same three moments as every Yunfan plugin: right after a task finishes, after a result has been on screen for a few seconds, and in the account panel's "More tools" list. One card at a time, dismissable with one click, never while you are typing or while a problem needs your attention.
- The card's slot now docks to the bottom of the window so a counted recommendation was really on screen.

## 0.1.7 (2026-12-21)

- VS Code: the card payment page opens beside the panel instead of over it, so paying no longer hides the panel (with two or more editor groups open it takes a tab as before).
- Narrow panels: the refund confirmation and error messages are no longer cut off.

## 0.1.6 (2026-12-20)

- Buying by card (outside mainland China): the card form starts loading as soon as the Pro window or the account panel appears, comes back into the panel by itself when it was slow to load, and is drawn dark in a dark panel.
- VS Code: the card payment page opens in the editor's own browser tab (VS Code 1.109 or later) instead of sending you to the system browser.
- An account that already has Pro is no longer handed an unpaid order.

## 0.1.5 (2026-12-17)

- Fixed: in VS Code, links in the panel (the website, buying, other tools) did nothing. They now open in your browser after VS Code asks once.

## 0.1.4 (2026-12-17)

- Fixed: the PaySlice panel did not open in newer DeepSeek Harness versions (0.3.0 and its previews).
- Inside Claude, PaySlice no longer sends any usage counts.

## 0.1.3 (2026-12-17)

- Update public repository and issue tracker links to `https://github.com/gifts1912`.

- Free for your first 5 payroll sheets, without sign-in. Everything done on the same sheet within two hours is one use; the built-in example never counts.
- Buying shows the WeChat Pay code at once, also inside Claude and Antigravity. Pro unlocks on payment; linking an email comes afterwards.
- Fixed: `payslice install cursor` installs into Cursor only, the same as `--hosts cursor`; an unknown host name is an error (exit code 2) instead of installing everywhere. The same goes for `uninstall`.
- Fixed: `payslice serve <folder>` uses that folder, and a missing folder is reported instead of ignored.
- Fixed: `preview` and `split` report extra files instead of ignoring them.

## 0.1.1 (2026-12-14)

- Pricing: PaySlice Pro is now a subscription — ¥3.9 / month in mainland China (WeChat Pay) or $19.9 / year elsewhere (card), renewed automatically, cancel any time. First-time subscribers get a 7-day free trial after signing up and are not charged before it ends. The trial without an account and the one-time purchase are gone; earlier one-time purchases remain valid forever.

- Migrate Official MCP Registry namespace to `com.zhiyuanv/payslice` and mirror public repo on GitLab.

## 0.1.0

- First public release. Payslip generator and payroll split: split a payroll sheet into one payslip per employee, protect each with its own password, draft one email per person, and check headcount and totals. Salary data stays local, never sent to the AI.
