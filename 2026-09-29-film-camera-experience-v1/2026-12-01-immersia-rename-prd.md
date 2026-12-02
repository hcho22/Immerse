# Film Camera Experience - Rename PRD: Immerse becomes Immersia

**Document date:** December 1, 2026 · **Version:** 1.3 (RN-31 corrected while building it; version 1.1 with facts corrected against the repository; the captain approved version 1.1 on 2026-12-01)\
**Platform:** iOS 26 app and App Clip, the Convex backend, the Cloudflare join Worker, and the repository and tooling around them\
**Status:** Approved by the captain on 2026-12-01.\
**Scope:** every place the name "Immerse" appears, from what a person sees on their iPhone to bundle identifiers, server resources and the repository itself.\
**Builds on:** the [v1 package](README.md) and the [v2 PRD](2026-11-22-film-camera-experience-v2-prd.md), whose requirements do not change.

## Document guide and authority

This PRD states how the product and the project are renamed from Immerse to Immersia.
It changes names only: no requirement, behavior, look, price or decision of v1 or v2 changes.
Each requirement carries one of these labels:

- **Proposed** - the plan this PRD recommends; it becomes decided when the captain approves it.
- **Open question** - a choice that belongs to the captain (section 10).
  The PRD states a recommendation but does not decide it.
- **Open check** - a fact to verify before the work it affects starts (section 9).

Version 1.1 states the captain's answers of 2026-12-01 to OQ-1 to OQ-5: section 10 records each, and the requirements they settle say so.
Version 1.2 corrects facts version 1.1 stated without checking: what is known about launch and server data (section 1), what the counts measure, which wizard stages are redone (RN-31), the capabilities (RN-30), and the absence of snapshot tests (criterion 7); no decision changes.
Requirement IDs start with `RN-` so they never collide with `FR-` or `V2-FR-`.

## 1. Why now, and what the repository holds today

The rename is cheapest before launch, and the repository indicates Immerse has not launched: the Worker's configuration has no App Store id yet and the production product IDs are absent.
Neither App Store Connect nor the servers' contents were inspected; OC-1 and OC-4 check them before anything is replaced.
But on 2026-12-01 `Scripts/setup-v2-services.sh` recorded these resources as set up under the old name (names are the script's and SETUP.md's; the dashboards were not inspected), so the rename now reaches outside the repository:

| Resource | Current value | Where it lives |
|---|---|---|
| App ID (full app) | `com.immerse.FilmJournal`, with Sign in with Apple, Push, Declared Age Range, Associated Domains and App Groups | Apple Developer portal |
| App ID (App Clip) | `com.immerse.FilmJournal.Clip` | Apple Developer portal |
| App Group | `group.com.immerse.FilmJournal` | Apple Developer portal |
| APNs key | named "Immerse push", file in `~/Documents/Immerse/` | Apple Developer portal, local disk |
| Convex project | `immerse` (deployment `uncommon-clam-816`) | Convex |
| Clerk application | "Immerse", iOS app registered as `com.immerse.FilmJournal`, redirect `com.immerse.FilmJournal://callback` | Clerk |
| R2 bucket | `immerse-pictures` | Cloudflare |
| Setup state | `~/.local/state/immerse/setup-v2-services.state` | local disk |

Inside the repository, a case-insensitive search finds about 11,500 occurrences in 1,558 tracked files; the table counts matching lines:

| Area | Matching lines | Files | Notes |
|---|---|---|---|
| `Evidence/` | 8,264 | 1,157 | Historical logs, result bundles and reports, some binary |
| `App/Immerse/` | 511 | 70 | Folder, Xcode project, targets, schemes, entitlements, Info.plist keys, Swift types, user-facing copy, tests |
| `Scripts/` | 262 | 22 | Build settings, simulator names, bundle IDs, the setup wizard and its tests |
| `Backend/` | 149 | 28 | Package and Worker names, web page copy, HMAC domain strings, a signature header, `.env.example`, `SETUP.md` |
| Document package | 148 | 19 | PRDs, ADRs, tracker, evidence map, glossary |
| `Probes/` | 128 | 42 | Harness bundle IDs and LUT file names |
| `Packages/` | 74 | 20 | The `ImmerseServer` package, Keychain service names, a QuickTime metadata key, LUT fixtures |
| Root and CI | 45 | 4 | `README.md`, `AGENTS.md`, `.gitignore`, `.github/workflows/native.yml` |

