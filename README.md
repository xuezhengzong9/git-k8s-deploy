# Git + Kubernetes 部署指南

基于 **GitHub Actions** 的 Git 推送 → 构建镜像 → 部署到 Kubernetes 完整流程。

## 文档目录

| 文件 | 说明 |
|------|------|
| [docs/01-你需要提供什么.md](docs/01-你需要提供什么.md) | **先看这个**：部署前需要准备的信息和凭证 |
| [docs/02-整体流程.md](docs/02-整体流程.md) | 架构与 CI/CD 流程说明 |
| [docs/03-首次部署步骤.md](docs/03-首次部署步骤.md) | 从零到上线的操作清单 |
| [docs/04-镜像仓库选型.md](docs/04-镜像仓库选型.md) | ghcr / Docker Hub / 阿里云 ACR / Harbor 对比 |
| [k8s/](k8s/) | Kubernetes 示例清单 |
| [.github/workflows/deploy.yml](.github/workflows/deploy.yml) | GitHub Actions 流水线示例 |

## 快速开始

```bash
# 1. 克隆本仓库（或 fork 后 clone 你的副本）
git clone https://github.com/<你的用户名>/git-k8s-deploy.git
cd git-k8s-deploy

# 2. 按 docs/01-你需要提供什么.md 准备凭证，写入 GitHub Secrets

# 3. 修改 k8s/ 和 .github/workflows/deploy.yml 中的占位符
#    - <REGISTRY>  镜像仓库地址
#    - <NAMESPACE> K8s 命名空间
#    - <APP_NAME>  应用名称

# 4. push 到 main 分支触发部署
git add .
git commit -m "init: git k8s deploy setup"
git push -u origin main
```

## 你需要提供什么（摘要）

详见 [docs/01-你需要提供什么.md](docs/01-你需要提供什么.md)。

| 类别 | 必填项 |
|------|--------|
| GitHub | 账号、仓库、Personal Access Token（或 `gh auth login`） |
| 镜像仓库 | 地址 + 推送凭证（四选一，见文档） |
| Kubernetes | `kubeconfig` 或 ServiceAccount Token |
| 应用 | 镜像名、命名空间、端口、环境变量/ConfigMap |

## 许可证

MIT
