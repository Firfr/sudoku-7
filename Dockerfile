# 编译阶段
FROM node:22.21.1-alpine3.22 AS build
WORKDIR /app

# 先复制依赖文件
COPY package*.json ./
RUN npm config set registry https://registry.npmmirror.com && \
    npm install

# 再复制全部文件
COPY . .

RUN npm run build

RUN chmod -R 777 /app/dist

# 最终镜像
FROM lipanski/docker-static-website:2.6.0

# 静态文件路径 /home/static
COPY --from=build /app/dist /home/static/

ENTRYPOINT ["/busybox-httpd", "-f", "-v"]
CMD [ "-p", "5160" ]

# 暴露端口
EXPOSE 5160

LABEL 原项目地址="https://github.com/danwang1239568/sudoku"
LABEL 镜像制作者="https://space.bilibili.com/17547201"
LABEL GitHub主页="https://github.com/Firfr/sudoku-7"
LABEL Gitee主页="https://gitee.com/firfe/sudoku-7"

# docker buildx build --platform linux/amd64 --tag firfe/sudoku-7:2025.11.03 --load .
# docker buildx build --platform linux/arm64 --tag firfe/sudoku-7:2025.11.03-arm64 --load .
