# Payslip Generator & Payroll Split · PaySlice (`dsh-payslip-payroll-split-payslice`)

Split one payroll workbook (.xlsx) into a payslip per employee inside DeepSeek Harness: header formatting and merged cells are kept,
each payslip gets its own open password, one email draft (.eml, never sent) is written per person, and headcount and every
amount column's total are checked against the sheet.

- The sheet is read and split on your computer; the model only sees column labels, row numbers and counts — no names or amounts
- Multi-level headers are previewed and confirmed before splitting; if any check fails nothing is written
- Passwords: one random password per person (separate list), last 6 characters of the ID number, or a column's value — the same AES-256 encryption Excel uses
- Opens a local page in the right sidebar, with a one-click sample of fictional data

Website: https://zhiyuanv.com/payslice.html
