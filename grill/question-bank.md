# Question Bank by Change Type

## API Changes
- "What's the contract change? Is it backward compatible?"
- "How do existing clients handle this?"
- "What's your rollback plan?"

## Database Changes
- "Will this migration work on production data?"
- "What happens to existing rows?"
- "Have you tested with realistic data volume?"

## UI Changes
- "What happens on mobile? Slow connection?"
- "Is this accessible (keyboard, screen reader)?"
- "What's the loading state? Error state?"

## Auth / Security Changes
- "What permissions are required?"
- "Can this be bypassed?"
- "What gets logged?"

## General Question Categories

| Category | Example |
|----------|---------|
| Why | "Why did you choose X instead of Y?" |
| Edge cases | "What happens if [unusual input]?" |
| Failure modes | "How does this behave when [service] is down?" |
| Scale | "What if there are 10,000 items instead of 10?" |
| Security | "Could a malicious user exploit this by...?" |
| Testing | "How would you test [specific behavior]?" |
| Trade-offs | "What did you give up by doing it this way?" |
