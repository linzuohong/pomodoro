#!/bin/bash

# 番茄钟 - 25分钟专注 + 5分钟休息
WORK_MIN=25
BREAK_MIN=5

GREEN='\033[0;32m'
YELLOW='\033[1;33m'
RED='\033[0;31m'
NC='\033[0m'

pomodoro_cycle() {
    local cycle=$1

    # 工作阶段
    echo -e "${RED}🍅 第 $cycle 轮 · 开始专注！${NC}"
    for ((i=WORK_MIN; i>0; i--)); do
        printf "\r⏳ 剩余 %02d:%02d  " $((i/60)) $((i%60))
        sleep 60
    done
    echo ""

    osascript -e "display notification \"休息一下吧！☕\" with title \"🍅 专注时间结束\" sound name \"Glass\""
    echo -e "${GREEN}✅ 专注完成！休息 5 分钟~${NC}"

    # 休息阶段
    for ((i=BREAK_MIN; i>0; i--)); do
        printf "\r☕ 休息中 %02d:%02d  " $((i/60)) $((i%60))
        sleep 60
    done
    echo ""

    osascript -e "display notification \"开始新的番茄钟！\" with title \"☕ 休息结束\" sound name \"Glass\""
    echo ""
}

echo "========================================="
echo "          🍅 番茄钟启动！                   "
echo "     ${WORK_MIN} 分钟专注 + ${BREAK_MIN} 分钟休息          "
echo "     Ctrl+C 退出                          "
echo "========================================="
echo ""

cycle=1
while true; do
    pomodoro_cycle $cycle
    cycle=$((cycle + 1))
done
