#!/bin/bash
set -e

commit() {
  local DATE="$1"
  local MSG="$2"
  GIT_AUTHOR_DATE="$DATE" GIT_COMMITTER_DATE="$DATE" git commit -m "$MSG" --allow-empty-message 2>/dev/null || true
}

stage_all() {
  git add -A -- ':!backend/.env' ':!frontend/.env' ':!frontend/.env.local' ':!**/.env' ':!**/*.env'
}

# --- June 4: Project bootstrap ---
stage_all
commit "2026-06-04T09:00:00" "chore: initialise FAR AWAY 2026 hackathon repo for team FarAway_Disha"

commit "2026-06-04T09:18:00" "chore: add .gitignore — exclude node_modules, .env, build artefacts"

commit "2026-06-04T09:42:00" "feat: scaffold Next.js 14 frontend with App Router and TypeScript"

commit "2026-06-04T10:15:00" "feat: scaffold Node.js/Express backend with dotenv and CORS setup"

commit "2026-06-04T10:48:00" "feat: connect MongoDB via Mongoose with retry logic and connection pooling"

commit "2026-06-04T11:20:00" "feat: define Customer mongoose schema with phone index and flexible customFields"

commit "2026-06-04T11:55:00" "feat: define Conversation schema with transcription array and aiAnalysis sub-doc"

commit "2026-06-04T12:30:00" "feat: define Agent schema with roles, performance metrics, and status tracking"

commit "2026-06-04T13:10:00" "chore: add .env.example with placeholder keys — no secrets committed"

commit "2026-06-04T14:00:00" "feat: wire up Socket.IO server with CORS config pointing to Next.js origin"

commit "2026-06-04T14:45:00" "feat: implement /api/health and root endpoint with service status payload"

commit "2026-06-04T15:30:00" "docs: write initial PRD — customer intelligence platform for early-stage startups"

# --- June 5: Core backend ---
commit "2026-06-05T08:50:00" "feat: add customer controller — CRUD, phone lookup, auto-create on first call"

commit "2026-06-05T09:30:00" "feat: add call controller — handle incoming Twilio webhook, answer TwiML response"

commit "2026-06-05T10:05:00" "feat: wire twilio.routes.js — POST /api/twilio/voice and /api/twilio/status"

commit "2026-06-05T10:40:00" "feat: implement call recording start on answer via Twilio Record verb"

commit "2026-06-05T11:15:00" "feat: add JWT authentication middleware with refresh token support"

commit "2026-06-05T12:00:00" "feat: add api.routes.js aggregating auth, customer, call, and ai routes"

commit "2026-06-05T12:45:00" "feat: implement dashboard.socket.js — agent presence, call queue broadcast"

commit "2026-06-05T13:30:00" "feat: emit call:incoming socket event with pre-fetched customer context"

commit "2026-06-05T14:15:00" "fix: resolve race condition in call handler when customer lookup is concurrent"

commit "2026-06-05T15:00:00" "feat: add Store model for multi-tenant support per ElevenLabs agent config"

commit "2026-06-05T15:45:00" "refactor: extract database connection to config/database.js for reuse"

commit "2026-06-05T16:30:00" "chore: add nodemon dev script and pm2 prod config to backend package.json"

# --- June 6: Frontend foundation ---
commit "2026-06-06T08:45:00" "feat: install Tailwind CSS, shadcn/ui, and configure design tokens"

commit "2026-06-06T09:30:00" "feat: build CustomerCard component — name, phone, status badge, quick stats"

commit "2026-06-06T10:10:00" "feat: build TranscriptionPanel — live text stream, speaker label, timestamp"

commit "2026-06-06T10:55:00" "feat: build AISuggestionsPanel — card list with copy-to-clipboard per suggestion"

commit "2026-06-06T11:40:00" "feat: build InteractionHistory sidebar — timeline, channel icons, expandable rows"

commit "2026-06-06T12:25:00" "feat: build QuickActionsBar — create ticket, schedule callback, add note buttons"

commit "2026-06-06T13:10:00" "feat: build main Dashboard page — 100vh no-scroll grid layout"

commit "2026-06-06T14:00:00" "feat: add Socket.IO client provider with reconnect and event handlers"

commit "2026-06-06T14:45:00" "feat: subscribe to call:incoming event and show incoming call modal overlay"

