#!/bin/zsh

# --- 颜色定义 ---
# 样式
RESET='\e[0m'
BOLD='\e[1m'

# 颜色
GREEN='\e[32m'
YELLOW='\e[33m'
CYAN='\e[36m'

# --- 脚本主体 ---

# 使用加粗和绿色的组合打印欢迎信息
echo -e "${BOLD}${GREEN}即将启动 Gaussian Splatting Docker 容器...${RESET}"
echo "" # 打印一个空行增加间距

# 使用黄色打印提示信息
echo -e "${YELLOW}挂载目录:"
echo -e "  宿主机: ~/learning/Project/gaussian-splatting -> ${CYAN}容器: /workspace${RESET}"
echo -e "  宿主机: ~/learning/Datasets/3dgs/ -> ${CYAN}容器: /data${RESET}"
echo ""

# 执行核心命令
docker run --gpus all -it --rm \
           --network=host \
           -v ~/learning/Project/gaussian-splatting:/workspace \
           -v ~/learning/Datasets/3dgs/:/data \
           guassian-splatting-image:1.0

# 容器退出后打印结束信息
echo -e "\n${BOLD}${GREEN}容器已退出。${RESET}"