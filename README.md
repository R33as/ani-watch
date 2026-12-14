<h1 align=center> ANI-WATCH </h1>

<h2 align=center> CLI утилита для просмотра аниме </h2>

### Функционал

+ Поиск аниме по названию
+ Информация об аниме
+ Выбор эпизодов
+ Возможность переключаться на следующую и предыдущую серию во время проигрывания

Используется: [Anilibria API](https://anilibria.top/api/docs/v1#/)

---

### Зависимости

+ bash
+ fzf 0.60+
+ mpv
+ ncurses
+ Python 3.12+

---

### Как установить

#### *Клонировать репозиторий*
```bash 
git clone https://github.com/R33as/ani-watch.git
cd ani-watch
```

#### *Системные пакеты*

Arch:
```bash 
sudo pacman -S bash fzf mpv ncurses python3
```
Debian:
```bash 
sudo apt install bash fzf mpv ncurses-bin python3 python3-venv
```
Fedora:
```bash 
sudo dnf install bash fzf mpv ncurses python3
```
NixOS:
```nix
environment.systemPackages = with pkgs; [ fzf mpv ncurses python3 ]; # добавить в ваш configuration.nix
```
```bash
sudo nixos-rebuild switch
```

#### *Python зависимости*

```bash 
python3 -m venv .venv
.venv/bin/pip install -r requirements.txt
```

--- 

### Как использовать
```bash 
bash ani-watch
```
или
```bash 
./ani-watch # chmod +x ani-watch если не стоит
```