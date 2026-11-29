# mindustryX-docker

[![Build Docker Image](https://github.com/KagurazakaNyaa/mindustry-docker/actions/workflows/docker.yml/badge.svg)](https://github.com/KagurazakaNyaa/mindustry-docker/actions/workflows/docker.yml)
![image-size](https://img.shields.io/docker/image-size/kagurazakanyaa/mindustry/latest)

自动构建 [MindustryX](https://github.com/TinyLake/MindustryX/releases) 服务端 Docker 镜像



## 搭建

```
services:
  server:
    container_name: mindustry-server
    image: blogj/mindustryx:latest
    tty: true
    stdin_open: true
    network_mode: bridge
    restart: unless-stopped
    ports:
      - 6567:6567/tcp
      - 6567:6567/udp
    volumes:
      - "./data:/data"


```



## 服务器管理

在ssh终端下进入名为mindustryx的容器

```
docker attach mindustryx
```

依次按下 **`Ctrl+P`** 然后松开再按 **`Ctrl+Q`**，脱离终端会话。
