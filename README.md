# git-k8s-deploy

Git 推送 → GitHub Actions 构建 → **ghcr.io** 推镜像 → **自建 K8s** 部署。

| 配置项 | 值 |
|--------|-----|
| GitHub | [xuezhengzong9/git-k8s-deploy](https://github.com/xuezhengzong9/git-k8s-deploy) |
| 镜像 | `ghcr.io/xuezhengzong9/git-k8s-deploy` |
| 命名空间 | `production` |
| 应用 | `git-k8s-deploy:8080` |

## 文档

| 文件 | 说明 |
|------|------|
| [docs/01-你需要提供什么.md](docs/01-你需要提供什么.md) | 还需你填的 Secret 和 PAT |
| [docs/02-整体流程.md](docs/02-整体流程.md) | CI/CD 架构 |
| [docs/03-首次部署步骤.md](docs/03-首次部署步骤.md) | 上线步骤 |
| [docs/04-镜像仓库选型.md](docs/04-镜像仓库选型.md) | 已选 ghcr.io |
| [docs/05-自建集群说明.md](docs/05-自建集群说明.md) | **自建集群必读** |

## 快速开始

```powershell
# 1. 克隆
git clone https://github.com/xuezhengzong9/git-k8s-deploy.git
cd git-k8s-deploy

# 2. GitHub Secret：KUBE_CONFIG（kubeconfig 全文）

# 3. 集群内创建 ghcr 拉取凭证
kubectl create namespace production
kubectl create secret docker-registry regcred \
  --docker-server=ghcr.io \
  --docker-username=xuezhengzong9 \
  --docker-password=<PAT含read:packages> \
  -n production

# 4. push main 触发部署
git push origin main
```

## 目录结构

```
.github/workflows/deploy.yml   # CI：build → ghcr → kubectl apply
k8s/                           # Deployment / Service / Ingress
docs/                          # 部署文档
Dockerfile                     # 示例 nginx 应用（含 /health /ready）
```

## 许可证

MIT
