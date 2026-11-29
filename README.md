# Freshsales MCP Server

HTTP-based MCP server for the Freshsales CRM API with OAuth authentication and Docker deployment.

## Features

- **54 tools** covering contacts, accounts, deals, tasks, appointments, notes, sales activities, search, and more
- **OAuth 2.0** with PKCE and pre-shared token support
- **StreamableHTTPServerTransport** for HTTP-based MCP communication
- **Docker** multi-stage build with Cloudflare tunnel integration

## Quick Start

### Prerequisites

- Node.js >= 22
- Freshsales API key ([Settings > API Settings](https://support.freshsales.io/en/support/solutions/articles/50000002503-how-to-find-my-api-key-))
- Freshsales subdomain alias (e.g., `acme` for `acme.myfreshworks.com`)

### Setup

```bash
cp .env.example .env
# Edit .env with your FRESHSALES_API_KEY and FRESHSALES_ALIAS
npm install
npm run build
npm start
```

### Configuration

| Variable | Required | Description |
|----------|----------|-------------|
| `FRESHSALES_API_KEY` | Yes | Freshsales API key |
| `FRESHSALES_ALIAS` | Yes | Subdomain (e.g., `acme` for acme.myfreshworks.com) |
| `PORT` | No | Server port (default: 8768) |
| `HOST` | No | Bind address (default: 0.0.0.0) |
| `MCP_ALLOWED_TOKENS` | No | Pre-shared bearer tokens (comma-separated) |
| `ISSUER_URL` | No | OAuth issuer URL |

### MCP Client Configuration

```json
{
  "mcpServers": {
    "freshsales": {
      "url": "http://localhost:8768/mcp",
      "headers": {
        "Authorization": "Bearer YOUR_MCP_TOKEN"
      }
    }
  }
}
```

## Tools

### Contacts (9 tools)

`freshsales_list_contacts`, `freshsales_get_contact`, `freshsales_create_contact`, `freshsales_update_contact`, `freshsales_upsert_contact`, `freshsales_delete_contact`, `freshsales_list_contact_filters`, `freshsales_list_contact_fields`, `freshsales_list_contact_activities`

### Sales Accounts (9 tools)

`freshsales_list_accounts`, `freshsales_get_account`, `freshsales_get_account_contacts`, `freshsales_create_account`, `freshsales_update_account`, `freshsales_upsert_account`, `freshsales_delete_account`, `freshsales_list_account_filters`, `freshsales_list_account_fields`

### Deals (8 tools)

`freshsales_list_deals`, `freshsales_get_deal`, `freshsales_create_deal`, `freshsales_update_deal`, `freshsales_upsert_deal`, `freshsales_delete_deal`, `freshsales_list_deal_filters`, `freshsales_list_deal_fields`

### Tasks (5 tools)

`freshsales_list_tasks`, `freshsales_get_task`, `freshsales_create_task`, `freshsales_update_task`, `freshsales_mark_task_done`, `freshsales_delete_task`

### Appointments (5 tools)

`freshsales_list_appointments`, `freshsales_get_appointment`, `freshsales_create_appointment`, `freshsales_update_appointment`, `freshsales_delete_appointment`

### Notes (3 tools)

`freshsales_list_contact_notes`, `freshsales_list_account_notes`, `freshsales_list_deal_notes`, `freshsales_create_note`, `freshsales_update_note`, `freshsales_delete_note`

### Sales Activities (5 tools)

`freshsales_list_sales_activities`, `freshsales_get_sales_activity`, `freshsales_create_sales_activity`, `freshsales_update_sales_activity`, `freshsales_delete_sales_activity`

### Search & Lookup (3 tools)

`freshsales_search`, `freshsales_lookup`, `freshsales_filtered_search`

### Selectors & Lists (5 tools)

`freshsales_get_selector`, `freshsales_find_user`, `freshsales_list_lists`, `freshsales_create_list`, `freshsales_add_contacts_to_list`, `freshsales_remove_contacts_from_list`

## Development

```bash
npm run build          # Compile TypeScript
npm run build:check    # Type check only
npm test               # Build + run tests
npm run test:watch     # Watch mode
```

## Deployment

```bash
npm run docker:build       # Full build with tests
npm run docker:build:fast  # Skip tests
docker compose up -d       # Start container
```

## Health Check

```
GET /health → { "status": "ok", "server": "freshsales-mcp-server-http" }
```
