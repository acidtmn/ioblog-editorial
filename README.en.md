# IO Blog Editorial Free

[Russian / Русский](README.md)

A lightweight editorial WordPress theme by **Kirill Aleksandrov** for personal blogs and technology publications.

**Free 1.15.0-rc.1: unpublished local candidate** · declared minimums WordPress 6.5+ and PHP 8.1+ · GPL-2.0-or-later

This candidate reduces visual noise, improves long-form rhythm, touch controls, keyboard submenu access and reduced-motion support. Owner palettes and settings remain intact. Live search rejects oversized and invalid inputs before querying WordPress. Free still requires neither Pro nor a license server connection. The complete compatibility matrix is not yet verified; this is not a stable release.

**Free 1.14.2 / Pro 1.11.0 release, November 8, 2026:** Free fixes external CAPTCHA host validation for allowed site addresses with or without www, including nonstandard ports. The separate Pro plugin replaces the avatar generator with a built-in gallery of 72 local SVG characters, collection filters, dark/mobile layouts and a signed-in header avatar. Existing WebP avatars, settings and consents are preserved. Pro code and ZIP files remain private.

**Free 1.14.1 / Pro 1.10.3 release, October 18, 2026:** Free improves responsive author-card layout: avatars retain their shape, while long biographies and links stay within the text column. The separate Pro plugin gives author blogs a public rating of five points per published password-free article, including old and dashboard-created posts. Hiding and restoring an article cannot duplicate points. Received claps, participation experience and editorial trust remain separate; trusted-publishing rights are unchanged. Instructions are updated. Pro code and ZIP files remain private.

**Pro 1.10.2 follow-up, October 18, 2026:** Author blogs distinguish editorial reputation from received claps on public articles, without changing points or publishing rights. Article author cards have separate blog and profile-settings actions. The account explains when a saved publication choice requires current consent; private data is preserved and consent is never accepted automatically. Free remains 1.14.0; Pro is privately distributed.

**Pro 1.10.1 update, October 18, 2026:** Redesigned author pages with an avatar, biography and native article cards. Personal fields require separate valid publication consent; without it, only published password-free articles remain, twelve per page. CSS covers, claps, keyboard pagination, light/dark mode and mobile layouts are preserved. Withdrawing consent hides personal fields without deleting articles. Editorial reputation and participation experience rules are unchanged. Free remains 1.14.0; Pro code and ZIP files are not published in this repository.

**Pro 1.10.0 update, October 18, 2026:** A refreshed reader account highlights profile setup and the avatar generator. The first setup step saves a display name, headline, biography, location and HTTPS website; additional fields are optional. Selecting or uploading an avatar preserves unsaved profile fields and checkboxes. Public profiles and mailing subscriptions are never enabled automatically. Free stays at 1.14.0; Pro remains separately and privately distributed.

**Pro 1.9.2 update, October 18, 2026:** Profile fields preserve backslashes, and partial updates no longer clear other fields or preferences. Save feedback appears next to the button. Public-profile controls stay unavailable until publication documents are configured, without blocking private settings. Existing readers can launch or resume the optional setup wizard directly from their profile. The site owner still controls the module switch. Free stays at 1.14.0; previous ZIP files are unchanged. Pro remains privately distributed.

**Pro 1.9.1 update, October 17, 2026:** Modal sign-in now opens the authenticated account immediately, without an extra refresh. Partial sessions renew native WordPress cookies, and private account/editor routes are excluded from speculative guest-page loading. The ioblog.ru owner confirmed the fix. Only the private Pro plugin needs updating; Free stays at 1.14.0 and its archive is unchanged. Pro code and ZIP files are not distributed in this repository.

## Download and Install

