# FastAPI + Svelte Boilerplate

FastAPI(백엔드)와 SvelteKit(프론트엔드) 기반의 풀스택 개발 템플릿입니다.  
Docker Compose로 DB/백엔드/프론트 개발 환경을 한 번에 실행할 수 있습니다.

## Tech Stack

- Backend: FastAPI, Python
- Frontend: Svelte, JavaScript
- Database: PostgreSQL
- DevOps: Docker, Docker Compose

## Project Structure

```text
.
├── app/
│   ├── backend/
│   │   └── main.py
│   ├── frontend/
│   │   ├── src/
│   │   └── package.json
│   ├── db/
│   ├── requirements.txt
│   └── start.sh
├── Dockerfile
├── docker-compose.yaml
├── .env.dev
└── README.md
```

## Quick Start

1) 환경 변수 확인

- `.env.dev` 값을 프로젝트 환경에 맞게 수정합니다.

2) 컨테이너 빌드/실행

```bash
docker compose up --build
```

3) 접속 주소

- Frontend: `http://localhost:5173`
- Backend API: `http://localhost:8000`
- API Docs: `http://localhost:8000/docs`

## Development Commands

```bash
# 시작
docker compose up

# 재빌드 포함 시작
docker compose up --build

# 중지
docker compose down

# 볼륨까지 제거(초기화)
docker compose down -v
```

## Environment Variables

현재 `.env.dev`에서 사용하는 주요 변수:

- `DATABASE_ENGINE`
- `DATABASE_HOST`
- `DATABASE_PORT`
- `POSTGRES_DB`
- `POSTGRES_USER`
- `POSTGRES_PASSWORD`

## Notes

- 앱 컨테이너는 `app/start.sh`에서 프론트/백엔드를 함께 실행합니다.
- `app` 디렉터리를 볼륨 마운트하므로 코드 변경 시 개발 반영이 빠릅니다.
