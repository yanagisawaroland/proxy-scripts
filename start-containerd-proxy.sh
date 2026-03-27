#!/bin/bash
echo "=== 开启代理 ==="

PROXY="http://10.20.50.4:10809"
NO_PROXY_LIST="localhost,127.0.0.1,10.20.50.0/24,10.20.50.,10.244.0.0/16,10.244.,10.96.0.0/12,10.96.,.svc,.svc.cluster.local,.aliyuncs.com,.aliyun.com,.myhuaweicloud.com,.tencentyun.com,.163.com,.ustc.edu.cn,.dockerproxy.com,.daocloud.io,.tuna.tsinghua.edu.cn,harbor.devops.local,gitlab.devops.local,.ntp.aliyun.com"

# 恢复 Docker 代理
#cat > /etc/systemd/system/docker.service.d/http-proxy.conf <<CONF
#[Service]
#Environment="HTTP_PROXY=${PROXY}"
#Environment="HTTPS_PROXY=${PROXY}"
#Environment="NO_PROXY=${NO_PROXY_LIST}"
#CONF



# 恢复 Containerd 代理

mkdir -p /etc/systemd/system/containerd.service.d/
cat > /etc/systemd/system/containerd.service.d/http-proxy.conf <<CONF
[Service]
Environment="HTTP_PROXY=${PROXY}"
Environment="HTTPS_PROXY=${PROXY}"
Environment="NO_PROXY=${NO_PROXY_LIST}"
CONF



# 先清除旧配置再写入，避免重复
sed -i '/^http_proxy/d' /etc/environment
sed -i '/^https_proxy/d' /etc/environment
sed -i '/^HTTP_PROXY/d' /etc/environment
sed -i '/^HTTPS_PROXY/d' /etc/environment
sed -i '/^no_proxy/d' /etc/environment
sed -i '/^NO_PROXY/d' /etc/environment

cat >> /etc/environment <<CONF
http_proxy=${PROXY}
https_proxy=${PROXY}
HTTP_PROXY=${PROXY}
HTTPS_PROXY=${PROXY}
no_proxy=${NO_PROXY_LIST}
NO_PROXY=${NO_PROXY_LIST}
CONF

# 重载 Docker
#systemctl daemon-reload
#systemctl restart docker


# 重载 Containerd
systemctl daemon-reload
systemctl restart containerd.service


echo "✅ Docker 代理已开启: ${PROXY}"
echo "✅ 系统环境变量代理已恢复"
echo "⚠️  当前会话请执行："
echo "   export http_proxy=${PROXY}"
echo "   export https_proxy=${PROXY}"
echo "   export HTTP_PROXY=${PROXY}"
echo "   export HTTPS_PROXY=${PROXY}"
echo "   export no_proxy=${NO_PROXY_LIST}"
echo "   export NO_PROXY=${NO_PROXY_LIST}"
