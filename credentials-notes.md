# Credentials Mapping Notes

This file documents which credentials map to which n8n nodes.
Never store real API keys here — use .env or n8n's credential store.

| n8n Node | Credential Type | Where to Get It |
|---|---|---|
| Get row(s) in sheet | Google Sheets OAuth2 | Google Cloud Console → OAuth 2.0 Client ID |
| Gmail (Send report) | Gmail OAuth2 | Same OAuth client, Gmail API must be enabled |
| Build Prompt (Code node) | Groq API Key (hardcoded in code) | console.groq.com → API Keys |
| Execute a SQL query | Postgres credential | Host: multisync_postgres, DB: orders_db, User: admin |

## Google OAuth Setup Notes
- OAuth consent screen must be in "Testing" mode
- Both anishnakhale@gmail.com and anishwork26@gmail.com added as test users
- Redirect URI: http://localhost:5678/rest/oauth2-credential/callback
- APIs enabled: Google Sheets API, Google Drive API, Gmail API

## Important
- Google OAuth tokens expire after ~1 week of inactivity
- To reconnect: open the node → edit credential → Sign in with Google again
- Groq API key is stored directly in the "Build Prompt" Code node
