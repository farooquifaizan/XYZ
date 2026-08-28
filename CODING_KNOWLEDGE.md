# Coding Knowledge

## Write Clear Code

- Prefer small functions with one responsibility.
- Use names that explain intent instead of comments that explain mechanics.
- Keep related code together and remove duplication when it improves clarity.
- Handle invalid input at system boundaries.
- Make side effects obvious and isolate them from pure logic when possible.

## Debugging Workflow

1. Reproduce the problem with the smallest reliable example.
2. Read the complete error message and identify the failing layer.
3. Add a focused log, assertion, or test to verify the hypothesis.
4. Fix the underlying cause rather than hiding the symptom.
5. Re-run the smallest relevant check, then run the broader test suite.

## Testing

- Test normal behavior, boundary values, empty input, and failure paths.
- Keep tests deterministic and independent of execution order.
- Prefer behavior-focused tests over tests coupled to implementation details.
- Use regression tests so fixed bugs do not return.

## Git Basics

```bash
git status
git add <file>
git commit -m "Describe the change"
git log --oneline
```

Make focused commits, review the diff before committing, and avoid committing secrets, generated files, or local configuration.

## Security Habits

- Validate and constrain untrusted input.
- Use parameterized database queries.
- Escape output for its destination, such as HTML, SQL, or a shell.
- Store secrets in environment variables or a secret manager.
- Apply least privilege to users, services, and API tokens.
- Keep dependencies updated and review changes that affect authentication or authorization.

## Performance

Measure before optimizing. Start with the simplest correct implementation, profile real workloads, and optimize the actual bottleneck. Choose data structures based on the operations the program performs most often.

## Code Review Checklist

- Does the change solve the intended problem?
- Are error cases handled?
- Is the public behavior backward compatible?
- Are tests included or updated?
- Is the change easy for another developer to understand?
- Does the diff contain unrelated changes?
