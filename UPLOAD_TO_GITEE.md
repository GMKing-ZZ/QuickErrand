# 将项目上传至 Gitee 指南

## 前提条件

1. 已安装 Git（如果未安装，请从 https://git-scm.com/downloads 下载并安装）
2. 已在 Gitee 上创建了仓库（仓库地址：https://gitee.com/zz2190/QuickErrand）

## 步骤

### 1. 初始化 Git 仓库

在项目根目录下执行以下命令：

```bash
git init
git add .
git commit -m "初始化项目"
```

### 2. 关联 Gitee 仓库

```bash
git remote add origin https://gitee.com/zz2190/QuickErrand.git
git branch -M main
```

### 3. 推送代码到 Gitee

```bash
git push -u origin main
```

## 注意事项

1. 首次推送时，需要输入 Gitee 的账号和密码进行身份验证
2. 如果遇到权限问题，请确保您是仓库的所有者或具有推送权限
3. 推送完成后，可以在 Gitee 仓库页面查看上传的代码

## 项目结构

```
QuickErrand/
├── QuickErrand-admin/     # 管理后台
├── QuickErrand-app/       # 移动端应用
├── QuickErrand-backend/   # 后端服务
├── README.md              # 项目说明
└── .gitignore             # Git 忽略文件配置
```

## 后续操作

- 定期执行 `git add .`、`git commit` 和 `git push` 来更新代码
- 可以创建分支进行功能开发，完成后再合并到主分支
- 建议使用 Git 客户端工具（如 TortoiseGit、GitKraken 等）来简化操作