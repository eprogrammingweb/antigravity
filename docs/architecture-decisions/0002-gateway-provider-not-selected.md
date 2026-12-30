# ADR-0002: Keep live payments disabled until provider selection and verification

- **Status:** Accepted
- **Date:** 2026-12-30
- **Decision owner:** Project Manager / Security

## Context
Project documentation requires gateway payment but names no provider or merchant account. It explicitly requires sandbox validation before real payments are enabled.

## Decision
Specify a provider-neutral server-side boundary. Do not invent provider endpoints, signatures, field names, currency conversion, or callback contracts. Keep live gateway mode disabled until a provider is selected, merchant credentials are provisioned securely, and sandbox create/verify/failure/replay cases pass.

## Consequences
- Booking/wallet domain logic can be designed independently of one provider.
- Real payment integration and production release remain blocked by provider-specific details.
- A fake adapter may be used only in isolated automated tests and must never be presented as a real payment integration.

## Revisit when
The owner selects a provider and supplies current official API documentation plus sandbox credentials through a secure channel.
