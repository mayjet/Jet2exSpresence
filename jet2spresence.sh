sudo apt update
sudo apt install -y \
    git \
    build-essential \
    bison \
    flex \
    libncurses5-dev \
    libusb-dev \
    minicom \
    python3 \
    python3-pip \
    gcc-arm-none-eabi


arm-none-eabi-gcc --version

# Spresense SDK取得 spresense/nuttx も全てクローン
git clone --recursive https://github.com/sonydevworld/spresense.git


