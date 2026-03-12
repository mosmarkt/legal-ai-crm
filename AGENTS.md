# AGENTS.md

## Project overview
This repository contains a legal omnichannel CRM with AI-assisted message drafting, approval workflow, lead qualification, document collection, and analytics.

The system supports:
- Avito
- Telegram
- MAX
- Email

This is NOT a fully autonomous bot.
In v1.0, every substantial outgoing message must be approved by a human lawyer before being sent.

## Product rules
- Primary niche: legal services
- Language: Russian only
- Human approval is mandatory for substantial legal replies
- Safe service auto-reply is allowed for first contact only if it uses approved templates
- The system must avoid hallucinations and overpromising
- Forbidden claims include any guaranteed results
- The system must support multiple legal practices and different tone-of-voice styles

## Architecture rules
- Backend must use Python + FastAPI
- Frontend must use Next.js
- Database: PostgreSQL
- Cache/queue: Redis
- File storage must be abstracted behind a storage service
- Code should be modular and production-oriented
- Use alembic for migrations
- Use Pydantic schemas
- Separate API, service, repository, and integration layers

## Coding rules
- Write clean, typed, maintainable code
- Prefer explicitness over magic
- Add docstrings for core services
- Avoid dead code and placeholder comments without implementation
- Do not invent business rules beyond docs/
- If a requirement is unclear, implement the safest conservative version
- Keep code ready for multi-tenant evolution

## Testing rules
- Add unit tests for business logic
- Add integration tests for core API flows
- Do not merge code without at least minimal passing tests
- Prefer deterministic tests

## Initial development priorities
1. Backend scaffold
2. Database models and migrations
3. Auth + RBAC
4. Leads / Conversations / Messages
5. Approval queue
6. Attachments
7. AI draft pipeline
8. Prompt manager
9. Omnichannel linking
10. Frontend inbox and lead card

## Important UX rules
- Russian language UI
- Separate approval queue page
- Realtime updates for incoming messages and approval states
- Human-like delay settings must be configurable
- Old drafts must be marked outdated if new inbound messages arrive before approval

## Security rules
- Never hardcode secrets
- Use environment variables
- Validate uploads
- Log audit actions
- Protect role-based access strictly

## If implementing integrations
- Use adapter pattern
- Store raw events
- Ensure idempotency
- Provide retries and delivery status tracking
