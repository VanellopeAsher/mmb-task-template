# 独立判分环境。正式提交前固定基础镜像和依赖版本。
FROM python:3.11-slim

WORKDIR /tests
COPY . /tests/

CMD ["bash", "/tests/test.sh"]