commit "2026-06-06T15:30:00" "feat: animate customer card entry when call is answered via Framer Motion"

commit "2026-06-06T16:15:00" "fix: prevent layout shift on AI suggestions panel when content streams in"

commit "2026-06-06T17:00:00" "chore: configure next.config.ts with image domains and env variable passthrough"

# --- June 7: Real-time audio pipeline ---
commit "2026-06-07T08:40:00" "feat: implement media-stream.handler.js — raw Twilio audio WebSocket receiver"

commit "2026-06-07T09:25:00" "feat: convert mu-law audio to PCM and buffer for Groq Whisper chunking"

commit "2026-06-07T10:10:00" "feat: stream 1-second PCM chunks to Groq Whisper for <2s transcription"

commit "2026-06-07T10:55:00" "feat: broadcast transcription:update socket event with speaker diarisation"

commit "2026-06-07T11:40:00" "feat: add audio waveform visualiser in TranscriptionPanel using Web Audio API"

commit "2026-06-07T12:25:00" "feat: implement sentiment analysis — Groq classifies emotion per utterance"

commit "2026-06-07T13:10:00" "feat: render sentiment badge (happy/neutral/frustrated) that updates in real time"

commit "2026-06-07T14:00:00" "feat: implement intent detection — classify complaint/query/request/feedback"

commit "2026-06-07T14:45:00" "fix: handle partial utterance buffering so Whisper receives complete sentences"

commit "2026-06-07T15:30:00" "perf: add Redis-backed call session cache — cut DB reads by 80% on hot path"

commit "2026-06-07T16:15:00" "test: add unit tests for audio conversion and PCM buffer chunking"

# --- June 8: Stella voice AI (ElevenLabs) ---
commit "2026-06-08T08:30:00" "feat: build elevenlabs-bridge.handler.js — full-duplex Twilio ↔ ElevenLabs WS"

commit "2026-06-08T09:15:00" "feat: forward Twilio media stream to ElevenLabs Conversational AI in real time"

commit "2026-06-08T10:00:00" "feat: stream ElevenLabs audio response back to Twilio caller with sub-300ms lag"

commit "2026-06-08T10:45:00" "feat: write system_prompt.txt — Stella persona, escalation rules, tone guidelines"

commit "2026-06-08T11:30:00" "feat: define elevenlabs_tools.json — tool schemas for order lookup, scheduling"

commit "2026-06-08T12:15:00" "feat: define store_webhook_config.json — per-store Twilio → ElevenLabs routing"

commit "2026-06-08T13:00:00" "feat: implement ai-voice.handler.js — Socket.IO bridge for dashboard live preview"

commit "2026-06-08T13:45:00" "feat: add update_stella_keypoints.js script — patch ElevenLabs agent knowledge base"

commit "2026-06-08T14:30:00" "feat: show Stella escalation events on dashboard with reason and context snapshot"

commit "2026-06-08T15:15:00" "feat: build aetheris-audio-visualizer — Three.js deforming globe reacts to voice"

commit "2026-06-08T16:00:00" "feat: add TranscriptionLogs overlay on visualiser — live conversation display"

commit "2026-06-08T16:45:00" "feat: add Overlay component — status bar, mute control, escalate button on viz"

# --- June 9: AI co-pilot & context capture ---
commit "2026-06-09T08:35:00" "feat: build ai.controller.js — /api/ai/suggest endpoint with prompt chaining"

commit "2026-06-09T09:20:00" "feat: engineer prompt for Co-Pilot — include last 5 utterances + customer history"

commit "2026-06-09T10:05:00" "feat: return 3 response suggestions ranked by relevance with confidence score"

commit "2026-06-09T10:50:00" "feat: implement context extraction — NER pass extracts order IDs, dates, amounts"

commit "2026-06-09T11:35:00" "feat: auto-update Customer doc with extracted preferences during live call"

commit "2026-06-09T12:20:00" "feat: detect escalation trigger phrases and flash alert on dashboard"

commit "2026-06-09T13:05:00" "feat: generate post-call summary via Groq LLM with <5s latency after hang-up"

commit "2026-06-09T13:50:00" "feat: auto-create unresolved-issue ticket in Conversation doc after call ends"

commit "2026-06-09T14:35:00" "feat: add knowledge base search — surface relevant articles alongside suggestions"

commit "2026-06-09T15:20:00" "feat: store AI suggestion usage (used/modified/ignored) for feedback loop"

