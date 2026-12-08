# 🛠️ Project Modernization Plan: RepSync Metronome
## Overview
This plan organizes the advanced architectural improvements, stability fixes, and modernization initiatives for the project. The goal is to move the architecture towards a robust, scalable, and easily maintainable *Clean Architecture* model while enhancing data integrity and performance.

## 🎯 Focus Areas
1.  **Stability:** Fixing core data synchronization and reliability issues (Sync Manager, Audio Reliability).
2.  **Scalability:** Implementing Clean Architecture principles via Repositories and Domain/Data/Presentation separation.
3.  **Modernization:** Adopting advanced patterns like Event Sourcing and formal Dependency Injection.

## 🗓️ Roadmap (Bite-Sized Tasks)
---

### ⭐ Phase 1: Stability and Core Refinement (Priority: High)
*Goal: Ensure data integrity and reliable background performance.*

- [ ] **Task 1.1: Define Repository Interfaces:** Create abstract interfaces for core entities (`IUserRepository`, `ISetlistRepository`, `ISongRepository`) in the `domain` layer (Action: Create files in `lib/domain/`).
- [ ] **Task 1.2: Implement Conflict-Aware Sync:** Refactor `FirestoreService` to implement conflict detection logic. Instead of simple overwrite, it must check for version mismatches and prompt for resolution.
- [ ] **Task 1.3: Enhance Audio Reliability (iOS):** Review and confirm all necessary background audio entitlements and permissions are set in `ios/` build files.
- [ ] **Task 1.4: Enhance Audio Reliability (Android):** Review and confirm use of high-priority Android Foreground Services for the metronome.

### 🛠️ Phase 2: Scalability and Architecture (Priority: Medium)
*Goal: Decouple business logic from technical details.*

- [ ] **Task 2.1: Formalize Domain Layer:** Extract all pure business rules and value objects into a dedicated `lib/domain/` package.
- [ ] **Task 2.2: Implement Event Repository:** Create a mechanism (e.g., a new Firestore collection or service) to track state-changing events (Event Sourcing for `Setlist` and `Song`).
- [ ] **Task 2.3: Transition Service to Repository:** Refactor `FirestoreService` to rely exclusively on the repository interfaces defined in Phase 1, eliminating direct dependency on Firebase SDK calls in the business logic.
- [ ] **Task 2.4: Introduce Dependency Injection Setup:** Integrate a lightweight DI solution (e.g., `get_it`) to manage the lifecycle and injection of all newly defined repositories/services.

### ✨ Phase 3: Performance and Polish (Pilot/Future)
*Goal: Optimize performance and polish complex interactions.*

- [ ] **Task 3.1: Performance Audit: Provider Selectors:** Review all `Riverpod` usage to ensure maximum performance during updates, minimizing unnecessary widget rebuilds.
- [ ] **Task 3.2: Multi-Feature Dependency Injection:** Extend DI to handle cross-cutting concerns like logging and caching services.
- [ ] **Task 3.3: Automated Documentation:** Update code documentation comments (dart doc) for all newly defined Domain and Repository classes.

---
**Next Steps:** We will start with Phase 1, Task 1.1.