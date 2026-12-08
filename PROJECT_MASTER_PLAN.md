# 📚 Project Documentation & Modernization Master Plan
**Project:** RepSync Metronome
**Date of Audit:** 2026-05-11
**Goal:** Migrate the system from a functional application state to an Enterprise-Grade, Highly Scalable, and Stable Architecture using modern software patterns.

---

## 🌟 PHASE 1: Stability and Core Refinement (COMPLETED)
**Status:** ✅ Fully Complete. The data persistence layer is now highly robust, ensuring data integrity across concurrent users.

### Key Achievements:
*   **Repository Layer:** Defined abstract repository contracts for `User`, `Song`, and `Setlist`, decoupling business logic from database specifics.
*   **Conflict-Aware Sync (T1.2):** Implemented atomic, transactional writes in the `FirestoreService`. Writes now check the `version` and `timestamp` to prevent "lost updates" when multiple users edit data simultaneously.
*   **Background Reliability (T1.3 & T1.4):** Audited and established necessary platform-specific configurations for reliable background audio/metronome timing on both iOS and Android.

---

## 🚀 PHASE 2: Scalability and Architecture (Current Work Stream)
**Goal:** Decouple the business domain from the technical implementation details.

### 🎯 Active Task: Event Sourcing (T 2.2)
**Status:** 🛠️ In Progress.
**Description:** Moving from state-based storage (saving the current Setlist object) to event-sourcing (saving a log of every action).
**Impact:** Provides a perfect, immutable audit log of every change, allowing for flawless rollbacks and historical analysis.
**Next Steps:** Define `SetlistEvent` model and refactor the service to append events, rebuilding the current state from the event stream.

### Remaining Tasks (To Be Executed After T 2.2):
| Task ID | Description | Focus | Progress |
| :--- | :--- | :--- | :--- |
| **T 2.1** | **Formalize Domain Layer** | Extract all pure business rules (e.g., validation checks) into platform-agnostic Dart code. | 🟢 Starting |
| **T 2.3** | **Transition Service to Repository** | Rewrite `FirestoreService` to exclusively use the `I...Repository` interfaces defined in Phase 1. | Pending |
| **T 2.4** | **Dependency Injection Setup** | Integrate a DI Container (`get_it`) to manage and inject all repositories and services cleanly across the application. | Pending |

---

## 🔵 PHASE 3: Performance and Polish (Future Scope)
**Goal:** Optimization of performance, developer experience, and hardening usability.

### Pending Tasks:
*   **T 3.1: Performance Audit: Provider Selectors:** Optimize all `Riverpod` state consumption points to minimize widget rebuilds and improve memory usage.
*   **T 3.2: Multi-Feature Dependency Injection:** Extend DI to manage cross-cutting concerns (e.g., global logging, caching services).
*   **T 3.3: Automated Documentation:** Comprehensive update of `dart doc` comments across all new domain and repository files for long-term maintainability.

***
**Conclusion:** Phase 1 is complete. The focus is entirely on establishing the Event Sourcing pattern in Phase 2, which is the current, highest-priority effort.