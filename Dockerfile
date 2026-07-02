# 示例 Dockerfile — 替换为你真实应用的构建方式
FROM nginx:alpine

# 若部署 Java/Node/Go 应用，改为对应 multi-stage build
COPY nginx-default.conf /etc/nginx/conf.d/default.conf

EXPOSE 8080

HEALTHCHECK --interval=30s --timeout=3s \
  CMD wget -qO- http://127.0.0.1:8080/health || exit 1
