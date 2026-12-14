#!/data/data/com.termux/files/usr/bin/bash

set -u
export DEBIAN_FRONTEND=noninteractive

echo "=========================================="
echo "  8XPLOIT - TermuxSetup All-in-One Auto    "
echo "=========================================="

echo "[1/7] Memperbarui sistem dan membuka repositori..."
pkg update -y
pkg upgrade -y -o Dpkg::Options::="--force-confdef" -o Dpkg::Options::="--force-confnew"
pkg install -y root-repo x11-repo
pkg update -y

echo "[2/7] Menginstal seluruh paket utama, jaringan, dan compiler..."
PACKAGES=(
  git
  curl
  wget
  bash
  zsh
  nano
  neovim
  mc
  tree
  tmux
  htop
  ncdu
  jq
  unzip
  unrar
  aria2
  openssh
  tsu
  termux-api
  python
  nodejs-lts
  php
  golang
  clang
  make
  cmake
  binutils
  pkg-config
  openssl
  libffi
  libxml2
  libxslt
  nmap
  net-tools
  dnsutils
  traceroute
  whois
  ruby
  cowsay
  toilet
  figlet
)

for pkg_name in "${PACKAGES[@]}"; do
  if ! dpkg -s "$pkg_name" >/dev/null 2>&1; then
    echo "-> Menginstal $pkg_name..."
    pkg install -y "$pkg_name"
  else
    echo "-> $pkg_name sudah terpasang, dilewati."
  fi
done

# Paket opsional tergantung arsitektur & mirror Termux
pkg install -y python2 >/dev/null 2>&1 || true
pkg install -y neofetch >/dev/null 2>&1 || pkg install -y fastfetch >/dev/null 2>&1 || true

echo "[3/7] Menginstal modul Python dan Ruby (lolcat)..."
pip install --upgrade pip wheel setuptools neovim requests >/dev/null 2>&1 || true
gem install lolcat --no-document >/dev/null 2>&1 || true

echo "[4/7] Mengatur tombol ekstra keyboard dan tema Termux..."
mkdir -p "$HOME/.termux"
cat << 'EOF' > "$HOME/.termux/termux.properties"
extra-keys = [ \
 ['ESC','/','-','HOME','UP','END','PGUP'], \
 ['TAB','CTRL','ALT','LEFT','DOWN','RIGHT','PGDN'] \
]
EOF

if [ ! -f "$HOME/.termux/colors.sh" ]; then
  git clone --depth=1 https://github.com/Cabbagec/termux-ohmyzsh.git "$HOME/.termux-ohmyzsh-tmp" >/dev/null 2>&1 || true
  if [ -d "$HOME/.termux-ohmyzsh-tmp/.termux" ]; then
    cp -n "$HOME/.termux-ohmyzsh-tmp/.termux/"* "$HOME/.termux/" 2>/dev/null || true
    chmod +x "$HOME/.termux/colors.sh" "$HOME/.termux/fonts.sh" 2>/dev/null || true
  fi
  rm -rf "$HOME/.termux-ohmyzsh-tmp"
fi
termux-reload-settings >/dev/null 2>&1 || true

echo "[5/7] Memasang Oh My Zsh, tema agnoster, dan plugin otomatis..."
if [ ! -d "$HOME/.oh-my-zsh" ]; then
  git clone --depth=1 https://github.com/ohmyzsh/ohmyzsh.git "$HOME/.oh-my-zsh"
  cp "$HOME/.oh-my-zsh/templates/zshrc.zsh-template" "$HOME/.zshrc"
  sed -i 's/^ZSH_THEME=.*/ZSH_THEME="agnoster"/' "$HOME/.zshrc"
fi

ZSH_CUSTOM="${ZSH_CUSTOM:-$HOME/.oh-my-zsh/custom}"
[ ! -d "$ZSH_CUSTOM/plugins/zsh-autosuggestions" ] && \
  git clone --depth=1 https://github.com/zsh-users/zsh-autosuggestions "$ZSH_CUSTOM/plugins/zsh-autosuggestions"
[ ! -d "$ZSH_CUSTOM/plugins/zsh-syntax-highlighting" ] && \
  git clone --depth=1 https://github.com/zsh-users/zsh-syntax-highlighting "$ZSH_CUSTOM/plugins/zsh-syntax-highlighting"

sed -i 's/^plugins=(git)/plugins=(git zsh-autosuggestions zsh-syntax-highlighting)/' "$HOME/.zshrc"

echo "[6/7] Mengaktifkan Welcome Screen 8XPLOIT pada Bash dan Zsh..."
SYS_INFO_CMD="command -v neofetch >/dev/null 2>&1 && neofetch || fastfetch"

# Pasang ke Bash
BASHRC_FILE="$PREFIX/etc/bash.bashrc"
sed -i '/# >>> 8XPLOIT WELCOME >>>/,/# <<< 8XPLOIT WELCOME <<</d' "$BASHRC_FILE" 2>/dev/null || true
cat << EOF >> "$BASHRC_FILE"
# >>> 8XPLOIT WELCOME >>>
clear
cowsay -f eyes "Welcome, Superuser!" | lolcat
figlet -f standard "8XPLOIT" | lolcat
$SYS_INFO_CMD
date | lolcat
echo
PS1='\[\033[1;91m\]root@8xploit: \[\033[1;92m\]'
# <<< 8XPLOIT WELCOME <<<
EOF

# Pasang ke Zsh
ZSHRC_FILE="$HOME/.zshrc"
sed -i '/# >>> 8XPLOIT WELCOME >>>/,/# <<< 8XPLOIT WELCOME <<</d' "$ZSHRC_FILE" 2>/dev/null || true
cat << EOF >> "$ZSHRC_FILE"
# >>> 8XPLOIT WELCOME >>>
clear
cowsay -f eyes "Welcome, Superuser!" | lolcat
figlet -f standard "8XPLOIT" | lolcat
$SYS_INFO_CMD
date | lolcat
echo
# <<< 8XPLOIT WELCOME <<<
EOF

chsh -s zsh || true

echo "[7/7] Menyiapkan folder kerja, pintasan widget 1-tap, dan izin storage..."
mkdir -p "$HOME/projects" "$HOME/.shortcuts"
cat << 'EOF' > "$HOME/.shortcuts/TermuxSetup.sh"
#!/data/data/com.termux/files/usr/bin/bash
curl -fsSL https://raw.githubusercontent.com/8XPLOIT/TermuxSetup/main/install.sh | bash
EOF
chmod +x "$HOME/.shortcuts/TermuxSetup.sh"

termux-setup-storage || true
pkg autoclean -y

echo "=========================================="
echo " SEMUA BERHASIL TERINSTAL OTOMATIS!"
echo " Ketuk 'Allow' jika muncul izin storage,"
echo " lalu restart Termux untuk memuat tema."
echo "=========================================="