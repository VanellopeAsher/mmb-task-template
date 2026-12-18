# MatterMysteryBench 题目提交模板

新题请从 [完整提交模板](task/task_template/README.md) 开始。

| 完整题包中的路径 | 用途 |
| --- | --- |
| `task.toml` | 题目编号、分类、运行条件和产物路径 |
| `problem.md` | 智能体看到的题面和答卷要求 |
| `environment/` | 智能体可用的数据、工具和运行环境 |
| `reference_solution/` | 评测方保管的专家解题轨迹、参考结果和生成脚本 |
| `tests/` | 独立判分程序和私有判分数据 |
| `authoring/` | 出题背景、来源、评分规则和复核记录 |

## 打包给 Harbor

在仓库根目录执行下面的命令，把 `<task-id>` 替换成题目编号。输出位置需是一个尚未创建的目录。

```sh
python scripts/build_harbor_task.py --source "task/<task-id>" --output "build/<task-id>"
```

脚本会从 `problem.md` 生成 Harbor 读取的 `instruction.md`，并将参考解放到打包目录的 `solution/`。已有题包中的 `solution/` 目录仍可直接打包。模板里的 `solve.sh` 和 `tests/test.sh` 需要按实际题目填写。

打包产物供评测方使用。向智能体发题时，只提供题面、运行环境和获准使用的资源。参考解、判分数据和审核材料由评测方私下保存。

Harbor 的接口要求参见 [任务创建指南](https://github.com/harbor-framework/docs/blob/main/guides/creating-tasks.mdx) 和 [配置示例](https://github.com/harbor-framework/terminal-bench/blob/main/docs/task-template.toml)。
