# Legal AI CRM

Система обработки лидов и сообщений из Avito / Telegram / MAX / Email для юридических услуг.

## Цель
Платформа должна:
- принимать обращения клиентов из нескольких каналов;
- хранить единую историю общения;
- формировать AI draft-ответы;
- отправлять содержательные ответы только после одобрения юристом;
- собирать документы, голосовые, факты и хронологию;
- доводить лида до стадии "почти сделка".

## Основные модули
- Omnichannel inbox
- Lead card
- Approval queue
- Prompt manager
- AI draft + second-check
- Attachments and voice transcription
- Analytics
- Basic contract preparation

## Технологический стек
- Backend: FastAPI + PostgreSQL + Redis
- Frontend: Next.js
- Realtime: WebSocket / SSE
- Workers: Celery or Dramatiq
- Storage: S3-compatible storage
- Deployment: Docker + Nginx + VPS

## Статус
Проект на этапе scaffold / MVP v1.0.
