# belajar-cicd-github

Aplikasi Go sederhana + pipeline CI/CD GitHub Actions:
test → build & push ke Docker Hub → deploy ke AWS EC2 via SSH → notifikasi Discord.

## Jalankan lokal
```bash
docker build -t belajar-cicd-github .
docker run -p 8080:8080 belajar-cicd-github
curl localhost:8080/health
```

## GitHub Secrets (Settings → Secrets and variables → Actions)
| Secret | Isi |
|---|---|
| `DOCKERHUB_USERNAME` | username Docker Hub |
| `DOCKERHUB_TOKEN` | Access Token Docker Hub (Account Settings → Security) |
| `EC2_HOST` | Public IP / DNS EC2 |
| `EC2_USER` | `ubuntu` (Ubuntu) atau `ec2-user` (Amazon Linux) |
| `EC2_SSH_KEY` | isi lengkap file private key `.pem` |
| `DISCORD_WEBHOOK_URL` | Discord → Channel Settings → Integrations → Webhooks |

## Setup EC2 (sekali saja)
```bash
# Ubuntu
sudo apt update && sudo apt install -y docker.io docker-compose-v2
sudo usermod -aG docker $USER   # logout/login lagi
mkdir -p ~/belajar-cicd-github
```
Security Group: buka port 22 (SSH) dan 80 (HTTP).
Jika repo Docker Hub private, jalankan `docker login` di EC2 sekali.
