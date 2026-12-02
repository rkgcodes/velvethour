# Velvet Hours iOS starter

A native SwiftUI first pass based on the Velvet Hours couples-game context: The Golden Die and a two-player Truth / Dare / Stare card mode.

## Virtual testing from Windows

This project includes a Codemagic workflow for an unsigned iOS Simulator build. It does not require your own Mac or iPhone.

1. Keep codemagic.yaml and the VelvetHours.xcodeproj bundle at the repository root. The Swift files belong in the VelvetHours folder.
2. Create/sign in to Codemagic, connect that GitHub repository, and add it as an app.
3. Start the velvet-hours-simulator workflow.
4. When the build completes, use Quick Launch beside the .app artifact to open the app in Codemagic’s browser simulator.

Codemagic builds the iOS Simulator .app in its cloud environment and provides browser preview for supported artifacts. This project is not an IPA; an IPA is for device distribution and is not needed for simulator preview. Service account and plan limits may apply.

## Included

- Velvet and gold home screen with two game modes.
- Random Golden Die prompts with turn count and animation.
- 48 shuffled Truth, Dare, and Stare prompts; pass controls.
- Consent-forward wording; no account, network, or external package in the app.

The APK binary could not be inspected in this environment, so this is a first-pass interpretation rather than a screen-accurate port. Send screenshots or Android source to refine the match.
