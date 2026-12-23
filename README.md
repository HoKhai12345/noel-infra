# noel-infra

Repo hạ tầng của hệ thống Noel. Đây là nơi ghép các service lại:

- `docker-compose.yml`: chạy local, build từ 3 repo bên cạnh
- `docker-compose.prod.yml`: chạy trên VPS, kéo image từ GHCR
- `gateway/nginx.conf`: điểm vào duy nhất
- `postgres/init.sql`: tạo database và data mẫu

## 4 repo cần có

```text
noel/
  noel-infra/
  web-noel/
  greeting-svc/
  gift-svc/
```

Trên GitHub cũng tạo đúng 4 repo với các tên đó.

## Chạy local

```powershell
cd D:\BinhAnh\Learn\noel\noel-infra
docker compose up --build
```

Mở [http://localhost:8080](http://localhost:8080).

## Đưa lên VPS lần đầu

1. Tạo 4 GitHub repo, push từng repo lên nhánh `main`.
2. Đợi 3 workflow service build xong image trên GHCR.
3. Nếu image đang private: vào GitHub Packages và chuyển sang public, hoặc để VPS `docker login ghcr.io`.
4. Trên VPS cần cài sẵn Docker + Docker Compose, và user SSH phải ghi được `/opt/noel-infra`.
   Lần deploy đầu, workflow sẽ tự clone repo và tạo `.env` nếu chưa có.

5. Mở firewall VPS cho cổng 8080. Không mở 3001, 3002, 5432.

## GitHub Secrets cho repo `noel-infra`

| Secret | Ý nghĩa |
|---|---|
| `VPS_HOST` | IP hoặc domain VPS |
| `VPS_USER` | user SSH, ví dụ `ubuntu` |
| `VPS_PASSWORD` | mật khẩu SSH của VPS |
| `GHCR_USER` | username GitHub. Image trên GHCR dùng bản viết thường, ví dụ `hokhai12345` |
| `GHCR_TOKEN` | Personal Access Token có quyền `read:packages` |

## Secret tùy chọn cho 3 repo service

`INFRA_DISPATCH_TOKEN`: PAT có quyền `repo`.  
Khi có secret này, push service sẽ tự gọi workflow deploy của `noel-infra`.

Nếu chưa tạo secret, bạn vào repo `noel-infra` và chạy workflow **Deploy Noel stack to VPS** bằng tay.

## Sửa gì thì push repo nào

- Sửa lời chúc → `greeting-svc`
- Sửa bốc thăm → `gift-svc`
- Sửa giao diện → `web-noel`
- Sửa Nginx, Compose, Postgres → `noel-infra`
