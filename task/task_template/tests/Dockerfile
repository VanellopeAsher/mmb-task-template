# Standalone verifier build. Pin the base image and dependencies for the task.
FROM python:3.11-slim

WORKDIR /tests
COPY . /tests/

CMD ["bash", "/tests/test.sh"]
