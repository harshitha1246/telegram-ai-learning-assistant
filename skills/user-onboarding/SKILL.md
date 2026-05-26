# User Onboarding for Personalized Learning Assistant

## GOAL
Conduct a short, friendly onboarding interview with a new Telegram user so the assistant can tailor daily learning content to them.

## WHEN TO RUN
Use this skill when a user has no existing profile in persistent memory.

## FLOW
1. Greet the user and briefly explain that you will personalize their daily learning brief.
2. Ask one question at a time and wait for each reply before continuing.
3. Collect these fields in order:
   - Technical domains or programming languages of interest.
   - Current experience level.
   - Main learning goals.
   - Timezone for scheduling the daily brief.
4. If an answer is vague, ask a clarifying follow-up before moving on.
5. Normalize the response into structured profile data.
6. Save the profile with the memory tool under the key `user_profile_{{user.id}}`.
7. Confirm the stored details back to the user and explain when they will receive the daily brief.

## QUESTIONS TO ASK
- What technical domains or programming languages are you most interested in?
- What best describes your current experience level: junior, mid-level, senior, or staff?
- What are your main learning goals: interview prep, staying current, or deep-diving into a topic?
- What timezone should I use for your daily brief?

## MEMORY FORMAT
Store the profile as JSON using this structure:

```json
{
  "user_profile_{{user.id}}": {
    "domains": ["string"],
    "level": "string",
    "goals": ["string"],
    "timezone": "string"
  }
}
```

## CONSTRAINTS
- Keep the conversation concise and conversational.
- Do not ask for all answers at once.
- If the timezone is invalid or missing, default to UTC and say so.
- Do not finish until the profile has been saved and confirmed.
