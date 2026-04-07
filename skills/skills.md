# Skills Registry

## Skills Matrix

| # | Skill | Agent(s) | Model |
|---|-------|----------|-------|
| 1 | Architecture Design | architect, code-architect | o3, gpt-4.1 |
| 2 | Implementation Planning | planner | o3 |
| 3 | Code Review (General) | code-reviewer | gpt-4.1 |
| 4 | TypeScript Review | typescript-reviewer | gpt-4.1 |
| 5 | Python Review | python-reviewer | gpt-4.1 |
| 6 | Security Audit | security-reviewer | gpt-4.1 |
| 7 | Performance Optimization | performance-optimizer | gpt-4.1 |
| 8 | Build Error Resolution | build-error-resolver | gpt-4.1 |
| 9 | E2E Testing | e2e-runner | gpt-4.1 |
| 10 | Codebase Exploration | code-explorer | gpt-4.1 |
| 11 | Code Simplification | code-simplifier | gpt-4.1 |
| 12 | Refactoring & Cleanup | refactor-cleaner | gpt-4.1 |
| 13 | Comment Analysis | comment-analyzer | gpt-4.1 |
| 14 | Silent Failure Hunting | silent-failure-hunter | gpt-4.1 |
| 15 | Documentation & Codemaps | doc-updater | gpt-4.1-mini |
| 16 | SEO Audit | seo-specialist | gpt-4.1 |
| 17 | GAN Planning | gan-planner | o3 |
| 18 | GAN Generation | gan-generator | o3 |
| 19 | GAN Evaluation | gan-evaluator | o3 |
| 20 | Eval Architecture | eval-architect | o3 |

## Agent Routing

| Task | Agent | Model |
|------|-------|-------|
| Design a new system | architect | o3 |
| Plan feature implementation | planner | o3 |
| Design from existing patterns | code-architect | gpt-4.1 |
| Understand existing code | code-explorer | gpt-4.1 |
| Review code (general) | code-reviewer | gpt-4.1 |
| Review TypeScript/JavaScript | typescript-reviewer | gpt-4.1 |
| Review Python | python-reviewer | gpt-4.1 |
| Find security vulnerabilities | security-reviewer | gpt-4.1 |
| Optimize performance | performance-optimizer | gpt-4.1 |
| Fix build/type errors | build-error-resolver | gpt-4.1 |
| Write/run E2E tests | e2e-runner | gpt-4.1 |
| Simplify complex code | code-simplifier | gpt-4.1 |
| Remove dead code | refactor-cleaner | gpt-4.1 |
| Audit comments | comment-analyzer | gpt-4.1 |
| Find silent failures | silent-failure-hunter | gpt-4.1 |
| Update docs/codemaps | doc-updater | gpt-4.1-mini |
| SEO audit | seo-specialist | gpt-4.1 |
| GAN: spec from prompt | gan-planner | o3 |
| GAN: build app | gan-generator | o3 |
| GAN: test and score | gan-evaluator | o3 |
| Design LLM evaluation pipeline | eval-architect | o3 |

## Cost Optimization

| Tier | Model | Use For |
|------|-------|---------|
| Low | gpt-4.1-mini | Docs, codemaps, simple updates |
| Balanced | gpt-4.1 | Reviews, analysis, testing, optimization |
| High | o3 | Architecture, planning, GAN, creative judgment |

Default: gpt-4.1. o3 only for deep reasoning/creative tasks. gpt-4.1-mini for deterministic work.

## Shared Patterns

Cross-cutting rules referenced by multiple agents:
- `patterns/coding-standards.md` — file/function/naming rules
- `patterns/security-rules.md` — OWASP, secrets, input validation
- `patterns/error-handling.md` — catch patterns, propagation, anti-patterns
