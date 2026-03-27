#查看81的代理是否在生效的命令

#在 master81 上执行：

echo $http_proxy
echo $https_proxy


#或者查看代理配置文件：

cat /etc/environment | grep proxy


