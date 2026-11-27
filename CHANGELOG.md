# Changelog

## 0.1.0

- Initial Hex release. Includes 124 operations in 17 resource modules from
  OpenAPI 2.1.8 plus the documented Get API Usage endpoint.
- Req transport with bounded retries for read requests, structured errors,
  rate-limit headers, configurable User-Agent, and raw invoice XML responses.
- OAuth Authorization Code and Device Code flows, refresh helpers, and catalog
  of official scopes.
- Optional supervised OAuth renewal with application storage callbacks,
  shared results for concurrent callers, and recovery from failed saves.
- Lazy pagination, composable filters, streamed multipart uploads, and
  live plan quotas.
- ES256 JWT verification for CloudEvents webhooks.
- Typed and documented public API with English guides and an endpoint catalog.
- Offline OpenAPI contract tests for every operation and regression tests for
  26 upstream examples that disagree with their schemas.
- GitHub Actions checks on Elixir 1.19 / OTP 28 and Elixir 1.20 / OTP 29 for
  coverage, Credo, Dialyzer, ExDoc, and isolated production packaging.
