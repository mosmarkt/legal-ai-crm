# Architecture

## Backend
FastAPI monolith with modular domain structure:
- auth
- leads
- conversations
- messages
- attachments
- ai
- prompts
- approvals
- analytics
- integrations

## Frontend
Next.js application with:
- dashboard
- inbox
- lead card
- approval queue
- prompt manager
- settings

## Storage
- PostgreSQL for relational data
- Redis for queue/cache
- Object storage for files
- Raw external events stored for audit/debug

## Realtime
Use WebSocket or SSE for:
- new inbound messages
- draft generation updates
- approval status changes

## AI flow
1. inbound message received
2. saved as raw event + normalized message
3. lead/conversation updated
4. AI summary and classification updated
5. draft reply generated
6. optional second-check for risky questions
7. item appears in approval queue
8. lawyer approves and sends
