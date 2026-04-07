# Skills Registry

## Skills Matrix

| # | Skill | Agent(s) | Model |
|---|-------|----------|-------|
| 1 | Architecture Design | architect, code-architect | gpt-5.4, gpt-5.3-codex |
| 2 | Implementation Planning | planner | gpt-5.4 |
| 3 | Code Review (General) | code-reviewer | gpt-5.3-codex |
| 4 | TypeScript Review | typescript-reviewer | gpt-5.3-codex |
| 5 | Python Review | python-reviewer | gpt-5.3-codex |
| 6 | Security Audit | security-reviewer | gpt-5.3-codex |
| 7 | Performance Optimization | performance-optimizer | gpt-5.3-codex |
| 8 | Build Error Resolution | build-error-resolver | gpt-5.3-codex |
| 9 | E2E Testing | e2e-runner | gpt-5.3-codex |
| 10 | Codebase Exploration | code-explorer | gpt-5.3-codex |
| 11 | Code Simplification | code-simplifier | gpt-5.3-codex |
| 12 | Refactoring & Cleanup | refactor-cleaner | gpt-5.3-codex |
| 13 | Comment Analysis | comment-analyzer | gpt-5.3-codex |
| 14 | Silent Failure Hunting | silent-failure-hunter | gpt-5.3-codex |
| 15 | Documentation & Codemaps | doc-updater | gpt-5.4-mini |
| 16 | SEO Audit | seo-specialist | gpt-5.3-codex |
| 17 | GAN Planning | gan-planner | gpt-5.4 |
| 18 | GAN Generation | gan-generator | gpt-5.4 |
| 19 | GAN Evaluation | gan-evaluator | gpt-5.4 |
| 20 | Eval Architecture | eval-architect | gpt-5.4 |

## Agent Routing

| Task | Agent | Model |
|------|-------|-------|
| Design a new system | architect | gpt-5.4 |
| Plan feature implementation | planner | gpt-5.4 |
| Design from existing patterns | code-architect | gpt-5.3-codex |
| Understand existing code | code-explorer | gpt-5.3-codex |
| Review code (general) | code-reviewer | gpt-5.3-codex |
| Review TypeScript/JavaScript | typescript-reviewer | gpt-5.3-codex |
| Review Python | python-reviewer | gpt-5.3-codex |
| Find security vulnerabilities | security-reviewer | gpt-5.3-codex |
| Optimize performance | performance-optimizer | gpt-5.3-codex |
| Fix build/type errors | build-error-resolver | gpt-5.3-codex |
| Write/run E2E tests | e2e-runner | gpt-5.3-codex |
| Simplify complex code | code-simplifier | gpt-5.3-codex |
| Remove dead code | refactor-cleaner | gpt-5.3-codex |
| Audit comments | comment-analyzer | gpt-5.3-codex |
| Find silent failures | silent-failure-hunter | gpt-5.3-codex |
| Update docs/codemaps | doc-updater | gpt-5.4-mini |
| SEO audit | seo-specialist | gpt-5.3-codex |
| GAN: spec from prompt | gan-planner | gpt-5.4 |
| GAN: build app | gan-generator | gpt-5.4 |
| GAN: test and score | gan-evaluator | gpt-5.4 |
| Design LLM evaluation pipeline | eval-architect | gpt-5.4 |

## Cost Optimization

| Tier | Model | Use For |
|------|-------|---------|
| Low | gpt-5.4-mini | Docs, codemaps, simple updates |
| Balanced | gpt-5.3-codex | Reviews, analysis, testing, optimization |
| High | gpt-5.4 | Architecture, planning, GAN, creative judgment |

Default: gpt-5.3-codex. gpt-5.4 only for deep reasoning/creative tasks. gpt-5.4-mini for deterministic work.

## Shared Patterns

Cross-cutting rules referenced by multiple agents:
- `patterns/coding-standards.md` — file/function/naming rules
- `patterns/security-rules.md` — OWASP, secrets, input validation
- `patterns/error-handling.md` — catch patterns, propagation, anti-patterns
