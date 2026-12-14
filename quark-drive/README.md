# QuarkDrive 夸克网盘

基于 [QuarkDrive v0.2.0](https://github.com/xingzhe11011/quark-drive/releases/tag/v0.2.0) 的第三方 Linux 客户端，支持扫码登录、文件浏览、上传和下载。镜像使用与 `baidunetdisk` 相同的 [jlesage/baseimage-gui](https://github.com/jlesage/docker-baseimage-gui)，提供浏览器 noVNC 和原生 VNC。构建时下载并校验上游发布的 `.deb`，支持 `linux/amd64`。

## 本机测试

在仓库根目录执行以下命令。要设置访问密码，在 `quark-drive/docker-compose.yml` 中取消 `VNC_PASSWORD` 的注释并填写最多 8 个字符的密码。端口默认发布到宿主机的所有地址。

```sh
cd quark-drive
docker build --platform linux/amd64 -t quark-drive:0.2.0 .
docker compose up -d
```

- 浏览器打开 `http://localhost:5800`，也可以将 `localhost` 换为宿主机的局域网 IP。
- 原生 VNC 客户端连接宿主机的 `5900` 端口。
- 把要上传的文件放到 `./Downloads`，在客户端中从 `/config/Downloads` 选择。客户端下载的文件默认位于 `./Downloads/QuarkDrive`。
- 执行 `docker compose down` 停止并移除容器。`./config` 和 `./Downloads` 中的本地数据会保留。

## 使用已导入的镜像

将镜像导入目标机并标记为 `quark-drive:0.2.0` 后，即可在该机器上使用 `docker-compose.yml`。在 Portainer 的 Stack 中使用时，选择已导入镜像的 Docker 环境，并把两个挂载的左侧改成目标机器上的持久化目录绝对路径。

| 参数 | 默认值或用途 |
| :-- | :-- |
| `./config:/config` | 登录凭据、SQLite 数据库和客户端设置 |
| `./Downloads:/config/Downloads` | 上传和下载的宿主机目录 |
| `5800:5800` / `5900:5900` | Web 和 VNC 的端口映射，修改左侧可调整宿主机端口 |
| `USER_ID` / `GROUP_ID` | 客户端进程的 UID / GID，均设为 `1000` |
| `VNC_PASSWORD` | 浏览器桌面和原生 VNC 的访问密码，默认为空 |
| `SECURE_CONNECTION` | 设置为 `1` 启用加密连接，浏览器使用 `https://` |
