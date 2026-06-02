# Changelog

All notable changes to this project will be documented in this file.

The format is based on [Keep a Changelog](https://keepachangelog.com/en/1.1.0/),
and this project adheres to [Semantic Versioning](https://semver.org/spec/v2.0.0.html).

## [Unreleased]

### Changed

- `var.subscriptions[*].subscription_id` is now required (was optional). Used as the Terraform for_each key to prevent silent collisions when multiple subscriptions share a display name.

## [0.1.0] - 2026-06-02

### Added

- Initial APIM service resource with identity, virtual network, and SKU configuration.
- Named values, certificates, and backends (root scope).
- Products with group, policy, and tag links.
- Groups, users, and root-scope subscriptions.
- APIM-scoped tags.
- Email templates and notification recipient (email and user) wiring.
- Redis cache associations.
- Identity providers: Azure AD, Azure AD B2C, Google, Facebook, Microsoft, Twitter.
- OpenID Connect identity providers.
- Global service policy and service-level diagnostics.
- Loggers (Application Insights and Event Hub variants).
- Custom domains across gateway, developer portal, management, portal, and SCM endpoints.
