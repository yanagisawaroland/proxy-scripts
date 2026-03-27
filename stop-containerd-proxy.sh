#!/bin/bash
echo "=== 关闭代理 ==="

# 清空 Containerd 代理
cat > /etc/systemd/system/containerd.service.d/http-proxy.conf <<'CONF'
[Service]
CONF

# 清除系统环境变量代理
sed -i '/^http_proxy/d' /etc/environment
sed -i '/^https_proxy/d' /etc/environment
sed -i '/^HTTP_PROXY/d' /etc/environment
sed -i '/^HTTPS_PROXY/d' /etc/environment
sed -i '/^no_proxy/d' /etc/environment
sed -i '/^NO_PROXY/d' /etc/environment

# 重载 Docker
systemctl daemon-reload
systemctl restart containerd.service

echo "✅ Containerd 代理已关闭"
echo "✅ 系统环境变量代理已清除"
echo "⚠️  当前会话请执行："
echo "   unset http_proxy https_proxy HTTP_PROXY HTTPS_PROXY no_proxy NO_PROXY"
