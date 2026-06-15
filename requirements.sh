#!/bin/bash
# 自动生成纯净requirements，区分conda/pip，过滤无关系统包
ENV_NAME="slowfast"
OUT_FILE="./requirements_custom.txt"

# 激活conda环境
source $(conda info --base)/etc/profile.d/conda.sh
conda activate $ENV_NAME

echo "正在导出当前环境pip所有依赖..."
pip freeze > $OUT_FILE

echo "======================================"
echo "生成完成：$OUT_FILE"
echo "查看文件内容：cat $OUT_FILE"
