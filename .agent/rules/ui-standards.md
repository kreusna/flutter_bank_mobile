---
trigger: always_on
---

# UI Design Rules
- **Theme:** Use Material 3 with `useMaterial3: true`.
- **Design Style:** Implement a "Glassmorphism" look—use `BackdropFilter` with `ImageFilter.blur` for cards and overlays.
- **Responsiveness:** Always use `LayoutBuilder` or the `responsive_framework` package to ensure the app works on mobile, web, and desktop.
- **Widgets:** Prefer `SizedBox` over `Padding` for simple spacing. Use `const` constructors wherever possible to optimize performance.