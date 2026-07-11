# 📊 Multi-System Data Sync & Reporting Pipeline

An automated business intelligence pipeline that pulls data from multiple systems, detects anomalies using rule-based logic, generates an AI-powered executive summary via Groq, and delivers a formatted HTML report to Gmail — on a daily schedule.

Built as a portfolio project targeting a **Business Process Automation / AI Workflow Engineer** role.

---

## 🏗️ Architecture

```
┌─────────────────┐   ┌──────────────┐   ┌────────────────────┐
│  Google Sheets  │   │  PostgreSQL  │   │  Frankfurter API   │
│  (Inventory)    │   │  (Orders DB) │   │  (Exchange Rates)  │
└────────┬────────┘   └──────┬───────┘   └─────────┬──────────┘
         │                   │                      │
         └──────────┬────────┴──────────┬───────────┘
                    ▼                   ▼
             ┌─────────────────────────────────┐
             │         n8n Workflow            │
             │  1. Pull from all 3 sources     │
             │  2. Normalize & merge data      │
             │  3. Run anomaly detection rules │
             │  4. Call Groq API for summary   │
             │  5. Format HTML report          │
             │  6. Send via Gmail              │
             └────────────────┬────────────────┘
                              ▼
                   ┌─────────────────┐
                   │  Gmail Report   │
                   │  (Daily 8 AM)   │
                   └─────────────────┘
```

---

## 🛠️ Tech Stack

| Layer | Tool |
|---|---|
| Workflow Orchestration | n8n (self-hosted via Docker) |
| Database | PostgreSQL 16 (Docker) |
| Spreadsheet | Google Sheets (via OAuth2) |
| External API | Frankfurter API (live currency rates) |
| AI Summarization | Groq API (`llama-3.3-70b-versatile`) |
| Report Delivery | Gmail (via OAuth2) |
| Schedule | n8n Cron trigger (daily at 8 AM) |

---

## 📁 Project Structure

```
multisync-pipeline/
│
├── README.md                         # This file
├── PROJECT_DOCUMENTATION.md          # Full day-wise build documentation
├── docker-compose.yml                # Spins up n8n + Postgres
├── .env.example                      # Template for required secrets
│
├── db/
│   └── init.sql                      # Seed script for orders table
│
├── n8n/
│   ├── workflows/
│   │   └── multisync-pipeline.json   # Exported n8n workflow
│   └── credentials-notes.md         # Credential mapping notes
│
├── docs/
│   ├── architecture-diagram.png
│   ├── process-map-before-after.png
│   └── sample-report-output.png
│
└── scripts/
    └── seed-google-sheet.md          # Sample Inventory sheet setup
```

---

## 🚀 Getting Started

### Prerequisites
- Docker Desktop installed and running
- A Google Cloud project with Sheets API, Drive API, and Gmail API enabled
- A Groq API key (free at console.groq.com)

### 1. Clone the repo
```bash
git clone https://github.com/FirstP0P/Multisync-Piepeline-n8n-git
cd multisync-pipeline
```

### 2. Start Docker services
```bash
docker-compose up -d
```

### 3. Verify database
```bash
docker exec -it multisync_postgres psql -U admin -d orders_db -c "SELECT * FROM orders;"
```

### 4. Open n8n
Go to `http://localhost:5678` and log in.

### 5. Import the workflow
In n8n → top menu → Import → select `n8n/workflows/multisync-pipeline.json`

### 6. Set up credentials in n8n
| Credential | Where to get it |
|---|---|
| Google Sheets OAuth2 | Google Cloud Console → OAuth 2.0 Client |
| Gmail OAuth2 | Same OAuth client, Gmail API enabled |
| Groq API Key | console.groq.com → API Keys |

### 7. Set up Google Sheet
Create a Google Sheet named `Inventory` with columns: `item`, `stock`, `last_updated`. Add a few rows of sample data.

### 8. Run the workflow
Click **Execute workflow** in n8n — you should receive a report email within seconds.

---

## 📧 Sample Report Output

The pipeline delivers a formatted HTML email containing:
- **AI Executive Summary** — 4-5 sentence narrative from Groq
- **Anomaly Flags** — colour-coded alerts (WARNING / ALERT / INFO)
- **Orders Table** — all orders with status
- **Inventory Table** — stock levels (low stock highlighted in red)
- **Exchange Rates** — live USD → INR / EUR / GBP rates

---

## 🔍 Anomaly Detection Rules

| Rule | Condition | Severity |
|---|---|---|
| LOW_STOCK | Any inventory item below 20 units | WARNING |
| HIGH_PENDING_ORDERS | More than 40% of orders are pending | ALERT |
| EXCHANGE_RATE_ANOMALY | USD→INR outside range of 80–90 | INFO |

---

## 🔮 Future Improvements (v2)

- Add a 4th data source for richer cross-system correlation
- Replace fixed thresholds with ML-based anomaly detection
- Add a Streamlit dashboard for historical trend tracking
- Add retry/error-handling nodes for resilience against source downtime
- Log flagged anomalies to a separate Postgres table for audit trail

---

## 💼 Business Value Demonstrated

| Business Need | How This Project Covers It |
|---|---|
| Manual daily reporting | Replaced with automated scheduled pipeline |
| Data siloed across systems | Unified via n8n into single normalized view |
| Reactive issue discovery | Proactive anomaly flags sent before stakeholders notice |
| Technical reports hard to read | AI-generated plain-English summary for non-technical readers |

---

## 👤 Author

Built by Anish Nakhale as a portfolio project for Business Process Automation / AI Workflow Engineer roles.
