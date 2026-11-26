RAW_URL__AUTOSETUP="https://raw.githubusercontent.com/Nautilus45433/tg-ws-proxy-rs-autosetup/refs/heads/master"
REPO_URL__TG="https://github.com/valnesfjord/tg-ws-proxy-rs.git"
TARGET_DIR="tg-ws-proxy-rs"

pkg update && pkg upgrade -y
pkg install git -y

if [ -d "$TARGET_DIR/.git" ]; then
    git -C "$TARGET_DIR" pull
else
    rm -rf "$TARGET_DIR"
    git clone "$REPO_URL" "$TARGET_DIR"
fi

pkg install rust make tmux -y

cd $TARGET_DIR
cargo build --release
cd ..

curl $RAW_URL__AUTOSETUP/start.sh > tmux-tgp-start.sh
curl $RAW_URL__AUTOSETUP/stop.sh > tmux-tgp-stop.sh

echo ". tmux-tgp-start.sh" > .bashrc

. tmux-tgp-start.sh
