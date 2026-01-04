#!/bin/bash
# frps 一键安装脚本

FRP_VERSION="0.65.0"

# 下载
cd /tmp
wget https://github.com/fatedier/frp/releases/download/v${FRP_VERSION}/frp_${FRP_VERSION}_linux_amd64.tar.gz
tar -xzf frp_${FRP_VERSION}_linux_amd64.tar.gz

# 安装
sudo cp frp_${FRP_VERSION}_linux_amd64/frps /usr/local/bin/
sudo mkdir -p /etc/frp

# 创建配置文件 (按需修改)
sudo tee /etc/frp/frps.toml << 'EOF'
bindPort = 7000
webServer.addr = "0.0.0.0"
webServer.port = 7500
webServer.user = "admin"
webServer.password = "admin123"
auth.token = "your_token_here"
EOF

# 创建 systemd service
sudo tee /etc/systemd/system/frps.service << 'EOF'
[Unit]
Description=frp server
After=network.target

[Service]
Type=simple
ExecStart=/usr/local/bin/frps -c /etc/frp/frps.toml
Restart=on-failure
RestartSec=5s

[Install]
WantedBy=multi-user.target
EOF

# 启动服务
sudo systemctl daemon-reload
sudo systemctl enable frps
sudo systemctl start frps

echo "安装完成！使用 systemctl status frps 查看状态"
