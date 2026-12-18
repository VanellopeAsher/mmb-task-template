# 智能体运行环境。正式提交前固定基础镜像版本，并安装题目所需软件。
FROM python:3.11-slim

WORKDIR /workspace

# 在这里安装固定版本的依赖和工具。镜像只包含智能体可见的文件。
COPY data/ /workspace/data/
COPY tools/ /workspace/tools/

CMD ["bash"]
