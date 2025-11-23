
ARCH=$(uname -m)

if [ "$ARCH" = "x86_64" ]; then
  ARCH=amd64
elif [ "$ARCH" = "aarch64" ]; then
  ARCH=arm64
fi

curl --silent --location "https://github.com/eksctl-io/eksctl/releases/latest/download/eksctl_$(uname -s)_${ARCH}.tar.gz" \
  --output /tmp/eksctl.tar.gz

tar -xzf /tmp/eksctl.tar.gz -C /tmp

sudo mv /tmp/eksctl /usr/local/bin
sudo chmod +x /usr/local/bin/eksctl

rm /tmp/eksctl.tar.gz
