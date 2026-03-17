---
trigger: always_on
---

# Flutter Architecture Rules
- **State Management:** Always use `Provider` (or `Riverpod`) for state. Do not use `StatefulWidgets` for business logic.
- **Model Separation:** Keep data models in `lib/models/`. Use `freezed` and `json_serializable` for all models to reduce boilerplate.
- **Folder Structure:** Follow a feature-first structure:
  - `lib/features/<feature_name>/ui`
  - `lib/features/<feature_name>/logic`
- **Dependency Injection:** Use the `get_it` package to manage service singletons.