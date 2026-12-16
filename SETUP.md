# Installation procedure (from .bash_history)

Notes:
* `git` should already be installed
* Pick the latest version of `asdf` to install
* Environment variables must be manually configured in order for `asdf` to work

```
sudo apt install screen
sudo apt install authbind

wget https://github.com/asdf-vm/asdf/releases/download/v0.20.2/asdf-v0.20.2-linux-arm64.tar.gz
mkdir .asdf
mv asdf-v0.20.2-linux-arm64.tar.gz .asdf/
cd .asdf/
tar -xvzf asdf-v0.20.2-linux-arm64.tar.gz 
rm asdf-v0.20.2-linux-arm64.tar.gz 

asdf plugin add erlang https://github.com/asdf-vm/asdf-erlang.git
asdf plugin add elixir https://github.com/asdf-vm/asdf-elixir.git
asdf --version
asdf update
asdf plugin-update --all
asdf plugin update --all

cat /etc/os-release
sudo apt-get -y install build-essential autoconf m4 libncurses-dev libwxgtk3.2-dev libwxgtk-webview3.2-dev libgl1-mesa-dev libglu1-mesa-dev libpng-dev libssh-dev unixodbc-dev xsltproc fop libxml2-utils
sudo apt-get install openjdk-21-jdk

asdf list all elixir
asdf list all erlang
asdf install erlang 29.2
asdf set -u erlang 29.2
erl -v

asdf list all elixir
asdf install elixir 1.20.5-otp-29
asdf set -u elixir 1.20.5-otp-29
elixir -v

ssh-add -l -E sha256
ls -al ~/.ssh
ssh-keygen -t ecdsa -b 384 -C "mm.blaze@proton.me"
eval "$(ssh-agent -s)"
ssh-add ~/.ssh/id_ecdsa
cat ~/.ssh/id_ecdsa.pub

git clone git@github.com:m-blazejczyk/wspom.git

mix deps.get
mix compile
mix phx.server
```

# Required environment variables

```
# See asdf installation instructions
export PATH="$HOME/.asdf:$PATH"
export PATH="${ASDF_DATA_DIR:-$HOME/.asdf}/shims:$PATH"

# Only used during Erlang installation using ASDF
export KERL_BUILD_DOCS=yes
export KERL_CONFIGURE_OPTIONS="--disable-debug --without-javac"
export KERL_INSTALL_HTMLDOCS=no
export KERL_INSTALL_MANPAGES=no

# Elixir app configuration
export SECRET_KEY_BASE=...

# WeatherLink API configuration
export WL_KEY=...
export WL_SECRET=...
```
