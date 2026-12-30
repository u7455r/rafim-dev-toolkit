#!/data/data/com.termux/files/usr/bin/bash

VERSION="1.0.0"
APP="RAFIM DEV TOOLKIT PRO"
ROOT="$HOME/rafim-dev-toolkit"

BLUE='\033[1;34m'
CYAN='\033[1;36m'
GREEN='\033[1;32m'
YELLOW='\033[1;33m'
RED='\033[1;31m'
RESET='\033[0m'

pause() {
    echo
    read -rp "Press ENTER to continue..."
}

header() {
    clear
    echo -e "${CYAN}"
    echo "╔══════════════════════════════════════╗"
    echo "║       RAFIM DEV TOOLKIT PRO          ║"
    echo "║           VERSION $VERSION               ║"
    echo "╚══════════════════════════════════════╝"
    echo -e "${RESET}"
}

install_pkg() {
    local package="$1"
    echo -e "${YELLOW}Installing: $package${RESET}"
    pkg install "$package" -y
    pause
}

install_npm() {
    pkg install nodejs-lts -y
    npm install -g "$1"
    pause
}

install_python_package() {
    pkg install python -y
    python -m pip install "$1"
    pause
}

website_menu() {
    while true; do
        header
        echo "         WEBSITE DEVELOPMENT"
        echo "--------------------------------------"
        echo "1. Git"
        echo "2. Node.js"
        echo "3. PHP"
        echo "4. Vite + React Project"
        echo "5. Vue Project"
        echo "6. HTML Starter Project"
        echo "0. Back"
        read -rp "Choose: " c

        case "$c" in
            1) install_pkg git ;;
            2) install_pkg nodejs-lts ;;
            3) install_pkg php ;;
            4) create_project vite ;;
            5) create_project vue ;;
            6) create_project html ;;
            0) return ;;
            *) echo "Invalid option"; sleep 1 ;;
        esac
    done
}

python_menu() {
    while true; do
        header
        echo "          PYTHON DEVELOPMENT"
        echo "--------------------------------------"
        echo "1. Python"
        echo "2. Flask"
        echo "3. Django"
        echo "4. FastAPI"
        echo "5. Jupyter"
        echo "6. Create Python Project"
        echo "0. Back"
        read -rp "Choose: " c

        case "$c" in
            1) install_pkg python ;;
            2) install_python_package flask ;;
            3) install_python_package django ;;
            4) install_python_package fastapi ;;
            5) install_python_package jupyter ;;
            6) create_project python ;;
            0) return ;;
            *) echo "Invalid option"; sleep 1 ;;
        esac
    done
}

github_menu() {
    while true; do
        header
        echo "             GITHUB MANAGER"
        echo "--------------------------------------"
        echo "1. Install Git"
        echo "2. Install GitHub CLI"
        echo "3. Clone Repository"
        echo "4. Git Status"
        echo "5. Git Add + Commit"
        echo "6. Git Push"
        echo "7. Git Pull"
        echo "0. Back"
        read -rp "Choose: " c

        case "$c" in
            1) install_pkg git ;;
            2) install_pkg gh ;;
            3)
                read -rp "Repository URL: " url
                git clone "$url"
                pause ;;
            4)
                git status
                pause ;;
            5)
                git add .
                read -rp "Commit message: " msg
                git commit -m "$msg"
                pause ;;
            6)
                git push
                pause ;;
            7)
                git pull
                pause ;;
            0) return ;;
            *) echo "Invalid option"; sleep 1 ;;
        esac
    done
}

backend_menu() {
    while true; do
        header
        echo "           BACKEND DEVELOPMENT"
        echo "--------------------------------------"
        echo "1. Node.js"
        echo "2. Express.js"
        echo "3. Flask"
        echo "4. Django"
        echo "5. SQLite"
        echo "6. Redis CLI"
        echo "0. Back"
        read -rp "Choose: " c

        case "$c" in
            1) install_pkg nodejs-lts ;;
            2) install_npm express ;;
            3) install_python_package flask ;;
            4) install_python_package django ;;
            5) install_pkg sqlite ;;
            6) install_pkg redis ;;
            0) return ;;
            *) echo "Invalid option"; sleep 1 ;;
        esac
    done
}

api_menu() {
    while true; do
        header
        echo "             API & JSON TOOLS"
        echo "--------------------------------------"
        echo "1. cURL"
        echo "2. jq JSON Processor"
        echo "3. HTTPie"
        echo "4. Python Requests"
        echo "5. Test API URL"
        echo "0. Back"
        read -rp "Choose: " c

        case "$c" in
            1) install_pkg curl ;;
            2) install_pkg jq ;;
            3) install_python_package httpie ;;
            4) install_python_package requests ;;
            5)
                read -rp "Enter API URL: " url
                curl -i --max-time 20 "$url"
                pause ;;
            0) return ;;
            *) echo "Invalid option"; sleep 1 ;;
        esac
    done
}