Download the installable `ioblog-editorial-1.14.2.zip` from [GitHub Releases](https://github.com/acidtmn/ioblog-editorial/releases/tag/v1.14.2), not the automatically generated source archive. The release ZIP has the correct `ioblog-editorial/` root directory. Verify SHA-256 with `SHA256SUMS.txt`.

In WordPress open **Appearance → Themes → Add New → Upload Theme**, install the ZIP and activate it. Then open **IO Blog** in the main dashboard menu. Configure the homepage, reading layout, search and comments; assign Primary and Footer menus. Set your logo and Site Icon in **Appearance → Customize → Site Identity**.

## Included in Free

Version 1.14.0 adds six paired light/dark palettes: Emerald, Ocean, Forest, Amber, Terracotta and Graphite. Presets only change colors, preserving fonts and layouts. Manual changes show Custom palette. Responsive preview, explicit publication and contrast checks cover both modes. External CAPTCHA now fails closed for missing keys, network failures, malformed responses and mismatched domains across native authentication and guest comments.

The separate private Pro 1.9.0 adds resumable Name → Avatar → Interests setup, Russian pseudonyms, locally generated geometric WebP avatars and participation levels with an auditable, reversible experience ledger. Interests do not opt users into email. Participation never grants publishing/moderation rights or changes author reputation. Existing installations keep these optional modules disabled until explicitly enabled. Pro is not distributed in this repository.

Version 1.13.0 fixes 320-768px layouts and provides independent mobile navigation for Home, search and the browser library. Enabled Pro account actions appear when its plugin is installed. Disabling desktop categories does not disable the phone panel. The 72-field design studio has a separate mobile-navigation switch; additional links use the Mobile menu location. Phone cards place their cover above readable text.

Pro 1.8.0 also provides pretty account URLs, including `/account/profile/`, `/account/notifications/`, `/account/messages/123/` and `/account/articles/123/`; public profiles use `/readers/123/`. Legacy links redirect, existing owner pages are preserved, and private ownership checks remain in place. These routes require the separate Pro plugin.

Version 1.13.0 adds paired Russian translations and configuration-backup support for Pro 1.8.0. Publisher mailing settings survive export with Pro disabled; personal consent receipts and delivery history are not theme configuration.

The separate private Pro 1.8.0 adds a header notification bell with owner-only unread count and a filtered account inbox for messages, approved replies/comments, subscriptions, followers and editorial decisions. Reading emails require verified, explicit opt-in and are disabled by default. Daily/weekly schedules, sandboxed preview, administrator tests, persistent SMTP-backed queue, bounded retries and signed unsubscribe are included. Author publications now use a full-width, searchable and sortable table with server-side pagination and a separately opened editor. These features are not bundled with Free; licensing is unchanged.

Previously, 1.12.1 replaced the outline clap icon with a native color clapping-hands emoji. Accessible names, counters and reduced motion remain supported without CDN images or fonts.

**Pro 1.8.2:** Fixed Yandex SmartCaptcha challenges being covered by the login dialog. The form yields to the provider challenge and returns with its fields intact, without resetting a solved token. Applies to registration, login and recovery. Server verification, consent and rate limits are unchanged. Free remains 1.13.0; only the private Pro plugin needs updating.

**Pro 1.8.1:** The private Pro plugin removes the duplicate tool-button row above the editor. All tools remain in the native + menu, including images, nested lists/checklists, video, link cards and members-only sections. Drafts, autosave, preview and Gutenberg storage are unchanged. Free remains version 1.13.0; only Pro needs updating for this fix. The private Pro ZIP is not distributed in this repository.

In 1.12.0 clap totals are aligned in the card footer beside the read arrow. A visible Write button appears when the optional newsroom is enabled. Russian translations now cover the paired Pro 1.7.0 editor, subscriptions and native blocks.

The separate private Pro 1.7.0 ships actual locally bundled Editor.js, secure image uploads, nested lists/checklists, tables, quotes, code, lazy provider video, link cards and registration-gated text, serialized as Gutenberg. It adds author following and a combined category/author feed. The customer-facing interface calls the tool Editor. Private text is not present in public post_content, RSS or public REST; uploaded images remain public. This is registration gating, not paid membership. Site owners supply their own consent documents. Pro code is not included here.

- Editorial homepage with a featured post, editor picks and a recent-post grid.
- Reading presets, adjustable typography and three article layouts.
- A 72-setting design studio: separate palettes, six font roles, heading sizes/weights, local WOFF2, geometry and region controls.
- Private responsive preview, explicit publication, reader mode and a printable layout.
- Light/dark modes and locally hosted DM Sans fonts.
- Live search and a responsive table of contents.
- Automatic lightweight HTML/CSS covers for posts without featured images.
- Four native Gutenberg patterns and core block styling.
- Native comments with optional images and an emoji picker.
- Article claps: up to ten per browser, personal undo and supporter counters.
- A browser-local library with bookmarks, searchable reading history, status filters and resume-reading controls.
- Actual photo/CSS cover previews in bookmarks and history, including Clearfy REST compatibility.
- Private JSON export/import for manual library transfer between devices on the same site.
- Full settings export/import, including saved Pro advertising snippets, analytics, CAPTCHA keys, Customizer values and custom CSS.
- Built-in anti-spam and optional Yandex SmartCaptcha / Google reCAPTCHA.
- Footer menu and optional social links.
- English interface and bundled Russian translations.
- A privacy/consent dashboard for site-owner documents, consent revisions and optional theme analytics/advertising.

External integrations are opt-in. Free requires no license key and does not contact the licensing store. Reading a clap counter creates no cookie; explicit claps use this site's signed anonymous cookie and local database. Library data remains in browser localStorage without account or cloud synchronization.

Library exports contain reading history and should be kept private. Imports are limited to 256 KB, validate the whole file, preserve existing bookmarks and require the same scheme, hostname and port. Import does not send history or bookmark events to Pro statistics. See the privacy guide before deploying.

## New in 1.11.0

Article cards show real clap totals and link to reactions. Reader-mode and print tooltips are populated. Author cards display actual profiles rather than a generic editorial biography. SmartCaptcha checks support nonstandard ports. Russian translations and instructions are updated.

Private **Pro 1.6.0** adds an opt-in frontend Gutenberg author newsroom, own drafts, autosave, editorial review, proposed updates and editorial reputation ranking. Review is required by default, subscriber roles stay unchanged, and anonymous claps never grant publishing privileges. Automatic advertising avoids nested callouts and quotes. This is not a complete Medium/w3a clone; Pro code is not published here.

## Previously: 1.10.0

**IO Blog → Privacy and consent** connects published owner-authored documents to Pro forms and the visitor notice. Theme analytics and advertising remain inert until their category is allowed; visitors can change their choice. Complete settings backup includes document configuration and matches references to existing published pages on import. Russian translations and setup guides have been updated.

These are technical tools, not legal certification or ready-made policies for Russian Law 152-FZ. The purchaser writes their own privacy policy, separate processing consent and separate profile-publication consent. Other plugins, manual embeds, CAPTCHA and OAuth are not controlled by the category switches. Choices expire after 180 days or document changes; revocation reloads the page but does not automatically delete third-party cookies.

## Design Studio

**IO Blog → Design studio** includes searchable settings, per-field reset, a contrast indicator and desktop/tablet/mobile previews. Preview drafts are restricted to their administrator and do not change the public site. WOFF2 uploads are administrator-only and limited to 2 MB. Design, conditional ads and Pro account configuration are included in complete backup. Previous release archives remain unchanged.

## Complete Settings Backup

**IO Blog → Export and import** downloads every saved theme/Pro setting in one JSON file, including advertising code, enabled states, inline position, integrations and CAPTCHA keys. Import accepts up to 1 MB, previews changes, supports section selection and explicit confirmation, masks secrets in preview and rejects stale confirmations. References to content, menus and images are matched to existing objects rather than blindly assigning foreign IDs. Inactive Pro settings remain available without enabling paid features.

**The file contains secrets and is not encrypted. Keep it private and never publish it.** This is a settings backup, not a database/media backup. Posts, media bytes, menu items and license activation are not copied. URLs are not rewritten automatically. Importing advertising/analytics code requires `unfiltered_html`. Install the selected WordPress language pack before import. Ordinary write failures trigger a compensating restore; retain a database backup in case a database outage prevents rollback.

## Optional Pro Extension

This is **one theme**, not separate Free and Pro themes. The separately distributed **Pro 1.6.0** plugin adds a visual cover editor, link cards, conditional advertising, short links, integrations, series, social PNG covers and opt-in reader interests. Publishing tools require Free 1.11.0 or later.

Pro 1.4.0 adds accessible login/recovery dialogs, email-code registration without a username field, bundled provider SVG icons, a responsive conversation UI with unread counts and drafts, and a separate SMTP panel with SSL/STARTTLS, strict-by-default certificate validation and administrator delivery tests. Complete private settings exports include the saved SMTP password.

Pro 1.5.0 adds extended profiles, a headline, biography, optional location/HTTPS website and an accessible browser avatar cropper. Only the selected square is uploaded and reencoded as WebP. Profiles are private by default; public access requires independent consent and can be withdrawn. Email/social registration validates document revisions before account creation. Native WordPress personal-data export/erasure includes profile, avatar and consent history. Configure separate published documents before enabling registration with required consent; existing sign-in and recovery remain available.

New independently switchable Pro modules include reader accounts, collections, opt-in library sync, category feed, own comments, confirmed email, sessions, notifications and consenting text messages with limits, blocking and reports. VK, Yandex, Telegram, Google and GitHub sign-in requires your registered applications. No Odnoklassniki or Mail.ru login is included. Digests require configured WordPress mail and cron. The account shortcode works independently of the active theme. Account modules are disabled by default.

**Pro code, keys, customer data and site configuration are not included in this public repository or its releases.** Official Pro downloads and updates are managed separately by the author's store. Pro is installed through Plugins, not Themes.

## Documentation and Support

The bundled [Russian user guide](readme.html) explains setup and the Free/Pro workflow. The [WordPress readme](readme.txt) contains requirements, translation information, privacy details and the changelog.

For reproducible bugs, open a GitHub issue with your WordPress/PHP/theme versions, reproduction steps and screenshots. Never include passwords, CAPTCHA secrets, license keys or database exports.

## License and Author

Original code and visuals: © 2026 Kirill Aleksandrov, [GNU GPL v2 or later](license.txt). DM Sans is distributed under the [SIL Open Font License 1.1](assets/fonts/OFL.txt).

Author: [kodalexandrova.ru](https://kodalexandrova.ru/).
