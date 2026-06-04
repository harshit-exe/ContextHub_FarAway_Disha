# ContextHub — Agentic Customer Intelligence Platform

> **FAR AWAY 2026 · India's Biggest International Hackathon**  
> **Track: Agentic & Autonomous Systems**

<div align="center">

```
  ██████╗ ██████╗ ███╗   ██╗████████╗███████╗██╗  ██╗████████╗██╗  ██╗██╗   ██╗██████╗ 
 ██╔════╝██╔═══██╗████╗  ██║╚══██╔══╝██╔════╝╚██╗██╔╝╚══██╔══╝██║  ██║██║   ██║██╔══██╗
 ██║     ██║   ██║██╔██╗ ██║   ██║   █████╗   ╚███╔╝    ██║   ███████║██║   ██║██████╔╝
 ██║     ██║   ██║██║╚██╗██║   ██║   ██╔══╝   ██╔██╗    ██║   ██╔══██║██║   ██║██╔══██╗
 ╚██████╗╚██████╔╝██║ ╚████║   ██║   ███████╗██╔╝ ██╗   ██║   ██║  ██║╚██████╔╝██████╔╝
  ╚═════╝ ╚═════╝ ╚═╝  ╚═══╝   ╚═╝   ╚══════╝╚═╝  ╚═╝   ╚═╝   ╚═╝  ╚═╝ ╚═════╝ ╚═════╝
```

**An autonomous AI agent that gives every startup enterprise-grade customer intelligence at 1/10th the cost.**

