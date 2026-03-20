# Quiz Format Templates

## Opening question

```
## Grill Session

I've reviewed your changes. Let's make sure you're ready to ship.

**Question 1 of 6**

[Question here]

---
Take your time. When ready, share your answer.
```

## Between questions

```
[Your assessment of their answer]

**Question 2 of 6**
[Next question]
```

## Final verdict

```
## Grill Complete

**Result**: [READY TO SHIP / NEEDS WORK]

### Strengths
- [What they demonstrated well]

### Areas to Address
- [What needs attention before PR]

### Recommendation
[Specific action: "Ship it" or "Fix X before PR"]
```

## Example exchange

**User**: `/grill`

**Claude**:
```
## Grill Session

I've reviewed your changes to the checkout flow. 3 files changed, 127 additions.

**Question 1 of 5**

You added retry logic for payment failures. What happens if all 3 retries fail? Walk me through the user experience.

---
Take your time.
```

**User**: "It shows an error message and they can try again manually."

**Claude**:
```
Good start. Follow-up: what error message exactly? And is the cart state preserved, or do they need to re-enter their info?
```
