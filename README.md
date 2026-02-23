
# Spresence SDK for Jetson

このリポジトリでは、Jetson から **Spresence SDK** を使って Spresence ボードを操作する方法をまとめています。
カメラ撮影だけでなく、今後の拡張や他のデバイス制御にも対応できるよう整理しています。

---

## 1. 前提条件

* Jetson に Ubuntu がインストール済み
* Spresence ボードが USB 接続可能
* 基本的なビルドツールが使用可能

---

## 2. 必要パッケージのインストール

```bash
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

# ARM クロスコンパイラの確認
arm-none-eabi-gcc --version
```

※ Jetson によっては `cmake` や `g++` の追加が必要な場合があります。

---

## 3. Spresence SDK のクローン

```bash
# Spresense SDK と nuttx を再帰的にクローン
git clone --recursive https://github.com/sonydevworld/spresense.git
cd spresense/sdk
```

* `--recursive` により submodule も同時に取得
* これにより SDK 内の全サンプルコードが使用可能

---

## 4. ビルド設定と初期化

```bash
# 過去のビルド設定をクリア
make distclean

# デフォルト設定でカメラサンプルを選択
tools/config.py default device/camera examples/camera
```

* `tools/config.py` で他のサンプルや機能も選択可能

  * 例: `device/audio` や `device/gpio` など

---

## 5. ビルド

```bash
# CPUコア数を利用した高速ビルド
make -j$(nproc)
```

* 生成される `nuttx.spk` が Spresence に書き込む対象

---

## 6. Spresence への書き込み（フラッシュ）

```bash
# /dev/ttyUSB0 は Spresence の接続ポート
./tools/flash.sh -c /dev/ttyUSB0 nuttx.spk
```

* 書き込みが完了すると Spresence が自動で起動

---

## 7. シリアルモニタで動作確認

```bash
sudo minicom -D /dev/ttyUSB0 -b 115200
```

* Spresence からのログやカメラ画像取得の状態を確認
* 終了する場合は `Ctrl+A` → `X`


インストール, クローン後のコマンド

```bash
cd ./spresense/sdk
make distclean
tools/config.py default device/camera examples/camera
make -j$(nproc)
./tools/flash.sh -c /dev/ttyUSB0 nuttx.spk
sudo minicom -D /dev/ttyUSB0 -b 115200
```


---

## 8. 今後の拡張・運用のヒント

* **カメラ以外の機能**
  SDK にはカメラ以外にも以下の例があります:

  * Audio 録音/再生 (`examples/audio`)
  * GPIO 制御 (`examples/gpio`)
  * センサー読み取り (`examples/sensor`)
  * Arduino ライクなスケッチ (`examples/arduino`)

* **Jetson 側で処理を行う**
  高度な画像処理や SLAM などは Jetson 側で行い、Spresence は制御・データ送信中心に使うと安定

* **URDF との連携**
  ロボットやドローンで使用する場合、カメラ位置や角度に応じて URDF を更新

* **Python API の活用**
  Python 経由で Spresence にコマンド送信やデータ取得が可能
  今後、自作の Python スクリプトから Spresence の各種機能を操作できます

---

## 9. トラブルシューティング

| 問題  | 対処法   |   |
| -- | -- | -- |
| minicom が接続できない | `dmesg| grep ttyUSB` でポート確認 |
| ビルドエラー | `make distclean` 後に再ビルド |   |
| USB 書き込み失敗   | ボードのリセット後に再実行  |   |
| カメラ画像が表示されない | カメラ設定の確認、または URDF 調整 |   |

---

## 10. 参考リンク

* [Spresence SDK GitHub](https://github.com/sonydevworld/spresense)
* [Spresence カメラサンプル](https://github.com/sonydevworld/spresense/tree/master/sdk/examples/camera)
* [Spresence ドキュメント](https://developer.sony.com/develop/spresense/)