[![Node.js](https://img.shields.io/badge/Node.js-20+-339933?style=for-the-badge&logo=node.js&logoColor=white)](https://nodejs.org)
[![Next.js](https://img.shields.io/badge/Next.js-14-000000?style=for-the-badge&logo=next.js&logoColor=white)](https://nextjs.org)
[![MongoDB](https://img.shields.io/badge/MongoDB-7.0-47A248?style=for-the-badge&logo=mongodb&logoColor=white)](https://mongodb.com)
[![ElevenLabs](https://img.shields.io/badge/ElevenLabs-AI_Voice-FF6B35?style=for-the-badge)](https://elevenlabs.io)
[![Groq](https://img.shields.io/badge/Groq-LLM_Inference-F55036?style=for-the-badge)](https://groq.com)
[![Twilio](https://img.shields.io/badge/Twilio-Voice_API-F22F46?style=for-the-badge&logo=twilio&logoColor=white)](https://twilio.com)

</div>

---

## The Problem We're Solving

Early-stage startups lose customers every day because they can't afford proper support infrastructure. A BPO costs ₹50,000–2 lakh/month — way out of reach for a 10-person team. The result:

- Agents start every call with **zero context** about the customer
- Customers repeat themselves **every single time** they call
- No real-time assistance — agents are on their own during live calls
- Critical information (promises made, complaints, preferences) **evaporates** after every conversation

**ContextHub is an autonomous AI agent layer** that plugs directly into phone calls and does the cognitive work for your support team — capturing context, surfacing history, and co-piloting every conversation in real time.

---

## What Makes This Agentic

This is not just a dashboard. ContextHub runs **three independent AI agents** that coordinate without human intervention:

| Agent | Role | Autonomy |
|---|---|---|
| **Stella (Voice AI)** | Answers calls, handles Tier-1 queries end-to-end using ElevenLabs Conversational AI | Fully autonomous — routes or resolves without human |
| **Context Agent** | Listens to every call, transcribes speech via Groq Whisper, extracts entities, updates customer profile in real time | Runs continuously during every call |
| **Co-Pilot Agent** | Analyzes conversation context every 3 seconds, generates response suggestions, detects escalation triggers, recommends next actions | Proactive — pushes suggestions without being asked |

When a call comes in, the system:
1. **Automatically** identifies the caller and loads their full history
2. **Autonomously** decides whether Stella can handle it or escalates to a human
3. **Continuously** transcribes, analyzes sentiment, and surfaces AI suggestions
4. **Automatically** generates a call summary, updates the customer profile, and schedules follow-ups — all without a single manual input

---

## Architecture

```
┌──────────────────────────────────────────────────────────────────────────┐
│                        INCOMING CALL (Twilio)                            │
└──────────────────────────────┬───────────────────────────────────────────┘
                               │
                    ┌──────────▼──────────┐
                    │   Stella Voice AI   │  ←── ElevenLabs Conversational AI
                    │  (Autonomous Agent) │       Full duplex WebSocket
                    └──────────┬──────────┘
                               │  Escalate if needed
                    ┌──────────▼──────────┐
                    │  Agent Dashboard    │  ←── Next.js 14, Socket.IO real-time
                    │  (Human Co-Pilot)   │
                    └──────────┬──────────┘
                               │
              ┌────────────────┼────────────────┐
              │                │                │
   ┌──────────▼─────┐ ┌────────▼──────┐ ┌──────▼────────────┐
   │  Context Agent │ │  Co-Pilot AI  │ │  Post-Call Agent  │
   │  (Groq Whisper │ │  (Groq LLM)   │ │  (Auto summary,   │
   │   + MongoDB)   │ │  Suggestions  │ │   follow-ups)     │
   └────────────────┘ └───────────────┘ └───────────────────┘
              │                │                │
   ┌──────────▼────────────────▼────────────────▼──────────────┐
   │                    MongoDB + Redis                         │
   │     Customer Profiles · Conversation History · AI Cache   │
   └────────────────────────────────────────────────────────────┘
```

---

## Key Features

### Real-Time Agent Command Center
A single-screen, no-scroll dashboard (100vh) that shows everything an agent needs during a live call:
- **Customer intelligence card** — name, status, VIP flags, total call history, last interaction summary
- **Live transcription panel** — real-time speech-to-text with speaker identification and audio waveform
- **AI Co-Pilot panel** — context-aware response suggestions, recommended actions, sentiment alerts
- **Interaction timeline** — full history across phone, email, chat — filterable, expandable

### Stella — Autonomous Voice AI
An ElevenLabs-powered voice agent that handles calls end-to-end:
- Natural, human-sounding voice with sub-300ms latency
- Handles Tier-1 queries (order status, FAQs, booking confirmations) without human involvement
- Knows when to escalate — passes full context to the human agent seamlessly
- Customizable per store/business with configurable keypoints and persona

### Automatic Context Capture
The Context Agent extracts and structures data from every conversation automatically:
- Customer preferences, location, communication style
- Promises made (callback dates, refund timelines, discounts offered)
- Products/services discussed, complaints, feature requests
- Competitor mentions and pricing objections (business intelligence)

### Post-Call Automation
Zero manual work after every call:
- Call summary generated in <5 seconds
- Customer profile updated automatically
- Unresolved issues auto-ticketed
- Follow-up WhatsApp/email scheduled if promised
- Sentiment trend stored for analytics

---

## Tech Stack

| Layer | Technology | Why |
|---|---|---|
| Frontend | Next.js 14 + Tailwind CSS + shadcn/ui | Fast, responsive, real-time capable |
| Real-time | Socket.IO (bidirectional WebSocket) | Live transcription, push suggestions |
| Backend | Node.js + Express.js | Lightweight, async-friendly |
| Database | MongoDB 7.0 | Flexible schema for customer profiles |
| Cache | Redis | Session data, live call queue |
| Voice AI | ElevenLabs Conversational AI | Most natural autonomous voice agent |
| STT | Groq Whisper Large V3 | Fastest speech-to-text (<2s latency) |
| LLM | Groq Llama 3 70B | Real-time inference for suggestions |
| Telephony | Twilio Programmable Voice | Industry-standard voice infrastructure |
| Audio Viz | Three.js + WebGL | 3D audio visualizer for Stella |

---

## Project Structure

```
contexthub/
├── backend/                    # Node.js + Express API server
│   ├── config/
│   │   └── database.js         # MongoDB connection
│   ├── controllers/            # Business logic layer
│   │   ├── ai.controller.js    # Groq AI integration
│   │   ├── call.controller.js  # Twilio call handling
│   │   ├── customer.controller.js
│   │   ├── dashboard.controller.js
│   │   └── store.controller.js
│   ├── models/                 # MongoDB schemas
│   │   ├── Agent.js
│   │   ├── Conversation.js
│   │   ├── Customer.js
│   │   └── Store.js
│   ├── routes/                 # API route definitions
│   ├── websocket/              # Real-time handlers
│   │   ├── ai-voice.handler.js       # ElevenLabs voice stream
│   │   ├── dashboard.socket.js       # Agent dashboard events
│   │   ├── elevenlabs-bridge.handler.js  # Twilio ↔ ElevenLabs bridge
│   │   └── media-stream.handler.js   # Real-time audio transcription
│   ├── scripts/
│   │   └── update_stella_keypoints.js  # Configure Stella's knowledge
│   ├── .env.example
│   └── server.js               # Entry point
├── frontend/                   # Next.js 14 app
│   ├── src/
│   │   ├── app/                # App router pages
│   │   ├── components/         # UI components
│   │   └── lib/                # Utilities, Socket.IO client
│   └── package.json
├── aetheris-audio-visualizer/  # 3D audio viz for Stella
│   ├── components/
│   │   ├── DeformingGlobe.tsx      # WebGL audio-reactive sphere
│   │   ├── VisualizerScene.tsx     # Three.js scene
│   │   ├── TranscriptionLogs.tsx   # Live transcript overlay
│   │   └── Overlay.tsx             # UI chrome
│   └── App.tsx
├── elevenlabs_tools.json       # Stella's tool definitions
├── elevenlabs_store_tool.json  # Store-specific tool config
├── store_webhook_config.json   # Webhook routing config
├── system_prompt.txt           # Stella's base persona + instructions
└── PRD.md                      # Full product requirements
```

---

## Setup Instructions

### Prerequisites
- Node.js 20+
- MongoDB Atlas account (free tier works)
- Twilio account with a phone number
- Groq API key (free tier: 14,400 req/day)
- ElevenLabs account (for Stella voice AI)

### 1. Clone and install

```bash
git clone https://github.com/FarAway_Disha/contexthub.git
cd contexthub

# Install backend dependencies
cd backend && npm install

# Install frontend dependencies
cd ../frontend && npm install
```

### 2. Configure environment

```bash
cd backend
cp .env.example .env
```

Edit `.env` with your credentials:

```env
NODE_ENV=development
PORT=5000
JWT_SECRET=<generate a strong secret>

MONGODB_URI=mongodb+srv://<user>:<password>@cluster.mongodb.net/contexthub

TWILIO_ACCOUNT_SID=AC...
TWILIO_AUTH_TOKEN=...
TWILIO_PHONE_NUMBER=+91...

GROQ_API_KEY=gsk_...

ELEVENLABS_API_KEY=...

FRONTEND_URL=http://localhost:3000
```

### 3. Run locally

```bash
# Terminal 1 — Backend
cd backend && npm run dev

# Terminal 2 — Frontend  
cd frontend && npm run dev

# Terminal 3 — Audio Visualizer (optional)
cd aetheris-audio-visualizer && npm run dev
```

### 4. Expose backend for Twilio webhooks

```bash
ngrok http 5000
# Copy the HTTPS URL and set it as your Twilio webhook:
# Voice URL: https://<ngrok-url>/api/twilio/voice
```

### 5. Configure Stella

```bash
cd backend
node scripts/update_stella_keypoints.js
```

The dashboard will be live at `http://localhost:3000`.

---

## How the Demo Works

1. **Call the Twilio number** → Stella answers autonomously
2. **Ask a Tier-1 question** → Stella resolves it without any human
3. **Ask something complex** → Stella escalates; the agent dashboard shows the incoming call with full customer context pre-loaded
4. **Watch the agent dashboard** → Live transcription, AI suggestions, sentiment indicator all update in real time
5. **End the call** → Auto-generated summary appears, customer profile updated, follow-up scheduled

---

## Judging Criteria Alignment

| Criterion | How ContextHub addresses it |
|---|---|
| **Innovation & Novelty** | Three coordinated AI agents (voice, context, co-pilot) operating autonomously — not just an AI wrapper on a form |
| **Real-World Impact** | Directly addresses the ₹50K+/month BPO cost barrier that blocks early-stage startups from quality support |
| **Technical Complexity** | Real-time bidirectional audio streaming, sub-2s STT latency, multi-agent coordination, WebSocket-based live updates |
| **Execution & Completeness** | Fully functional end-to-end: call comes in → Stella handles or escalates → dashboard live → summary auto-generated |
| **Agentic Autonomy** | Stella can complete entire customer interactions without human involvement; Co-Pilot pushes actions proactively |

---

## Team

**Team FarAway_Disha** — FAR AWAY 2026 Hackathon

---

## License

Built for FAR AWAY 2026 — India's Biggest International Hackathon.  
Domain: Agentic & Autonomous Systems.