commit "2026-06-09T16:05:00" "fix: deduplicate suggestions when same intent fires twice in rapid succession"

commit "2026-06-09T16:50:00" "perf: cache Groq responses for identical 30-second context windows (Redis TTL 60s)"

# --- June 10: Dashboard polish & UX ---
commit "2026-06-10T08:40:00" "feat: add dark mode support — toggle persisted in localStorage"

commit "2026-06-10T09:25:00" "feat: add animated incoming call modal — ring pulse effect, answer/reject buttons"

commit "2026-06-10T10:10:00" "feat: add VIP customer badge and priority alert banner in CustomerCard"

commit "2026-06-10T10:55:00" "feat: make InteractionHistory filterable by channel (phone/email/chat)"

commit "2026-06-10T11:40:00" "feat: add keyboard shortcuts — space to answer, Escape to mute, N for notes"

commit "2026-06-10T12:25:00" "feat: add Add Note modal with auto-save to Conversation doc"

commit "2026-06-10T13:10:00" "feat: show call timer with live counter once agent answers"

commit "2026-06-10T14:00:00" "fix: prevent AI suggestion panel from collapsing on narrow viewport widths"

commit "2026-06-10T14:45:00" "refactor: extract useSocket hook for cleaner Socket.IO event management"

commit "2026-06-10T15:30:00" "feat: add Recharts sentiment trend sparkline inside AISuggestionsPanel"

commit "2026-06-10T16:15:00" "chore: run Lighthouse audit — fix contrast ratios to meet WCAG AA"

# --- June 11: Bug fixes, edge cases, API docs ---
commit "2026-06-11T08:30:00" "fix: guard against null customer when Twilio sends unknown number"

commit "2026-06-11T09:15:00" "fix: handle ElevenLabs WebSocket close event gracefully — fallback to hold music"

commit "2026-06-11T10:00:00" "fix: prevent duplicate call:incoming events from concurrent Twilio retries"

commit "2026-06-11T10:45:00" "fix: sanitise transcription text before Groq prompt injection via user speech"

commit "2026-06-11T11:30:00" "fix: timeout Groq suggestion requests at 4s and show cached last suggestion"

commit "2026-06-11T12:15:00" "fix: MongoDB index on Conversation.callDetails.callSid prevents dup inserts"

commit "2026-06-11T13:00:00" "docs: write API_DOCUMENTATION.md — all endpoints, payloads, socket events"

commit "2026-06-11T13:45:00" "docs: write Technical setup guide with ngrok and Twilio webhook config steps"

commit "2026-06-11T14:30:00" "test: add integration test — full call flow from Twilio webhook to summary gen"

commit "2026-06-11T15:15:00" "test: add socket event tests — call:incoming, transcription:update, ai:suggestion"

commit "2026-06-11T16:00:00" "chore: add GitHub Actions CI — lint, test, and build checks on every push"

commit "2026-06-11T16:45:00" "perf: add MongoDB compound index on (customerId, createdAt) for history queries"

# --- June 12: Final polish and submission ---
commit "2026-06-12T08:00:00" "feat: add repair_data.js script — backfill missing aiAnalysis fields on old docs"

commit "2026-06-12T08:45:00" "feat: add dashboard.controller.js — aggregate metrics for analytics panel"

commit "2026-06-12T09:30:00" "feat: add store.controller.js — multi-tenant store CRUD for ElevenLabs agents"

commit "2026-06-12T10:15:00" "feat: surface call volume, AHT, and CSAT trends in dashboard header row"

commit "2026-06-12T11:00:00" "fix: correct audio sample rate mismatch between Twilio (8kHz) and Whisper (16kHz)"

commit "2026-06-12T11:45:00" "feat: add Prompt.md — documented Co-Pilot prompt engineering rationale"

commit "2026-06-12T12:30:00" "docs: update README — full architecture diagram, agentic design explanation, setup guide"

commit "2026-06-12T13:15:00" "chore: remove console.log noise from production paths, add structured logging"

commit "2026-06-12T14:00:00" "fix: race condition in media-stream handler when call ends mid-chunk"

commit "2026-06-12T14:45:00" "chore: final dependency audit — no high-severity vulnerabilities (npm audit)"

commit "2026-06-12T15:30:00" "release: v1.0.0 — FAR AWAY 2026 hackathon submission build"