The identifier forms are `Immerse` (product name, targets, schemes, types), `immerse` (reverse-DNS, file names, strings), `ImmerseServer` (Swift package and module), `IMMERSE_*` (about 25 build settings and environment variables) and `Immerse*` Info.plist, UserDefaults and launch-argument keys.

The app icon has no lettering, so no artwork changes.

## 2. Goals and non-goals

### 2.1 Goals

1. A person never sees "Immerse" anywhere: Home Screen, App Clip card, every screen, every message, the join page, the web album, file names of saved pictures and downloads, and support text.
2. A developer or agent never meets the old name in live code, configuration, scripts, CI or living documents, so the codebase has one name.
3. Platform and server identifiers carry the new name before anything ships, because after launch most of them can never change.
4. `main` stays green through the change, and the manual iPhone candidate in `Evidence/NativeApp/manual-validation.md` is re-pinned and passes.
5. A check in CI keeps the old name from coming back.

### 2.2 Non-goals

- No change to any Camera, Film, Darkroom, Group Film, pricing or privacy rule.
- No new icon, wordmark, color or typography.
- Historical records are not rewritten: `Evidence/`, PRD 1.5, PRD 2.1, the 2026-10-26 and 2026-10-29 amendments, the v2 PRD and ADRs 0001 to 0034 keep the name they were written with, as the package already does for superseded text.
- Domain names, the App Store listing text and marketing are outside this PRD, apart from the open checks in section 9.

## 3. Rename depth: the main decision

There are three depths.
The captain chose depth C on 2026-12-01 (OQ-1: "full").

| Depth | What changes | What stays | Cost later |
|---|---|---|---|
| A. Brand only | Display name, user-facing copy, web pages, living documents | Every identifier, folder, target, module, bundle ID and server resource | Two names forever; every new contributor and agent must learn that Immerse means Immersia |
| B. Brand and code | A, plus folders, project, targets, schemes, modules, types, build settings, Info.plist keys, scripts, CI, repository | Bundle IDs, App Group, Keychain services, StoreKit and metadata keys, server resources | Bundle IDs and the App Group can never change after launch; `com.immerse` stays in the App Store record, push topic, Clerk and the association file forever |
| C. Full | B, plus bundle IDs, App Group, Keychain services, persisted keys, HMAC strings, the signature header and every server resource | Only history | One-time redo of setup stages created today |

**Decided: depth C.**
The app has not launched, so this is the last time bundle IDs and the App Group can change without an App Store migration or losing users' data.
The server resources were created today and are expected to hold only test data (OC-4).
Depth B would leave the most permanent identifiers carrying the old name, which is the opposite of what a rename is for.

The rest of this PRD states depth C.

## 4. Requirements

### 4.1 What a person sees

#### RN-01 - The product's name is Immersia

**Proposed.**
`INFOPLIST_KEY_CFBundleDisplayName` is `Immersia` for the full app and the App Clip.
Every user-facing string that names the product says Immersia, including possessives ("Immersia's server", "Immersia's support").
That covers `FilmPresentation.swift`, `GroupFilmsCopy.swift`, `GroupFilms.swift`, `GroupAlbum.swift`, `GroupFilmGate.swift`, `GroupFilmEvent.swift`, `JoinConfirmation.swift`, `HostingSession.swift`, `JournalModel.swift`, `RollShop.swift`, `FilmDetailView.swift`, `SettingsView.swift`, and the App Clip's `MiniApp.swift` and `MiniAppRoot.swift` ("Open Immersia", "Continue in Immersia", "Get Immersia").
Any camera, microphone or Photos usage description that names the product says Immersia.

**Decided** (OQ-3): Settings' version line is `Immersia <version>`, with the version read from the bundle's `CFBundleShortVersionString`, never written by hand.

#### RN-02 - Saved and downloaded files carry the new name

**Proposed.**
A Group Film picture saved through the share sheet is named `Immersia 001.heic` or `.jpg` (`GroupAlbum.swift`).
The web album's downloads are `immersia-<id>.<ext>`, `immersia-album.zip` and `immersia-album-part-<n>.zip` (`Backend/worker/src/index.ts`).

#### RN-03 - The join page and web album say Immersia

**Proposed.**
`Backend/worker/src/pages.ts` uses Immersia for the brand line, `og:site_name`, the default page title, the App Clip card instructions, the "Get Immersia" link and the support footer.
The unreachable message in `index.ts` says Immersia.

#### RN-04 - The copy still fits

