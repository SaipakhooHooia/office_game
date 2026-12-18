# 辦公室偷情遊戲（樹莓派 Docker 版）

在樹莓派上啟動：

```bash
docker compose up -d --build
```

同一個區網用瀏覽器開 `http://<樹莓派IP>:8080` 就能玩（IP 用 `hostname -I` 查）。

沒有 compose plugin 的舊版 Docker，改用：

```bash
docker build -t office-game .
docker run -d --name office-game -p 8080:80 --restart unless-stopped office-game
```

## 圖片全部 403 Forbidden？

舊版打包的檔案權限太嚴（圖片 660、資料夾 770），nginx 的 worker 讀不到。
新版 Dockerfile 已自動修正權限；若用的是舊包，在這個資料夾跑：

```bash
chmod -R a+rX .
docker compose up -d --build
```
