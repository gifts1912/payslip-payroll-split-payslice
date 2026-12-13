# Payslip Generator & Payroll Split · PaySlice

Payslip generator and payroll split: split a payroll sheet into one payslip per employee, protect each with its own password, draft one email per person, and check headcount and totals. Salary data stays local, never sent to the AI.

## MCP configuration

```json
{
  "mcpServers": {
    "payslice": {
      "command": "npx",
      "args": ["-y", "payslip-payroll-split-payslice-mcp@latest", "mcp"]
    }
  }
}
```

Node.js 24 or newer is required. The server runs on this computer and does not upload the files it reads.
