# Best Practices

> **Conventions for all snippets in this documentation**
>
> - `context` is a valid `BuildContext` inside a widget `build` method.
> - `theme` is the active Bamboo theme: `final theme = TThemeProvider.of(context);`
>   (equivalent to `context.watch<TThemeManager>().state`).
> - Import `package:material_ui/material_ui.dart` (not `flutter/material.dart`) for `MaterialApp`,
>   `Scaffold`, `Icons`, `Colors`, and other Material types, plus
>   `package:flutter_bamboo_ui_kit/core.dart` for Bamboo components/tokens.
> - `Assets` is your app's generated asset class (e.g. `flutter_gen`). Replace it with your own asset
>   constants where used.
> - The kit requires Dart `^3.13.0` and Flutter `>=3.47.0`. Use `TThemeProvider.of(context)` or
>   `context.watch<TThemeManager>().state` only below `BlocProvider<TThemeManager>` and
>   `TThemeProvider`.

## Always Use Theme Colors

❌ Avoid hardcoding colors:
```dart
Container(color: Color(0xFF00D89C))
```

✅ Use theme-aware colors:
```dart
Container(color: theme.primary)
Container(color: HexColor(primary500))
```

## Semantic Component Usage

❌ Don't override component variants:
```dart
TButtonPrimary(
  text: "Delete",
  backgroundColor: Colors.red,
  onPressed: () {},
)
```

✅ Use the appropriate variant:
```dart
TButtonDestructive(text: "Delete", onPressed: () {})
```

## Consistent Spacing

❌ Arbitrary padding:
```dart
Padding(padding: EdgeInsets.all(13), child: Child())
```

✅ Use the consistent spacing scale:
```dart
Padding(padding: const EdgeInsets.all(16), child: Child()) // md
Padding(padding: const EdgeInsets.all(24), child: Child()) // lg
```

Use 4, 8, 16, 24, 32, 48 (8px base). See [Spacing](../foundation/spacing.md).

## Font Styling

❌ Manual text style creation:
```dart
Text('Headline', style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold))
```

✅ Use the TFont system:
```dart
Text('Headline', style: TFontBold.headline(context))
```

## Component Composition

❌ Deeply nested widgets:
```dart
Scaffold(
  body: SingleChildScrollView(
    child: Column(children: [...]),
  ),
)
```

✅ Keep the component hierarchy clean:
```dart
Scaffold(
  appBar: THeader(title: 'Page'),
  body: ListView(children: [...]),
)
```

## Common Patterns

### Loading State UI

```dart
class FormScreen extends StatefulWidget {
  const FormScreen({super.key});

  @override
  State<FormScreen> createState() => _FormScreenState();
}

class _FormScreenState extends State<FormScreen> {
  final _emailController = TextEditingController();
  bool isLoading = false;

  @override
  void dispose() {
    _emailController.dispose();
    super.dispose();
  }

  Future<void> handleSubmit() async {
    setState(() => isLoading = true);
    try {
      await submitForm();
    } finally {
      if (mounted) setState(() => isLoading = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        TTextField(
          controller: _emailController,
          hintText: 'Email',
          enabled: !isLoading,
          onChange: (value) {},
        ),
        const SizedBox(height: 16),
        TButtonPrimary(
          text: 'Submit',
          loading: isLoading,
          onPressed: isLoading ? null : handleSubmit,
        ),
      ],
    );
  }
}
```

### Responsive Layout

```dart
class ResponsiveScreen extends StatelessWidget {
  const ResponsiveScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final isMobile = MediaQuery.of(context).size.width < 600;
    final emailController = TextEditingController();

    return Scaffold(
      appBar: THeader(title: 'Responsive'),
      body: Padding(
        padding: EdgeInsets.all(isMobile ? 16 : 24),
        child: Column(
          children: [
            TTextField(
              controller: emailController,
              hintText: 'Name',
              onChange: (value) {},
            ),
            SizedBox(height: isMobile ? 16 : 24),
            TButtonPrimary(text: 'Submit', onPressed: () {}),
          ],
        ),
      ),
    );
  }
}
```

> In production, hold controllers in a `StatefulWidget` and dispose them; the compact
> `StatelessWidget` above is only illustrative.

### Theme-Aware Styling

```dart
class ThemeAwareWidget extends StatelessWidget {
  const ThemeAwareWidget({super.key});

  @override
  Widget build(BuildContext context) {
    final theme = TThemeProvider.of(context);

    return Container(
      color: theme.background,
      child: Column(
        children: [
          Container(
            decoration: BoxDecoration(
              color: theme.primary,
              borderRadius: BorderRadius.circular(12),
              boxShadow: [
                TShadow.shadowM(color: theme.primary.withValues(alpha: 0.2)),
              ],
            ),
            child: Text(
              'Primary Section',
              style: TFontBold.headline(context).copyWith(
                color: theme.primaryForeground,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
```

## Performance Tips

1. **Use `const` constructors** where possible.
2. **Scope rebuilds**: watch `TThemeManager` only in widgets that need theme changes.
3. **Lazy-load images**: use cached network images for remote avatars/lists.
4. **Dispose controllers**: reuse `TextEditingController`/`FocusNode` and dispose them.
5. **Use `ListView.builder`** for long lists instead of building all children eagerly.

## Accessibility

### Color Contrast

Aim for WCAG AA:
- Normal text: 4.5:1 contrast ratio minimum.
- Large text: 3:1 contrast ratio minimum.

Check custom color overrides against `theme.*` tokens; use `TTheme` semantic tokens where possible.

### Semantics

- Provide semantic labels for icon-only controls (e.g. `Tooltip`/`Semantics` around icon buttons).
- Label form fields via `labelText`/`hintText` and surface errors via `errorMessage`.
- Keep touch targets at least 48×48 dp.

### Dark Mode

All components adapt through `TTheme`; verify custom hardcoded colors or `HexColor` overrides in both
light and dark mode.
