# Engineering Retrospective

Engineering Retrospective 是一套可直接发布到 GitHub 并供他人复用的 GitHub Copilot Agent 自定义能力，用来把一次实现、修复、排障或运维操作整理成证据驱动的工程复盘文档。

这套方案包含四层能力：

- Skill：定义复盘工作流
- Prompt：提供快速入口
- Custom Agent：提供专门的复盘写作角色
- Hook：在会话结束时自动提醒是否需要补复盘文档，且不额外消耗一次模型请求

## 适用场景

- 功能实现完成后的技术复盘
- Bug 修复后的过程沉淀
- 故障排查后的排障记录
- 运维操作、服务恢复、部署调整后的操作回溯
- 团队交接或知识沉淀文档

## 目录结构

```text
.
├── .github/
│   ├── agents/
│   │   └── engineering-retrospective-writer.agent.md
│   ├── hooks/
│   │   ├── engineering-retrospective-reminder.json
│   │   └── scripts/
│   │       └── engineering_retrospective_reminder.sh
│   ├── instructions/
│   │   └── engineering-retrospective-policy.instructions.md
│   ├── prompts/
│   │   └── write-engineering-retrospective.prompt.md
│   └── skills/
│       └── engineering-retrospective/
│           ├── README.md
│           ├── SKILL.md
│           └── assets/
│               └── engineering-retrospective-template.md
├── LICENSE
└── RELEASE.md
```

## 安装方式

1. 将这个发布目录中的 `.github/` 整体复制到你的目标仓库根目录。
2. 给提醒脚本增加执行权限：

```bash
chmod +x .github/hooks/scripts/engineering_retrospective_reminder.sh
```

3. 重新打开 VS Code 工作区，或新开一个 Copilot Chat 会话。

## 使用方式

### 1. 直接调用 skill

```text
/engineering-retrospective 为刚才的修复过程生成工程复盘，写到 docs/easytier-restart-retrospective.md
```

### 2. 使用 prompt

```text
/write-engineering-retrospective easytier 服务拉起失败排障
```

### 3. 切换到专用 agent

将 agent 切换到 `engineering-retrospective-writer`，再输入：

```text
把刚刚这次 MySQL 部署修复过程整理成一份团队交接文档，写到 docs/mysql-fix-retrospective.md
```

## 默认约定

- 默认输出到 `docs/<task-slug>-retrospective.md`
- 默认使用中文
- 默认保留对最终方案有帮助的失败尝试
- 默认基于实际文件、diff、终端输出和验证结果写作
- 不允许编造不存在的步骤、命令、错误或验证结论

## 自动提醒说明

如果安装了 hooks，系统会在会话开始时记录当前仓库变更基线，在会话结束时比较新增变更。

当本次会话新增改动较大时，会自动提示：

```text
如需沉淀工程复盘，可直接运行 /write-engineering-retrospective，或切换到 engineering-retrospective-writer agent。
```

这个提醒由 hook 发出，不需要用户额外发送一条消息，因此不会额外消耗一次模型 request。

## 环境要求

- 支持 GitHub Copilot Agent 自定义能力的 VS Code 与扩展版本
- Git 仓库环境
- 可用的 shell 和这些常见命令：`git`、`awk`、`comm`、`mktemp`

## 已知限制

- 自动提醒主要基于 Git 变更判断，对纯终端排障但没有仓库文件变化的会话不一定触发。
- 某些团队环境可能限制 hooks 或自定义 agent 能力，需要按本地策略调整。

## 命名说明

这套方案最终采用 `engineering-retrospective` 作为统一名称，因为它比 `implementation-doc-capture` 更贴切，覆盖了实现、排障、运维和复盘文档这四类核心场景。