# Verify the Gradle workflow
Strand: {"name":"Verify the Gradle workflow","kind":"change","state":"running","headline":"JDK 25 build and JUnit checks passed locally.","headline_at":"2026-12-21T14:40:24Z","chat_id":"codex://threads/01a29312-a524-7ab2-a098-7cebaf6565c3","chat_name":"app.dev.template - ReDev","branch":"codex/verify-gradle-workflow"}

## Outcome
Make the documented setup match the existing mod and GitHub build so contributors can run the same tests without starting a game client.

## Acceptance
- [x] Confirm the JDK version, test source path and generated report against the actual Gradle project.
- [x] Build the JAR on the current upstream workflow without reintroducing older workflow files.
- [ ] Verify product and workflow checks on GitHub.

## Verification
- No local-only product commits or changes in the original checkout. The build, wrapper and source tree are unchanged from b8f839b to 9cbe6f0.
- OpenJDK 25.0.2 and Gradle 9.2.1 passed test and build offline. The XML reports contained 34 tests, zero skips and zero failures. Verified the HTML report and mittelalter-0.1.0-rc.1.jar.
- All five workflow suites passed. Gradle reported existing deprecations for Gradle 10. Client gameplay and server GameTests were outside this build check.

## Next
Check both Gradle runs and workflow jobs on GitHub.
