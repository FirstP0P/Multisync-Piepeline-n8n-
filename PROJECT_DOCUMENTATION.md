# Multi-System Data Sync & Reporting Pipeline

> An automated pipeline that pulls data from multiple disparate systems, normalizes/merges it, generates a recurring report, and uses an LLM to summarize key changes — built to demonstrate workflow automation, system integration, and AI-agent skills for a Business Process Automation / AI Workflow Engineer role.

---

## 1. Project Overview

**Goal:** Simulate a real business need — "give me a daily/weekly summary of what changed across our systems" — and solve it end-to-end with automation tooling instead of a one-off script.

**Why this project maps to the job:**
| JD Requirement | How this project covers it |
|---|---|
| Analyze & map business workflows | You'll document the "before" manual reporting process and the "after" automated one |
| Build automated workflows (n8n/Zapier/Make) | Core pipeline built in n8n |
| Integrate systems via APIs/webhooks/data pipelines | Pulls from 3 sources: a database, a spreadsheet, and a public API |
| AI agents (OpenAI/Claude/LLM tools) | Groq API (LLM inference) summarizes the merged data in plain English |
| Rule-based decision engines / alerts | Anomaly/threshold detection triggers a Gmail email alert |
| Documentation & process maps | This file + a process diagram |
| Continuous improvement | A "v2 improvements" section at the end |

**Data sources (pick simulated/sandbox versions so no real business data is needed):**
1. **Spreadsheet** — Google Sheets (e.g., manually maintained "inventory" or "expenses" sheet)
2. **Database** — PostgreSQL (simulating an internal "orders" or "customers" table)
3. **External API** — Frankfurter API (free, no signup, no API key — live currency exchange rates)

**Output:** A daily/weekly report delivered via Gmail, containing:
- Merged/normalized data summary (tables/numbers)
- An LLM-generated plain-English narrative of key changes, anomalies, and trends
- Auto-flagged anomalies (rule-based thresholds)

---

## 2. Architecture (High Level)

```
 ┌─────────────┐     ┌──────────────┐     ┌────────────────┐
 │ Google Sheet│     │  PostgreSQL  │     │  External API  │
 │  (manual)   │     │  (orders db) │     │ (Frankfurter)  │
 └──────┬──────┘     └──────┬───────┘     └───────┬────────┘
        │                   │                     │
        └─────────┬─────────┴───────────┬─────────┘
                   ▼                     ▼
            ┌─────────────────────────────────┐
            │     n8n Workflow Engine         │
            │  1. Pull from all 3 sources     │
            │  2. Normalize & merge data      │
            │  3. Run rule-based anomaly check│
            │  4. Call Groq API for summary   │
            │  5. Format report               │
            └────────────────┬────────────────┘
                              ▼
                  ┌───────────────────────┐
                  │   Gmail (Email)       │
                  └───────────────────────┘
```

---

## 3. Tech Stack

| Layer | Tool | Notes |
|---|---|---|
| Workflow orchestration | n8n (self-hosted via Docker) | Free, runs locally, no GPU needed |
| Database | PostgreSQL (Docker) | Simulated "orders" table |
| Spreadsheet | Google Sheets + Sheets API | Simulated "inventory/expenses" |
| External API | Frankfurter API (currency exchange rates) | Free, no signup, no API key needed |
| AI summarization | Groq API (LLM inference) | Generates the narrative summary |
| Notification | Gmail (via Gmail API / SMTP) | Final report delivery |
| Documentation | Markdown + a process diagram (draw.io / Excalidraw) | For portfolio + JD alignment |

---

## 4. Day-Wise Build Plan

### **Day 1 — Setup & Environment**
- Install Docker Desktop (if not already installed).
- Set up n8n locally via Docker (`docker-compose up`).
- Set up PostgreSQL via Docker, create a sample `orders` table with seed data.
- Create a Google Sheet ("Inventory") with sample columns (item, stock, last_updated).
- Get API keys ready: Groq API key, Google Sheets API credentials, Gmail API credentials (or App Password for SMTP).
- **Deliverable:** All services running locally, credentials stored in `.env`.

