# BEAUTIFUL — UI design system

**Status:** Design direction and constraints; visual audit pending source/assets inspection.

## 1. Design intent
Provide a premium, calm, trustworthy salon experience. Preserve established BEAUTIFUL branding and existing usable UI patterns where present; do not replace the identity before inspecting current logo, photography, typography, and colors.

## 2. Design inputs still required
- Archive inventory of page templates, CSS, JS, fonts, icons, and logos.
- Screenshots or browser review of desktop/mobile current customer booking and admin screens.
- Confirmed actor/role map and exact journeys.
- Confirmed locale, RTL, calendar, timezone, and currency-display rules.

## 3. Foundations (principles, not finalized token values)
- Typography: select fonts that support Persian glyphs when Persian UI is present and include suitable Latin fallback. Keep a clear hierarchy for page title, section title, body, labels, helper text, and tabular money/date values.
- Spacing: define a consistent compact scale, applied to form groups, cards, tables, dialogs, and responsive gutters.
- Color: define semantic tokens for primary action, secondary action, surface, elevated surface, text, muted text, border, success, warning, danger, and focus. Derive actual colors from brand assets and verify WCAG contrast.
- Shape/elevation: use restrained radii and subtle elevation; avoid ornamental gradients that reduce information hierarchy.
- Motion: short, purposeful state transitions; honor prefers-reduced-motion.
- Components: buttons, inputs, selects, date/time controls, badges, cards, tables, navigation, modal/dialog, toast/inline alert, empty state, loading skeleton/spinner, pagination, and confirmation pattern where evidenced.

Do not assign arbitrary hex values or install a UI library before the current CSS/brand has been inspected.

## 4. Navigation and screens to validate
Potential areas named in project docs include customer service/booking flow, customer wallet/transaction history, administration booking financials, deposit settings, specialist editing, and salon social settings. Validate actual route inventory before finalizing navigation or treating this as a complete screen list.

## 5. Interaction and state requirements
Every interactive control needs visible hover/focus/disabled states. Forms need inline validation and server-side error summaries. Booking and payment screens must clearly distinguish available, held, expired, pending, verified, failed, and refunded states using approved canonical enums. Wallet changes must show a trustworthy receipt/history entry. Destructive or financial adjustments require confirmation and actor permission.

## 6. Responsive and RTL behavior
- Mobile first for service discovery and appointment booking; avoid horizontal scrolling for core forms.
- Tables should use intentional responsive cards or controlled overflow, not clipped critical totals.
- In Persian RTL screens, reverse directional navigation while preserving correct rendering of phone numbers, Latin URLs, reference codes, dates, and monetary values using directional isolation.
- Do not infer Jalali/Gregorian calendar or timezone policy; confirm with owner/source.
- Test keyboard-only booking and dialogs, screen-reader labels, and focus return.

## 7. Accessibility
Use semantic headings/landmarks, visible keyboard focus, associated form labels, descriptive errors, non-color status indicators, sufficient contrast, sensible tab order, accessible dialogs, and live announcements for async payment/booking outcomes. Target WCAG 2.2 AA for changed screens.

## 8. Handoff and acceptance
After source review, replace this provisional note with actual tokens, component anatomy/states, screen map, breakpoints, and annotated existing/new layout decisions. UI design must be approved before Frontend Engineer implements shared components.
