# BEAUTIFUL — سامانه رزرو سالن زیبایی

این مخزن شامل سورس و مستندات پروژه BEAUTIFUL است.

## مشاهده و دریافت پروژه
- [مشاهده فایل‌ها و سورس پروژه](https://github.com/eprogrammingweb/antigravity/tree/main)
- [دریافت آرشیو پروژه](https://github.com/eprogrammingweb/antigravity/blob/main/docs/beautiful.rar)
- [راهنمای مشاهده نسخه مشتری و محدودیت GitHub Pages](https://github.com/eprogrammingweb/antigravity/blob/main/docs/CLIENT-PREVIEW-FA.md)
- [راهنمای نصب دیتابیس و انتشار](https://github.com/eprogrammingweb/antigravity/blob/main/docs/DATABASE-IMPORT-AND-PUBLISH-FA.md)

## فناوری و انتشار
این پروژه با PHP و MySQL ساخته شده است. GitHub Pages فقط فایل‌های ایستا را میزبانی می‌کند و PHP یا دیتابیس را اجرا نمی‌کند؛ بنابراین برای نمایش نسخه زنده باید پروژه روی هاست سازگار با PHP و MySQL منتشر شود. لینک مخزن برای مشاهده سورس و دریافت فایل‌هاست، نه اجرای آنلاین سامانه رزرو.

## امنیت
فایل تنظیمات محرمانه، رمزها، dump دیتابیس عملیاتی و اطلاعات شخصی مشتریان نباید در مخزن عمومی قرار بگیرند. برای نسخه نمایشی از داده‌های آزمایشی استفاده کنید.

## Engineering team and delivery process
Engineering instructions and the coordinated department structure are defined in [CLAUDE.md](CLAUDE.md), with seven agents under `.claude/agents/` and twelve reusable workflows under `.claude/skills/`.

Project requirements and delivery documents:
- [Requirements](docs/requirements.md)
- [User journeys](docs/user-journeys.md)
- [Feature matrix](docs/feature-matrix.md)
- [Open questions and assumptions](docs/assumptions-and-open-questions.md)
- [System architecture](docs/system-architecture.md)
- [Database design](docs/database-design.md)
- [API specification](docs/api-specification.md)
- [Security architecture](docs/security-architecture.md)
- [UI design system](docs/ui-design-system.md)
- [Testing strategy](docs/testing-strategy.md)
- [Implementation roadmap](docs/implementation-roadmap.md)

**Implementation status:** The engineering foundation and requirements/design baselines are documented on branch `chore/engineering-team-foundation`. The application archive still needs to be extracted and inspected before code changes, migrations, runtime tests, performance claims, or production-readiness claims can be made. Payment gateway/provider selection and sandbox verification are still required before live payments can be enabled.
