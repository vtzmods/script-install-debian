#!/data/data/com.termux/files/usr/bin/bash

# ======================================
#   INSTALADOR DEBIAN PARA TERMUX
#-------------------------------------------------------------------°
#   by VTZ MODS 
# ======================================
# por favor, se for compartilhar deixa os créditos e pode repassar, não pode vender, por que este arquivo e um arquivo público, para ajudar vocês a terem meio que um segundo terminal com mais rapidez sem usar pkg ou os comandos tradicional do TERMUX espero que eu tenha ajudado, ficarei feliz se me seguir no YouTube e no tiktok.

# TIKTOK: https://www.tiktok.com/@dn_vtz_mods?_r=1&_t=ZS-94c1wHYDmJW
# YOUTUBE: https://youtube.com/@vtz_mods?si=cdQuFYCo6PLKp1dS
# ======================================

# CORES
VERMELHO="\e[31m"
VERDE="\e[32m"
AMARELO="\e[33m"
AZUL="\e[34m"
CYAN="\e[36m"
RESET="\e[0m"

log() {
echo -e "${CYAN}[ LOG ]${RESET} $1"
}

success() {
echo -e "${VERDE}[ ✔ SUCESSO ]${RESET} $1"
}

error() {
echo -e "${VERMELHO}[ ✖ ERRO ]${RESET} $1"
}

warning() {
echo -e "${AMARELO}[ ⚠ AVISO ]${RESET} $1"
}

# ======================
#   CHECK UPDATE
# ======================
log "Atualizando pacotes do Termux..."
pkg update -y && pkg upgrade -y
success "Pacotes atualizados!"

# =======================
#   INSTALAR PROOT-DISTRO
# ========================
log "Instalando proot-distro..."
pkg install proot-distro -y
success "proot-distro instalado!"

# ============================
#   INSTALAR DEBIAN (COM LOOP)
# ============================
instalar_debian() {
    log "Tentando instalar o Debian..."

    proot-distro install debian

    if [ $? -ne 0 ]; then
        error "Falha ao instalar o Debian!"
        warning "Tentando novamente em 3 segundos..."
        sleep 3
        instalar_debian
    else
        success "Debian instalado com sucesso!"
    fi
}

instalar_debian

# ================================
#   UPDATE & UPGRADE DENTRO DO DEBIAN
# ================================
log "Executando update e upgrade dentro do Debian..."

proot-distro login debian -- bash -c "
apt update -y && apt upgrade -y
"

success "Debian atualizado internamente!"

# FINALIZAÇÃO

echo -e "${AZUL}
=========================================
   Debian instalado com sucesso! 😎🔥
   Para entrar nele, use:
   ${VERDE}proot-distro login debian${RESET}
   
   ${AMARELO}by: [DN]  𝐕𝐓𝐙 𝐌𝐎𝐃𝐒 𝐃𝐎𝐌𝐈𝐍𝐀 神 𖠋 </>
=========================================
${AZUL}
${RESET}"