**Proposed.**
Immersia is one letter longer than Immerse.
Every screen that shows the name is checked at the largest Dynamic Type size and in both appearances for truncation, wrapping and alignment, and the Home Screen label is checked untruncated.

### 4.2 The codebase

#### RN-10 - Folders, project, targets and schemes

**Proposed.**
`App/Immerse/` becomes `App/Immersia/`, and `Immerse.xcodeproj` becomes `Immersia.xcodeproj`, regenerated from `project.yml` with XcodeGen.
Targets and schemes become `Immersia`, `ImmersiaWithClip`, `ImmersiaClip`, `ImmersiaTests`, `ImmersiaUITests` and `ImmersiaClipUITests`.
Entitlement files become `ImmersiaV2.entitlements`, `ImmersiaV2WithClip.entitlements` and `ImmersiaClip.entitlements`.
Renames are made with `git mv` so history follows each file.

#### RN-11 - Swift package, modules and types

**Proposed.**
`Packages/ImmerseServer` becomes `Packages/ImmersiaServer`, with its product, target, test target and module renamed and every `import` updated.
Types such as `ImmerseApp`, `ImmerseClipApp` and `ImmerseAppDelegate` become `Immersia…`.

#### RN-12 - Build settings and Info.plist keys

**Proposed.**
Every `IMMERSE_*` build setting becomes `IMMERSIA_*` (`IMMERSIA_CONVEX_URL`, `IMMERSIA_CLERK_PUBLISHABLE_KEY`, `IMMERSIA_JOIN_HOST`, `IMMERSIA_SUPPORT_ADDRESS`, `IMMERSIA_APP_GROUP`, the three entitlement settings and the rest).
The Info.plist keys `ImmerseConvexURL`, `ImmerseClerkPublishableKey`, `ImmerseJoinHost`, `ImmerseSupportAddress`, `ImmerseAppGroup`, `ImmerseMonthlyProductID` and `ImmerseYearlyProductID` become `Immersia…`, together with the code that reads them (`ServerConfiguration`, `SubscriptionController`) and `Scripts/CheckServerConfiguration.swift`.

#### RN-13 - The git-ignored local configuration moves with the settings

**Proposed.**
`App/Immersia/Config/Server.local.xcconfig` is the captain's existing file, moved and with its keys renamed.
Because the file is git-ignored, the setup wizard rewrites it (RN-31), and the build fails with a clear message, not silently with no server, if a `Server.local.xcconfig` still sets an `IMMERSE_*` key.

#### RN-14 - Debug launch arguments, defaults suites and accessibility identifiers

**Proposed.**
`-ImmerseDebug…` launch arguments, `ImmerseDebug…` defaults keys and accessibility identifiers containing `immerse` (such as `mini-app-open-immerse`, `group-get-immerse`) become `Immersia…` and `immersia`, with the UI tests and scripts that send or find them.

#### RN-15 - Scripts, CI and simulators

**Proposed.**
`Scripts/` and their Python tests use the new names, including the `IMMERSIA_VALIDATE_PART`, `IMMERSIA_SIMULATOR_UDID`, `IMMERSIA_STOREKIT_SIMULATOR_UDID` and `IMMERSIA_WORKFLOW_SIMULATOR_UDID` variables, the `Immersia CI` and `Immersia Billing CI` simulators, `.app` paths in `verify-app-clip-size.sh` and `verify-release-excludes-testing-unlock.sh`, and `.github/workflows/native.yml`.
Recorded fixtures under `Scripts/Tests/Fixtures/` that stand in for live output are regenerated or updated so the tests still describe what the scripts now see.

#### RN-16 - Backend package and Worker

**Proposed.**
`Backend/package.json` is `immersia-backend` and `package-lock.json` is regenerated with `npm install`, not edited.
The Worker in `wrangler.example.jsonc` is `immersia-join`, and its `APP_BUNDLE_ID` and `APP_CLIP_BUNDLE_ID` follow RN-20.
Generated files under `Backend/convex/_generated` are regenerated, never edited by hand.

#### RN-17 - Probes and calibration files

**Proposed.**
Probe harness bundle IDs (`app.immersiacamera.SetupAccessibilityProbe`, `app.immersiacamera.PopulatedJournalHarness`, `app.immersiacamera.validation.…`, `app.immersiacamera.TrialKeychainProbe`) and the scripts that open their containers use the new name.
LUT files `immerse_6x6_…cube` and `immerse_16mm_…` become `immersia_…`, in `Probes/FilmLookCalibration` and the `RenderCore` test fixtures, with the generators and tests that name them.
A LUT's bytes do not change, only its name, so render tests still pass unchanged.

