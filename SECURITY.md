# Security Policy · 安全策略

## 支持范围 / Supported versions

| 版本 / Version | 支持 / Supported |
| --- | --- |
| 1.0.0（最新 / latest） | ✅ |
| 更早版本 / Older versions | ❌ |

## 安全模型 / Security model

所有脚本仅调用本机系统组件显示文字通知，不联网、不读取文件、不写注册表、不注册计划任务，也不收集或外传任何信息。默认标题与正文均为通用占位文案，不包含真实业务内容、用户名或密钥；修改后请自行避免写入敏感信息。

Every script only calls local system components to show text notifications; none accesses the network, reads files, writes the registry, registers tasks or collects/transmits data. Default titles and messages are generic placeholders without real business content, usernames or keys; avoid inserting sensitive details when editing.

## 报告漏洞 / Reporting a vulnerability

请使用 GitHub 的私密漏洞报告渠道（Security → Report a vulnerability），不要为安全问题开公开 Issue，也不要在 Issue 中粘贴真实凭据、主机地址、个人路径或私有数据。

Please use GitHub private vulnerability reporting (Security → Report a vulnerability). Do not open a public issue for security problems and never paste real credentials, host addresses, personal paths or private data into an issue.

请尽量包含：受影响版本、复现步骤、影响范围、最小化脱敏后的证据，以及你希望的修复方向。

Include the affected version, reproduction steps, impact, minimized redacted evidence and any suggested fix.

## 不在范围内的内容 / Out of scope

- 需要已失陷的本机、管理员权限或恶意第三方组件才能触发的场景 / Scenarios that require an already-compromised machine, admin access or malicious third-party components
- 社会工程、物理访问或第三方软件自身漏洞 / Social engineering, physical access or vulnerabilities in third-party software
- 未按 README 提示配置或未备份导致的误操作 / Misuse caused by ignoring README guidance or skipping backups
