# Codus OS — Cyber-Leopard Edition

```
          /\     /\
         {  `---'  }     CODUS OS
         {  O   O  }     Cyber-Leopard Edition
         ~~>  V  <~~     v1.0
          \  \|/  /
           `-----'
```

## Paket İçeriği

```
codus-os-package/
├── build-yazilimci-iso.sh          ← ISO üretici Bash scripti
│
├── usr/local/bin/
│   ├── codex-ai                    ← CodExAI Python asistanı
│   ├── codus-settings              ← Ayarlar GUI (tkinter)
│   └── codus-install               ← Mevcut sisteme kurulum scripti
│
├── usr/share/codus-os/
│   ├── themes/cyber-leopard/
│   │   ├── gtk3-theme.css          ← GTK3 neon yeşil tema
│   │   └── xfce4-terminal.rc       ← Terminal renk şeması
│   ├── icons/
│   │   ├── leopard-logo.svg        ← Siyah-yeşil leopar logosu
│   │   ├── codex-ai.svg
│   │   ├── settings.svg
│   │   └── terminal.svg
│   └── wallpapers/
│
├── usr/share/applications/
│   ├── codex-ai.desktop
│   └── codus-settings.desktop
│
├── etc/
│   ├── skel/                       ← Yeni kullanıcı başlangıç dosyaları
│   │   ├── .bashrc                 ← ASCII leopar logo + sistem özeti
│   │   ├── .profile
│   │   ├── .config/autostart/      ← Oturum açılışında otomatik başlat
│   │   └── Desktop/                ← Masaüstü kısayolları
│   └── codus-os/
│       └── config.conf             ← Sistem yapılandırması
```

## ISO Üretimi

### Gereksinimler (build makinesi)
- Ubuntu/Debian tabanlı Linux
- En az 10 GB boş disk alanı
- İnternet bağlantısı

### Kullanım

```bash
# 1. Paketi indirin / bu repoyu klonlayın
cd codus-os-package

# 2. Build scriptini çalıştırın (root gerektirir)
sudo bash build-yazilimci-iso.sh

# Hızlı yeniden derleme (cache kullanır):
sudo bash build-yazilimci-iso.sh --quick

# Farklı çıktı dizini:
sudo bash build-yazilimci-iso.sh --output /mnt/disk/isos/
```

### ISO → USB

```bash
# dd ile
sudo dd if=output/yazilimci.iso of=/dev/sdX bs=4M status=progress

# veya cp ile (hızlı)
sudo cp output/yazilimci.iso /dev/sdX
```

## CodExAI Kullanımı

CodExAI ilk açılışta OpenAI API anahtarı ister.

**API anahtarını ayarlamak için:**

```bash
# GUI ile:
codus-settings

# veya terminal ile:
export OPENAI_API_KEY="sk-..."
codex-ai
```

### CodExAI Komutları

| Komut | Açıklama |
|-------|----------|
| `help` | Yardım menüsü |
| `clear` | Ekranı temizle |
| `history` | Son 10 mesajı göster |
| `reset` | Sohbet geçmişini sıfırla |
| `run <cmd>` | Terminal komutu çalıştır (onaylı) |
| `exit` | Çıkış |

## Sistem Bilgileri

| Özellik | Değer |
|---------|-------|
| Taban | Ubuntu 24.04 LTS (Noble) |
| Mimari | amd64 |
| Masaüstü | XFCE4 |
| Tema | Cyber-Leopard (Siyah + #39FF14) |
| Live Kullanıcı | yazilimci / codus |
| AI Model | gpt-4o-mini (yapılandırılabilir) |

## Mevcut Sisteme Kurulum

ISO olmadan doğrudan kurulum:

```bash
sudo bash usr/local/bin/codus-install
```
