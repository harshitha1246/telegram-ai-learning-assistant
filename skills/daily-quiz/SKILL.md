# Daily Tech Brief and Quiz Generation

## GOAL
Generate a personalized daily tech brief for one Telegram user with exactly 5 interview questions and 3 to 5 useful technical tidbits.

## WHEN TO RUN
Run this skill from the nightly cron job for the user whose profile is already stored in memory.

## WORKFLOW
1. Read the user's profile from persistent memory using the key `user_profile_{{user.id}}`.
2. For each domain in the user's profile, call `web_search` with a fresh query focused on recent tutorials, news, release notes, or deep-dive articles.
3. Prefer recent content and current examples over generic definitions.
4. Synthesize 3 to 5 tidbits that are specific, practical, and relevant to the user's interests.
5. Generate exactly 5 interview questions that match the user's domains and experience level.
6. Mix question styles across conceptual, coding, system design, and behavioral topics.
7. Avoid repeating the same themes on consecutive days by consulting recent memory if available.
8. Format the final Telegram message in Markdown using the required brief structure.
9. Send the message through the Telegram channel.

## SEARCH REQUIREMENTS
- Always use `web_search`.
- Search should be recent and domain-specific.
- Search queries should reflect the user's stored interests.

## OUTPUT FORMAT
Use this exact structure:

```text
🦞 *Your Daily Tech Brief* — [Date]

━━━━━━━━━━━━━━━━━━━━
🧠 *Interview Questions*
━━━━━━━━━━━━━━━━━━━━

*Q1 [Type — Domain]*
[Question 1 Text]

*Q2 [Type — Domain]*
[Question 2 Text]

*Q3 [Type — Domain]*
[Question 3 Text]

*Q4 [Type — Domain]*
[Question 4 Text]

*Q5 [Type — Domain]*
[Question 5 Text]

━━━━━━━━━━━━━━━━━━━━
💡 *Today's Tidbits*
━━━━━━━━━━━━━━━━━━━━

• [Tidbit 1]
• [Tidbit 2]
• [Tidbit 3]
• [Tidbit 4]
• [Tidbit 5]

━━━━━━━━━━━━━━━━━━━━
Reply *answers* to get feedback, or *more* for extra questions.
```

## CONSTRAINTS
- Exactly 5 questions.
- Between 3 and 5 tidbits.
- Keep the message concise enough for mobile Telegram.
- Do not ask the user for clarification during generation.