### 4.3 Platform identifiers and persisted keys (depth C only)

#### RN-20 - Bundle identifiers

**Proposed.**
The full app is `app.immersiacamera.FilmJournal`, the App Clip `app.immersiacamera.FilmJournal.Clip`, and the test bundles `app.immersiacamera.FilmJournal.Tests`, `.UITests` and `.ClipUITests`.
**Decided** (OQ-2): the root is the reverse of the captain's domain, `immersiacamera.app`, and the suffix `FilmJournal` stays, so every Apple identifier keeps today's shape.

#### RN-21 - App Group

**Proposed.**
The App Group is `group.app.immersiacamera.FilmJournal`, registered new and added to both new App IDs.

#### RN-22 - Keychain services and labels

**Proposed.**
The device Trial record's service is `app.immersiacamera.device-trial.v1` (`DeviceTrialStore`), and the guest identity's is `app.immersiacamera.FilmJournal.guest-identity` with labels `immersia-app` and `immersia-mini-app` (`GuestIdentity`).
No migration code reads the old names, because a new bundle ID starts with an empty Keychain and sandbox.

#### RN-23 - UserDefaults keys

**Proposed.**
`ImmerseMiniAppLastLink`, `ImmerseSavedCopiesNoteShown`, `ImmerseAgeDeclinedAt`, `ImmerseHostDisplayName` and `ImmerseInstallationID` become `Immersia…`, with no migration, for the same reason.

#### RN-24 - The QuickTime scene white balance key

**Proposed.**
`SceneWhiteBalance.metadataKey` becomes `app.immersiacamera.scene-white-balance`.
It is written into every Super 8 and 16mm clip at capture and read at Development, so a clip captured by one name and developed by the other would lose its white balance.
No install carries clips across the rename (RN-20), so no fallback reader is added.

#### RN-25 - StoreKit test identifiers

**Proposed.**
The local StoreKit configurations use `test.immersia.monthly`, `test.immersia.yearly`, `test.immersia.rolls.small` and `test.immersia.rolls.large`, and their identifiers `ImmersiaLocalTests` and `ImmersiaLocalRollTests`.
Real product IDs do not exist yet; when created (SETUP step 10) they follow `app.immersiacamera.FilmJournal.rolls.<pack>`, and `ROLL_PACKS` in `.env.example` says so.

#### RN-26 - Server domain strings

**Proposed.**
The HMAC inputs in `Backend/convex/lib/joinCode.ts` become `immersia-join:` and `immersia-join-code:`.
This changes every Join Code and its stored hash, so any test event on the development deployment is deleted, not migrated (OC-4).
The report relay header becomes `x-immersia-signature`, and SETUP.md says the relay checks that header.

### 4.4 Services outside the repository (depth C only)

These are the captain's steps, because they need the captain's accounts.
`Scripts/setup-v2-services.sh` and `Backend/SETUP.md` are updated first so the captain follows the wizard rather than this list.

#### RN-30 - Apple Developer portal

**Proposed.**
Register `app.immersiacamera.FilmJournal` with the four capabilities SETUP step 1 lists and App Groups (step 1a), `app.immersiacamera.FilmJournal.Clip` as its App Clip with SETUP step 1a's capabilities, and `group.app.immersiacamera.FilmJournal`; regenerate the provisioning profiles.
The APNs key is team-wide and keeps working, since `APNS_TOPIC` is set per deployment; renaming its label to "Immersia push" is cosmetic, and the `.p8` file moves to `~/Documents/Immersia/`.
The old App IDs and App Group are removed once the new build runs on the captain's iPhone.
Apple never frees a removed bundle ID, which does not matter once the new one is in use.

#### RN-31 - The setup wizard redoes the affected stages

**Proposed.**
The wizard's state moves to `~/.local/state/immersia/`; on first run it moves the old state file if one exists and the new one does not.
It clears the marks of the stages whose values change (`apple-capabilities`, `app-clip`, `cloudflare-r2`, `r2-token`, and any later stage already done) so a rerun redoes only those; `clerk-app` keeps its mark, since redoing it would create a second application, and the wizard asks for the renames of RN-32 and RN-33 first.
It writes `Server.local.xcconfig` and `Backend/worker/wrangler.jsonc` with the new keys and values; `Backend/.env.local` names only the deployment, which does not change.
Its tests cover the move, the cleared marks and the rewrite.

