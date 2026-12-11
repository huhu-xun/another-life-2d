# Another Life 2D

A free, open-source 2D life-simulation game prototype built with Godot 4.

## Current milestone

- Landscape mobile prototype with a neighborhood scene.
- Touch joystick on the left and an interaction button on the right.
- Basic player movement, homes, a corner shop, community building, trees, and pedestrians.
- Android arm64 debug APK build through GitHub Actions.

This is an early playable foundation, not the complete life-simulation game yet. Character customization, interiors, jobs, relationships, autonomous NPC schedules, weather, seasons, and persistent saves will be developed in later milestones.

## Build

Push to `main` or manually start **Build Android APK** from the Actions tab. The workflow uses a standard GitHub-hosted runner and uploads the debug APK as a 7-day artifact when the build succeeds.

The project uses Godot 4.7.2 stable. No paid API, external game server, or third-party build service is required.

## Install

Download `AnotherLife-debug-apk` from a successful Actions run, extract the APK, and install it on an Android device. This is a debug build for testing.

## License

The project source is public. Art and code added later should use licenses compatible with redistribution.
