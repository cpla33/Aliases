# Aliases and commands
-----
## Brief explanation

A number of custom yet useful commands for linux terminal. I chose short and clear names like `jump`, `save`, `send` for the commands to make them self-explainable avoiding any coincidence with the system commands (at least with the commonly used and well-known packages).

## How to use

1. Add the code portions below one by one manually:

```sh
sudo nano ~/.bashrc
```

2. Download corresponding shell-file and launch it:

```sh
sudo chmod +x {cmd_file}
sudo sh ./{cmd_file}
```

3. To apply all the changes immediatelly:

```sh
source ~/.bashrc
```

------

### jump

The first one command I decided to implement is for fast redirection (jumping) between the predefined directories. Once adjusted it definitely saves time during the day.

```sh
jump() {
    case "$1" in
        kivy)
            cd /media/cpla/Storage/WORK/KivyApp || return
            ;;
        app1)
            cd /media/cpla/Storage/WORK/App1 || return
            ;;
    esac
}
```

Feel free to add as much options as you need using the template as above.

**Usage example:** `jump kivy`


### save

Fast, transparent and easy way to do manual backup of your project wherever you have the terminal opened.

```sh
alias save='name="$(basename "$PWD")"; safe="${name// /_}"; d="$HOME/backup/$safe"; mkdir -p "$d" && zip -r "$d/backup_$(date +%F_%H-%M-%S).zip" .'
```

The command above creates an archive of all the files and folders (including subfolders) of the directory where the terminal window has been opened (or where the cursor is). It creates a new directory with the same name as the current directory has (if not exists yet).

**Usage example:** `save`

Moreover, it is possible to backup the files to Google Drive. The easiest way if using Gnome desktop environment: it allows to use Google Drive as additional one "local" drive if set it up in the Settings -> Online Accounts.

```sh
alias save='name="$(basename "$PWD")"; safe="${name// /_}"; ts="$(date +%F_%H-%M-%S)"; \
d="$XDG_RUNTIME_DIR/gvfs/google-drive:host=gmail.com,user=someuser/0AAbCDeFgHiJkLmNoP/1ZyXwVuTsRqPoNmLkJiHgFeDcBa9876543210/$safe"; \
mkdir -p "$d" && tar -czf "$d/backup_${ts}.tar.gz" --checkpoint=200 --checkpoint-action=dot .'

```

### pair

I used to connect to the same remote machines again and again with the one only login. I don't want to input fixed IP-address again and again.

```sh
pair() {
    case "$1" in
        m1)
            ssh polymedia@192.168.8.158 || return
            ;;
        hbh)
            ssh pramogos@192.168.8.167 || return
            ;;
    esac
}
```

**Usage example:** `pair m1`


### send

I am tired to provide the same username and the same IP-address of the remote machine each time when I need to send an updated file. Thus

```sh
send() {
    local src="$1"
    scp "$src" polymedia@192.168.8.158:/home/polymedia/app/app0/"$(basename "$src")"
}
```

**Usage example:** `send app.py`


### jlc

Very useful tool to get actual symbol, footprint and step-model for the required component from the LCSC.com

```sh
pip3 install jlc2kicadlib
```

Once the tool installed I use it with the same parameters. Thus there is no real need to provide them again and again. The command below creates the directory with the name of the required component and puts all the files available inside.

```sh
jlc() {
  if [ -z "$1" ]; then
    echo "Usage: jlc <JLC_code> [extra args...]"; return 1
  fi
  local code="$1"; shift
  JLC2KiCadLib "$code" -dir "$code" "$@"
}
```

**Usage example:** `jlc C283470`


### dump

coming soon