### **Day 2 — Data Source Connections**
- In n8n, build 3 separate sub-workflows (or nodes) to pull data:
  - PostgreSQL node → query `orders` table.
  - Google Sheets node → read "Inventory" sheet.
  - HTTP Request node → call the Frankfurter API (`https://api.frankfurter.app/latest?from=USD`), no authentication needed.
- Test each connection independently, confirm data is returned correctly.
- **Deliverable:** 3 working n8n nodes, each returning raw JSON from its source. Screenshot/export each for documentation.

> **Gotcha to watch for:** The Google Sheets node's "From list" document picker uses the Google Drive API behind the scenes. If you see a 403 error mentioning the Drive API, go enable it at `console.cloud.google.com/apis/library/drive.googleapis.com` for your project, wait a minute, then retry — or switch the Document field to "By URL"/"By ID" mode to bypass it entirely.

### **Day 3 — Normalize & Merge Data**
- Write a Function/Code node in n8n (JavaScript) to:
  - Normalize field names/types across the 3 sources (e.g., consistent date formats, currency formats).
  - Merge into a single structured JSON object (e.g., `{ orders: [...], inventory: [...], external: [...] }`).
- Add basic validation (handle missing/null fields gracefully).
- **Deliverable:** A single merged JSON payload, tested with sample data from all 3 sources.

### **Day 4 — Rule-Based Anomaly Detection**
- Define 2–3 simple business rules, e.g.:
  - Inventory stock below threshold → flag "low stock."
  - Orders count drop/spike vs. previous period → flag "anomaly."
  - Exchange rate (e.g., USD→INR) moves outside an expected range → flag "alert."
- Implement these as a Function node or IF/Switch nodes in n8n.
- Output a `flags` array alongside the merged data.
- **Deliverable:** Working anomaly-detection logic with at least one flag triggering correctly on test data.

### **Day 5 — AI Summary Layer (Groq API Integration)**
- Add an HTTP Request node calling the Groq API (`/openai/v1/chat/completions` — Groq uses an OpenAI-compatible endpoint, e.g. with a model like `llama-3.3-70b-versatile`).
- Prompt design: feed it the merged JSON + flags, ask it to write a short plain-English summary highlighting key changes and anomalies.
- Parse the response and extract the summary text.
- **Deliverable:** A working node that turns raw merged data into a 3–5 sentence human-readable summary.

### **Day 6 — Report Formatting & Delivery (Gmail)**
- Build the final report structure (HTML email template) combining:
  - Data tables/numbers
  - Anomaly flags
  - AI-generated narrative
- Connect to a Gmail node (OAuth2) or SMTP node to send the report to your own inbox.
- Add a Cron/Schedule trigger node (daily or weekly) to automate the whole run.
- **Deliverable:** End-to-end automated pipeline — triggers on schedule, runs all steps, delivers final report via Gmail.

### **Day 7 — Documentation, Process Map & Polish**
- Create a process map diagram (before/after manual vs. automated) using Excalidraw or draw.io.
- Write up:
  - Problem statement (the "business case")
  - Architecture diagram (already above)
  - Setup/run instructions (`README.md`)
  - Screenshots of the n8n workflow and a sample report output
- Add a "v2 improvements" section (see below) to show forward-thinking.
- Export the n8n workflow as JSON and commit everything to a GitHub repo.
- **Deliverable:** Polished GitHub repo + documentation ready to link in your resume/portfolio.

---

## 5. Folder/File Structure

> Items are tagged with the Day they get created — you won't have the full structure on Day 0, it builds up as you progress.

