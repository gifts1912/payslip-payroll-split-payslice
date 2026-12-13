FROM node:24-alpine

WORKDIR /app

RUN npm install -g payslip-payroll-split-payslice-mcp@latest

ENTRYPOINT ["payslice", "mcp"]
