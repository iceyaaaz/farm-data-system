# 开发日志

## 2026-12-15 首次部署 Hello World

**做了什么**
- 手动部署 FastAPI Hello World 到阿里云轻量服务器（Ubuntu 24.04）
- 流程：SSH 登录 → 装环境 → 传代码 → 建 venv → fastapi run → 浏览器访问

**遇到的问题和解决**
1. SSH 报 Permission denied (publickey)：服务器只允许密钥登录，需指定对应私钥
2. 服务器 git clone GitHub 失败（TLS 中断）：北京服务器访问 GitHub 不稳定，改用 scp 从本机上传
3. 防火墙按 curl ifconfig.me 查到的 IP 放行后仍访问不到：
   服务器日志里看到的来源 IP 是代理出口 IP，与本机查到的不同；
   临时改成 0.0.0.0/0 后通了，测完删除规则
4. curl 与浏览器表现不一致：二者走的网络路径不同

**收获**
- 理解了部署四件事：装环境、装依赖、启动进程、开放端口
- fastapi dev 只监听本机，服务器上要用 fastapi run
- 测试用的端口规则用完要删