```
multisync-pipeline/
│
├── README.md                      # Quick-start + overview (for GitHub)              [Day 7]
├── PROJECT_DOCUMENTATION.md       # This file — full day-wise doc                    [Day 0]
├── docker-compose.yml             # Spins up n8n + Postgres                          [Day 0]
├── .env.example                   # Template for required API keys/secrets          [Day 1]
│
├── db/
│   └── init.sql                   # Seed script for the orders table                 [Day 0]
│
├── n8n/
│   ├── workflows/
│   │   └── multisync-pipeline.json   # Exported n8n workflow                         [Day 6-7]
│   └── credentials-notes.md          # Notes on which credentials map to which node (no real secrets)  [Day 1]
│
├── docs/
│   ├── architecture-diagram.png                                                      [Day 7]
│   ├── process-map-before-after.png                                                  [Day 7]
│   └── sample-report-output.png                                                      [Day 7]
│
└── scripts/
    └── seed-google-sheet.md        # Manual steps / sample data for the Inventory sheet  [Day 1]
```

**Day 0 checklist (what you should have right now):**
```
multisync-pipeline/
├── docker-compose.yml
└── db/
    └── init.sql
```
Everything else gets added progressively as you reach that day in the plan below.

---

## 6. Initialization Steps (Other Technologies)

### Docker Compose (n8n + PostgreSQL)
```yaml
version: "3.8"
services:
  postgres:
    image: postgres:16
    restart: always
    environment:
      POSTGRES_USER: admin
      POSTGRES_PASSWORD: admin123
      POSTGRES_DB: orders_db
    ports:
      - "5432:5432"
    volumes:
      - ./db/init.sql:/docker-entrypoint-initdb.d/init.sql

  n8n:
    image: docker.n8n.io/n8nio/n8n
    restart: always
    ports:
      - "5678:5678"
    environment:
      - N8N_BASIC_AUTH_ACTIVE=true
      - N8N_BASIC_AUTH_USER=admin
      - N8N_BASIC_AUTH_PASSWORD=admin123
    volumes:
      - ~/.n8n:/home/node/.n8n
```

### `.env.example`
```
GROQ_API_KEY=your_groq_api_key_here
GMAIL_CLIENT_ID=your_gmail_oauth_client_id_here
GMAIL_CLIENT_SECRET=your_gmail_oauth_client_secret_here
GMAIL_REFRESH_TOKEN=your_gmail_oauth_refresh_token_here
GOOGLE_SHEETS_CREDENTIALS_JSON=path_or_inline_json
# Note: No API key needed for the external API (Frankfurter) — it's open and free.
```

### `db/init.sql` (sample seed)
```sql
CREATE TABLE orders (
    id SERIAL PRIMARY KEY,
    customer_name VARCHAR(100),
    amount NUMERIC,
    status VARCHAR(50),
    created_at TIMESTAMP DEFAULT NOW()
);

INSERT INTO orders (customer_name, amount, status) VALUES
('Alice', 250.00, 'completed'),
('Bob', 75.50, 'pending'),
('Charlie', 430.00, 'completed');
```

---

## 7. Future Improvements (v2 — for "continuous improvement" talking point)
- Add a 4th data source for richer cross-system correlation.
- Replace fixed thresholds with a lightweight ML-based anomaly detector.
- Add a feedback loop where flagged anomalies get logged and reviewed weekly to refine rules.
- Move from Gmail-only delivery to a small dashboard (e.g., a simple Streamlit view) for historical trend tracking.
- Add retry/error-handling nodes in n8n for resilience against source downtime.

---

## 8. Interview Talking Points
- Explain the **before/after**: manual data-pulling and reporting vs. automated pipeline.
- Walk through **why n8n** (visual workflow, easy to hand off/maintain vs. raw scripts — matches "low-code" JD requirement).
- Highlight the **rule engine + AI layer combo** — shows you understand when to use deterministic logic vs. LLM judgment.
- Mention **scalability**: how a 4th or 5th data source could be added without redesigning the pipeline.
