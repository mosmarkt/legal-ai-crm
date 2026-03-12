up:
	docker-compose up --build

down:
	docker-compose down

backend-shell:
	docker-compose exec backend bash

frontend-shell:
	docker-compose exec frontend sh

test-backend:
	docker-compose exec backend pytest

lint-backend:
	docker-compose exec backend ruff check .

format-backend:
	docker-compose exec backend black .

migrate:
	docker-compose exec backend alembic upgrade head

makemigrations:
	docker-compose exec backend alembic revision --autogenerate -m "auto"