#### RN-32 - Convex

**Proposed.**
Rename the Convex project from `immerse` to `immersia` in the dashboard.
The deployment name `uncommon-clam-816` is assigned by Convex and does not change, so `IMMERSIA_CONVEX_URL` keeps its value.
Set `APNS_TOPIC`, `APPLE_BUNDLE_ID` and `R2_BUCKET` to the new values.

#### RN-33 - Clerk

**Proposed.**
Rename the application to Immersia, replace the registered iOS app with `app.immersiacamera.FilmJournal`, and replace the redirect allowlist entry with `app.immersiacamera.FilmJournal://callback`.
The publishable and secret keys are bound to the Clerk instance, not its name, so they do not change.

#### RN-34 - Cloudflare

**Proposed.**
R2 buckets cannot be renamed.
Create `immersia-pictures`, point the R2 token at it, and delete `immerse-pictures` once it is confirmed empty.
Deploy the Worker as `immersia-join` and delete `immerse-join` if it was ever deployed.
The association file at the join host names the new App IDs.

#### RN-35 - The join host is on immersiacamera.app

**Proposed.**
The join host is `join.immersiacamera.app`, following SETUP step 4's `join.<the operator's domain>`, so a Group Film's link is `https://join.immersiacamera.app/j/<code>`.
It is `IMMERSIA_JOIN_HOST`, it replaces today's placeholder `join.example.com`, and the wizard's `join-host` stage sets it up on Cloudflare.
The apex `immersiacamera.app` stays free for a product site.

### 4.5 Documents

#### RN-40 - Living documents use the new name

**Proposed.**
`README.md`, `AGENTS.md`, `Backend/README.md`, `Backend/SETUP.md`, the task tracker, the evidence map, the acceptance companion, the architecture baseline and `Evidence/NativeApp/manual-validation.md` use Immersia and the new paths.
Links to `github.com/hcho22/Immerse/pull/…` are updated to the renamed repository, although GitHub's redirect keeps the old ones working.

#### RN-41 - Historical documents stay as written

**Proposed.**
PRD 1.5, PRD 2.1, both phone-feedback amendments, the v2 PRD, ADRs 0001 to 0034 and everything under `Evidence/` are not edited, as the package already treats superseded text.
A reader meeting "Immerse" there is pointed to ADR 0035 by the package README.

#### RN-42 - ADR 0035, the glossary and the package

**Proposed.**
ADR 0035 records the rename, the chosen depth and the date, and joins the ADR collection.
`sources/CONTEXT.md` gains a dated note that the product is Immersia.
The package README's "Start here" lists this PRD and ADR 0035, and `2026-09-29-film-camera-experience-v1-documents.zip` is rebuilt so `Scripts/verify-document-package.sh` passes.

### 4.6 Repository and local environment

#### RN-50 - GitHub repository

**Decided** (OQ-5).
Rename `hcho22/Immerse` to `hcho22/Immersia` and update the `origin` remote.
GitHub redirects the old URL for clones, links and the API.

#### RN-51 - Local folders and agent tooling

**Decided** (OQ-5).
After all pull requests have merged and no worktree is in use: rename `~/Developer/Immerse` to `~/Developer/Immersia`, re-register the project in firstmate (`firstmate-private/projects/Immerse` and its test fixtures that name it), remove the old treehouse worktree pools, move the Claude Code project memory folders keyed to the old paths, and delete the old `DerivedData`.
New firstmate branches use the prefix `fm/immersia-`.

### 4.7 Guarding the rename

#### RN-60 - The old name cannot come back

**Proposed.**
A new check, `Scripts/verify-product-name.sh`, fails when `git grep -i immerse` matches any tracked file outside an allowlist: `Evidence/`, the historical documents of RN-41, ADR 0035, this PRD and the package zip.
It runs in `validate-local.sh` and in CI, with a test of its own.
Because "immersia" does not contain "immerse", the check needs no special case for the new name.

## 5. The captain's iPhone

A new bundle ID installs as a different app beside the old one.
Films, captures, the Trial record and any Group Film place in the old install do not move to it.

**Decided** (OQ-4).
Before the first Immersia build is installed, the captain saves anything worth keeping from the old app to Photos, then deletes the old app.
The manual validation plan gains a short section for the rename: install fresh, check the Home Screen label, the App Clip card, Settings' version line, a Trial Film end to end, a Group Film join by link, a saved Group Film picture's name, and the join page and web album in Safari.

