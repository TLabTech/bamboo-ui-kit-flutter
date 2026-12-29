# Shadows

Three predefined shadow levels for depth and hierarchy, provided by `TShadow` (`core.dart`).
Each helper returns a `BoxShadow` and accepts an optional `color` (default `#F1F5F9`).

```dart
// Shadow Small (UI elements, cards)
TShadow.shadowS(color: color) // Offset: (0, 4), Blur: 4px

// Shadow Medium (modals, elevated buttons)
TShadow.shadowM(color: color) // Offset: (0, 8), Blur: 8px

// Shadow Large (floating components, top-level overlays)
TShadow.shadowL(color: color) // Offset: (0, 16), Blur: 16px
```

## Usage

```dart
final theme = TThemeProvider.of(context);

Container(
  decoration: BoxDecoration(
    borderRadius: BorderRadius.circular(12),
    boxShadow: [TShadow.shadowM()], // Default color: #F1F5F9
  ),
  child: const SizedBox(height: 48),
);

// With custom color
Container(
  decoration: BoxDecoration(
    boxShadow: [
      TShadow.shadowL(color: theme.primary.withValues(alpha: 0.2)),
    ],
  ),
  child: const SizedBox(height: 48),
);
```

`TContainerWBoxDecoration` (from `core.dart`) applies `TShadow.shadowM()` by default and accepts an
optional `boxShadow` override:

```dart
TContainerWBoxDecoration(
  width: 120,
  height: 60,
  backgroundColor: theme.card,
  boxShadow: TShadow.shadowS(),
  child: Center(
    child: Text(
      'Card',
      style: TFontRegular.body(context).copyWith(color: theme.cardForeground),
    ),
  ),
);
```
