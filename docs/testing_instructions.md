# Testing Instructions

## Static checks

```bash
melos analyze
```

## Unit tests

```bash
melos test
```

## Firebase emulators

```bash
firebase emulators:start
```

## Recommended test suites

- Domain layer: entity and use-case tests
- Data layer: repository adapter tests
- Presentation: widget tests for home, cart, checkout, order tracking
- End-to-end: integration tests for auth, checkout and delivery flow