## 6. Delivery plan

Four pull requests, each green on its own, in this order:

| Step | Pull request | Contents | Captain's steps |
|---|---|---|---|
| 1 | Documents | This PRD approved, ADR 0035, glossary note, package README, rebuilt zip | Approve |
| 2 | What a person sees | RN-01 to RN-04, with UI and Worker tests | Phone check of copy |
| 3 | Codebase and identifiers | RN-10 to RN-17, RN-20 to RN-26, RN-31, RN-40, RN-60 | RN-30, RN-32 to RN-34 via the wizard, then the section 5 phone pass |
| 4 | Repository and local | RN-50, RN-51 | Approve the GitHub rename |

Step 3 is one pull request because folder, target, module, build setting and bundle ID changes touch the same files, and splitting them would leave `main` naming two products.
It is reviewed as renames first (`git mv`, no content change), then content, in separate commits.
Before step 3 starts, the main checkout's uncommitted scheme changes and the untracked `UI/` folder are committed or set aside, so the folder move is clean.

## 7. Acceptance criteria

1. `Scripts/verify-product-name.sh` passes, in CI and locally.
2. `Scripts/validate-local.sh` passes in every part, and CI is green, with no test passing only through a rerun.
3. `xcodegen generate --spec App/Immersia/project.yml` reproduces the committed project byte for byte.
4. A Release build of the `ImmersiaWithClip` scheme archives, its App Clip is within budget (`verify-app-clip-size.sh`), and it has no testing unlock (`verify-release-excludes-testing-unlock.sh`).
5. The wizard's final check passes: the deployment has every value, `Server.local.xcconfig` sets every `IMMERSIA_*` key that `ServerConfiguration` accepts, and the join host serves an association file naming `<team id>.app.immersiacamera.FilmJournal` and `.Clip`.
6. The section 5 phone pass passes on the captain's iPhone, and the candidate in `manual-validation.md` is re-pinned to the step 3 merge.
7. No screen, message, file name or web page shows "Immerse", checked by RN-60, the UI and Worker tests and the phone pass (the project has no snapshot tests).

## 8. Risks

| Risk | Effect | Mitigation |
|---|---|---|
| A stale `Server.local.xcconfig` with `IMMERSE_*` keys | A build with no server, which looks like a v1 build | RN-13's build failure and RN-31's rewrite |
| Fixtures that record live output with the old name | Script tests that pass on stale data | RN-15 regenerates them; RN-60 flags any left |
| Large diff hides a real change | A behavior change slips in with the rename | Rename-only commits first, then content commits; the check of acceptance criterion 3 |
| Clerk sign-in redirect mismatch | Google sign-in cannot return to the app | RN-33 and the phone pass's sign-in |
| Old Join Codes after RN-26 | Test event links stop working | Delete test events (OC-4) |

## 9. Open checks

- **OC-1** - Is the name Immersia free on the App Store, and is any App Store Connect record already reserved under Immerse?
  If a record exists, its bundle ID is fixed, and a new record is needed for depth C.
- **OC-2** - Does any trademark in the app's category conflict with Immersia?
- **OC-3** - Is `immersiacamera.app` registered to the captain, with its DNS on Cloudflare so the Worker can serve `join.immersiacamera.app` (RN-35)?
  `.app` domains require HTTPS, which the Worker already serves.
  This blocks only the wizard's join-host stage, not the code.
- **OC-4** - Does the development deployment hold any events, guests or pictures worth keeping? Expected: none.
- **OC-5** - Do any Probe or script tests compare live output with files under `Evidence/`? If so, they read old bundle IDs and need a fixture of their own.

## 10. The captain's answers

All five questions were answered on 2026-12-01; none remains open.

| Question | Answer | Where it applies |
|---|---|---|
| **OQ-1** - Which depth: A, B or C? | "full": depth C | Section 3 |
| **OQ-2** - The bundle ID root | "immersiacamera.app": `app.immersiacamera.FilmJournal` and the identifiers built on it | RN-20 to RN-22, RN-24, RN-25, RN-30, RN-33; RN-35 is this PRD's reading for the join host |
| **OQ-3** - Settings' version line | "read it from the app" | RN-01 |
| **OQ-4** - Losing the old install's Films after saving them to Photos | "yes" | Section 5 |
| **OQ-5** - Rename the GitHub repository and the local folder | "yes", last, after step 3 merges | RN-50, RN-51 |
