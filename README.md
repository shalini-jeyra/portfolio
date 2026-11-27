# Ashlin Shalini — Senior Software Engineer Portfolio

Source code for my personal portfolio, built natively with Flutter Web.

View the live portfolio here: [https://shalini-jeyra.github.io/portfolio/](https://shalini-jeyra.github.io/portfolio/)

## Positioning

This is a V1 redesign built around key production work:

1. **Production engineering** — [HashFame](https://apps.apple.com/in/app/hashfame/id6452017249), a creator/influencer platform I own end to end.
2. **Enterprise logistics** — [CargoEZ](/work/cargoez), an enterprise CRM shipped to iOS & Android.

## Tech Stack

- **Framework**: Flutter (Web, rendered via CanvasKit)
- **Language**: Dart
- **Design System**: Status-badge palette pulled from real dev-tool dark surfaces — green (shipped), amber (experimental), coral (personal) — plus a two-voice type system (Cormorant serif for narrative, IBM Plex Mono for system/metadata labels). See `lib/app/theme.dart`.
- **Routing**: Path-based URLs (`/`, `/work/:slug`) via `flutter_web_plugins`, so case studies are shareable links, not just scroll anchors
- **Animations**: `flutter_animate`, respecting the OS-level reduce-motion setting

## Structure

```
lib/
├── app/            # theme, routes, app shell
├── data/           # personal info, projects, experience, engineering areas
├── screens/
│   ├── home/       # homepage sections
│   ├── case_study/ # generic /work/:slug page
│   └── about/
├── widgets/        # organized by domain (hero, projects, contact, ...)
└── utils/          # responsive breakpoints, scroll helpers, analytics hook
```

All editable content lives in `lib/data/` — no need to touch widget code to
update copy, add a project, or change an experience bullet.

## Known TODOs before this ships

- [ ] `PersonalData.info.resumeUrl` is empty — add the hosted résumé link
- [ ] Case studies use labeled placeholder frames instead of real screenshots — drop images into `assets/images/projects/` and wire them into `lib/data/projects.dart`
- [ ] `og:image` in `web/index.html` isn't set — needs a real social preview image
- [ ] Analytics events (`resume_click`, `project_open`, etc.) currently just log via `debugPrint` — wire up to Firebase/Mixpanel/GA when ready

## Building Locally

```bash
git clone https://github.com/shalini-jeyra/portfolio.git
cd portfolio
flutter pub get
flutter run -d chrome
```

---
*Built from scratch with Flutter 💙*
