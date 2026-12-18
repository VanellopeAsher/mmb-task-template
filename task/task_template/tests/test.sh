#!/usr/bin/env bash
set -euo pipefail

# 填入针对本题答卷的判分逻辑。空白模板始终输出 0。
mkdir -p /logs/verifier
printf '0\n' > /logs/verifier/reward.txt
echo '判分程序尚未填写。' >&2
exit 2