create_project() {
    local type="$1"
    local name

    read -rp "Project name: " name
    if [[ ! "$name" =~ ^[a-zA-Z0-9_-]+$ ]]; then
        echo "Invalid project name."
        pause
        return
    fi

    mkdir -p "$HOME/$name"

    case "$type" in
        html)
            cat > "$HOME/$name/index.html" <<'HTML'
<!DOCTYPE html>
<html lang="en">
<head>
<meta charset="UTF-8">
<meta name="viewport" content="width=device-width, initial-scale=1.0">
<title>My Website</title>
<style>
body {
  font-family: Arial, sans-serif;
  text-align: center;
  padding: 50px 15px;
  background: #f5f7ff;
}
h1 { color: #2457d6; }
</style>
</head>
<body>
<h1>Hello Developer!</h1>
<p>Your new website is ready.</p>
</body>
</html>
HTML
            ;;
        python)
            cat > "$HOME/$name/main.py" <<'PY'
def main():
    print("Hello Developer!")
    print("Welcome to RAFIM DEV TOOLKIT PRO")

if __name__ == "__main__":
    main()
PY
            ;;
        vite)
            pkg install nodejs-lts -y
            cd "$HOME/$name" || return
            npm create vite@latest . -- --template react
            npm install
            ;;
        vue)
            pkg install nodejs-lts -y
            cd "$HOME/$name" || return
            npm create vite@latest . -- --template vue
            npm install
            ;;
    esac

    echo -e "${GREEN}Project created: $HOME/$name${RESET}"
    pause
}

utilities_menu() {
    while true; do
        header
        echo "           DEVELOPER UTILITIES"
        echo "--------------------------------------"
        echo "1. Nano Editor"
        echo "2. Vim Editor"
        echo "3. Make"
        echo "4. Clang Compiler"
        echo "5. OpenSSH"
        echo "6. Wget"
        echo "0. Back"
        read -rp "Choose: " c

        case "$c" in
            1) install_pkg nano ;;
            2) install_pkg vim ;;
            3) install_pkg make ;;
            4) install_pkg clang ;;
            5) install_pkg openssh ;;
            6) install_pkg wget ;;
            0) return ;;
            *) echo "Invalid option"; sleep 1 ;;
        esac
    done
}

status_menu() {
    header
    echo "        INSTALLED TOOLS STATUS"
    echo "--------------------------------------"

    for cmd in git node npm python php curl wget jq gh; do
        if command -v "$cmd" >/dev/null 2>&1; then
            echo -e "${GREEN}[INSTALLED]${RESET} $cmd"
        else
            echo -e "${RED}[NOT INSTALLED]${RESET} $cmd"
        fi
    done
    pause
}

main_menu() {
    while true; do
        header
        echo " [01] Website Development"
        echo " [02] Python Development"
        echo " [03] Git & GitHub Manager"
        echo " [04] Backend Development"
        echo " [05] API & JSON Tools"
        echo " [06] Project Generator"
        echo " [07] Developer Utilities"
        echo " [08] Installed Tools Status"
        echo " [09] Update Toolkit"
        echo " [10] Documentation"
        echo " [00] Exit"
        echo "--------------------------------------"

        read -rp "Select Option: " choice

        case "$choice" in
            1|01) website_menu ;;
            2|02) python_menu ;;
            3|03) github_menu ;;
            4|04) backend_menu ;;
            5|05) api_menu ;;
            6|06)
                header
                echo "1. HTML"
                echo "2. Python"
                echo "3. Vite + React"
                echo "4. Vue"
                read -rp "Project type: " t
                case "$t" in
                    1) create_project html ;;
                    2) create_project python ;;
                    3) create_project vite ;;
                    4) create_project vue ;;
                    *) echo "Invalid option"; pause ;;
                esac ;;
            7|07) utilities_menu ;;
            8|08) status_menu ;;
            9|09)
                if [[ -f "$ROOT/update.sh" ]]; then
                    bash "$ROOT/update.sh"
                else
                    echo "Update script not found."
                    pause
                fi ;;
            10)
                if [[ -f "$ROOT/README.md" ]]; then
                    cat "$ROOT/README.md" | more
                else
                    echo "README not found."
                fi
                pause ;;
            0|00) echo "Goodbye!"; exit 0 ;;
            *) echo "Invalid option"; sleep 1 ;;
        esac
    done
}

main_menu
