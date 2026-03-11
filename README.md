# 🐧 Debian Installer para Termux  

**Por VTZ MODS**  

> Um instalador automatizado para Termux que cria um ambiente Debian completo usando `proot-distro`. Ideal para quem quer um **segundo terminal Linux** dentro do Termux de forma rápida e sem usar os comandos tradicionais do Termux.  

---

## 🎯 Sobre o Script

Este script faz o seguinte:  

1. Atualiza e atualiza os pacotes do Termux (`pkg update && pkg upgrade`).  
2. Instala o **proot-distro**, necessário para rodar distribuições Linux dentro do Termux.  
3. Instala o **Debian** automaticamente, com checagem de falhas e loop de retry.  
4. Realiza **update e upgrade** dentro do Debian recém instalado.  
5. Exibe instruções finais para acessar o Debian.  

> ⚠️ Observação: Este script é **gratuito e público**, mas **não pode ser vendido**. Se for compartilhar, mantenha os créditos.  

---

## 📌 Pré-requisitos

- Termux atualizado (Android)  
- Conexão com a internet  
- Espaço livre suficiente (pelo menos 1-2 GB para Debian)  

---

## 🚀 Como usar

1. Abra o Termux.  
2. Baixe o script direto para o Termux:

```bash
curl -O https://github.com/vtzmods/script-install-debian
