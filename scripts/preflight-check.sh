#!/usr/bin/env bash
set -euo pipefail

scenario="${1:-未指定场景}"

echo "Xiaodu Orchestrator Preflight"
echo "场景: ${scenario}"
echo

echo "[1/6] 确认是否属于多设备编排场景"
echo "- 广播 / 通知 / 聚会 / 作息 / IoT联动 / 预演排练"
echo

echo "[2/6] 确认主会场"
echo "- 默认建议：客厅"
echo

echo "[3/6] 确认辅助房间"
echo "- 儿童房 / 厨房 / 楼下客厅 / 楼下"
echo

echo "[4/6] 确认安静房间"
echo "- 主卧 / 次卧 / 楼下卧室"
echo

echo "[5/6] 确认文案"
echo "- 每条播报尽量控制为一句话"
echo

echo "[6/6] 确认降级策略"
echo "- 如果连通失败，切换成手动执行清单"
echo

echo "建议下一步："
echo "- 先测试客厅主设备"
echo "- 重要活动先做5分钟预演"
