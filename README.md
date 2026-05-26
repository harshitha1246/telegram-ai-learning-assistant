# Telegram AI Learning Assistant

This submission packages the minimum required files to run a personalized OpenClaw Telegram assistant that onboards a user, stores their learning profile, and sends a nightly tech brief.

## What is included

- `skills/user-onboarding/SKILL.md` for the first-run interview flow.
- `skills/daily-quiz/SKILL.md` for the nightly brief generator.
- `Dockerfile` and `docker-compose.yml` for containerized setup.
- `.env.example` for safe environment variable documentation.

## Setup

1. Install Docker and Docker Compose.
2. Copy `.env.example` to `.env` and fill in your Telegram bot token.
3. Build and start the stack:

```bash
docker compose up --build
```

4. OpenClaw should run inside the `openclaw` service and connect to Telegram through the configured bot token.
5. Pull the model into the Ollama container if needed:

```bash
docker compose exec ollama ollama pull llama3:8b
```

## OpenClaw configuration snippet

Use this as the core `openclaw.json` configuration. It keeps secrets out of the file by reading the Telegram token from the environment.

```json
{
  "model": {
    "provider": "ollama",
    "model": "llama3:8b",
    "baseUrl": "http://ollama:11434"
  },
  "plugins": {
    "entries": {
      "telegram": {
        "enabled": true,
        "package": "@openclaw/plugin-telegram",
        "config": {
          "botToken": "${env.TELEGRAM_BOT_TOKEN}"
        }
      }
    }
  },
  "skills": {
    "entries": {
      "user-onboarding": "skills/user-onboarding/SKILL.md",
      "daily-quiz": "skills/daily-quiz/SKILL.md"
    }
  }
}
```

## Onboarding trigger

This project uses a Standing Order for new-user onboarding.

Rationale: the onboarding check is deterministic and based on the absence of a stored profile, so a Standing Order is simpler and more reliable than a webhook-only approach.

```bash
openclaw standing-orders add \
  --name "trigger-user-onboarding" \
  --if "memory.user_profile_{{user.id}} does not exist" \
  --run-skill "user-onboarding"
```

## Nightly brief automation

Create a cron job per user after onboarding, using the timezone saved in their profile.

```bash
openclaw cron add \
  --name "nightly-tech-brief" \
  --cron "0 21 * * *" \
  --tz "{{user.timezone}}" \
  --session isolated \
  --message "Run the daily-quiz skill for the user. Use their stored preferences to generate and send the daily brief on Telegram." \
  --announce \
  --channel telegram
```

## Run flow

- Start the containers.
- Chat with the bot on Telegram to trigger onboarding.
- Confirm the profile is stored in persistent memory.
- Let the nightly cron job send the daily brief at 9 PM local time.

## Files to submit

- `README.md`
- `Dockerfile`
- `docker-compose.yml`
- `.env.example`
- `skills/user-onboarding/SKILL.md`
- `skills/daily-quiz/SKILL.md`
