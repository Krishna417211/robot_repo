# procap-robot-demo

A small Robot Framework UI automation suite for a fictional storefront, used as a sample
repository for **Automation Quality Governance** in ProCap.

It is written to be *deliberately mixed* in quality: the search suite follows the target
patterns, while the login and checkout suites carry the anti-patterns the governance rule
catalog is meant to catch. Scanning it should produce a mid-range health score with findings
spread across the syntactic, semantic, and CI layers — not a clean bill of health, and not a
wall of red.

## Layout

| Path | Purpose |
| --- | --- |
| `tests/login_tests.robot` | Authentication journeys. Hard waits, XPath selectors, one test with no assertion, one tautological assertion. |
| `tests/checkout_tests.robot` | Checkout journeys. One long monolithic end-to-end test, hardcoded production URLs. |
| `tests/search_tests.robot` | Search and filtering. The "good" suite — stable test IDs, explicit condition waits, real outcome assertions. |
| `tests/shared_state.py` | Custom keyword library. Holds module-level state across tests. |
| `resources/common.robot` | Browser lifecycle and environment configuration. |
| `resources/login_keywords.robot` | UI login keywords reused across suites. |
| `ci_history.json` | 30-day CI signal per test — flake rate, retries, failure rate, average duration. |

## Running locally

```bash
pip install -r requirements.txt
robot --outputdir results tests/
```

The suites point at `${BASE_URL}` (default `https://staging.internal.test`) and expect a
storefront to be reachable there. They are intended as *analysis input* rather than a suite
you actually execute — nothing here needs a live target for the governance scan to work.

## Known quality issues

These are intentional. They are the reason the repo exists.

- **Hard waits** — `Sleep` calls instead of waiting on a condition.
- **Brittle XPath** — positional and text-matching selectors that break on markup changes.
- **Hardcoded production URLs** — `shop.example.com` / `www.example.com` in automation code.
- **Missing assertion** — `Login Page Renders` navigates and clicks but proves nothing.
- **Weak assertion** — `Should Be True  ${TRUE}` always passes.
- **Long test body** — the full checkout journey is one ~67-line test.
- **Repeated UI login** — login is driven through the UI in several places instead of once.
- **Shared mutable state** — module-level variables in `shared_state.py` leak across tests.
- **Duplicate flows** — several login tests exercise a near-identical action sequence.
- **CI signal** — the checkout and legacy tests are flaky, slow, and retried.
# robot_repo
