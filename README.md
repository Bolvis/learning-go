# Learning Go 🐹✨

A **colorful, playful app for learning to program**, starting with Go and
built to grow into other languages. It is inspired by the joyful feel of
Swift Playgrounds, but it is **not Mac-only**: it is written in Flutter and
runs on Windows, Linux, macOS, Android, iOS and the web.

> Status: early. The project structure, guidelines and architecture
> decisions are in place; features come next.

## Getting started

1. Install Flutter (stable): <https://docs.flutter.dev/get-started/install>
2. Run it:

   ```sh
   flutter pub get
   flutter run            # pick a device, e.g. -d linux / -d chrome
   ```

## Quality gates (also run in CI)

```sh
dart format .
flutter analyze --fatal-infos
flutter test
```

## Documentation

- 📐 [Architecture Decision Records](docs/adr/README.md): *why* things are the way they are
- 📏 [Development guidelines](docs/guidelines/README.md): *how* to write code here
- 🤖 [AGENTS.md](AGENTS.md): instructions for AI coding assistants
  (setup per <https://docs.flutter.dev/ai/get-started>)
- 🤝 [CONTRIBUTING.md](CONTRIBUTING.md)

## License

[MIT](LICENSE) © Bolvis
