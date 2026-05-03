# 构建阶段
FROM golang:1.26-alpine AS build

# 设置全局工作目录
WORKDIR /app

# 安装必要的系统级依赖
RUN apk add --no-cache make git bash

# 将当前目录下的所有文件拷贝到容器的 /app 目录下（包含 .git 文件夹）
COPY . .

# 编译生成核心服务的二进制文件
RUN make build-alerting-monitor

# 最终运行阶段
FROM alpine:3.21

# 设置全局工作目录
WORKDIR /app

# 升级并安装必要的轻量级运行依赖
RUN apk add --no-cache ca-certificates

# 从构建阶段拷贝编译好的二进制文件到当前工作目录
COPY --from=build /app/build/alert-bot ./alert-bot

# 暴露服务端口 8080
EXPOSE 8080

# 默认启动命令，运行核心服务并绑定到 0.0.0.0
CMD ["./alert-bot", "--port", "8080"]
