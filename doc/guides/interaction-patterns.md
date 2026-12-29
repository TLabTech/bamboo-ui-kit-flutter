# Interaction Patterns

> **Snippet conventions:** `context` is a `BuildContext` in `build()`; `theme` is
> `TThemeProvider.of(context)` (same as `context.watch<TThemeManager>().state`); import
> `package:material_ui/material_ui.dart` and `package:flutter_bamboo_ui_kit/core.dart`.
> Controllers should live in a `StatefulWidget` and be disposed.

## Button Interactions

```dart
final theme = TThemeProvider.of(context);

// Primary CTA
TButtonPrimary(
  text: 'Save',
  onPressed: () { /* Handle action */ },
  loading: false,
  longPressDuration: const Duration(seconds: 3),
);

// Loading state — onPressed is ignored while loading == true
TButtonPrimary(
  text: 'Submitting',
  loading: true,
  loadingColor: theme.primaryForeground,
  onPressed: () {},
);
```

**Pattern**: Immediate feedback with disabled/loading state during async operations.

## Form Input Interactions

```dart
final theme = TThemeProvider.of(context);

TTextField(
  hintText: 'Enter email',
  controller: controller, // TextEditingController from State
  onChange: (value) { /* Handle change */ },
  focusedBorderColor: theme.primary,
  leading: const Icon(Icons.mail_outline),
  actionWidget: const Icon(Icons.clear),
  onLeadingPressed: () {},
  onActionPressed: () {},
);
```

**Pattern**: Visual feedback on focus, optional leading/trailing icons, error via `errorMessage`.

## Selection Interactions

```dart
// Single selection — parent owns the state
TRadioGroup<String>(
  label: 'Option',
  values: const ['Option 1', 'Option 2'],
  items: const ['Option 1', 'Option 2'],
  selectedValue: selected,
  onChanged: (value) {
    setState(() => selected = value);
  },
);

// Multi-selection
TCheckBoxGroup(
  label: 'Interests',
  items: const ['News', 'Sports', 'Tech'],
  initialValues: const ['Tech'],
  onChanged: (items) { /* Handle selection */ },
);

// Dropdown search
TDropdownSearch<String>(
  hint: 'Select option',
  list: const ['Option A', 'Option B'],
  value: selected,
  textEditingController: TextEditingController(),
  displayText: (item) => item,
  onChanged: (item) { /* Handle change */ },
);
```

**Pattern**: Clear visual indication of selection state; parent manages state.

## Navigation Interactions

```dart
// Tabs — requires a TabController (dispose it in State.dispose)
TTabs(
  controller: tabController,
  tabs: const ['Tab 1', 'Tab 2'],
  onTabSelected: (index) { /* Handle tab change */ },
);

// Breadcrumb navigation
TBreadcrumbs(
  items: [
    TBreadcrumbItem(label: 'Home', onTap: () {}),
    TBreadcrumbItem(label: 'Category', onTap: () {}),
  ],
);

// Bottom navigation
TBottomNavigation(
  tabs: [
    TBottomNavigationItem(
      screen: const HomeScreen(),
      activeIcon: const Icon(Icons.home),
      title: 'Home',
    ),
  ],
  navBarBuilder: (config) => TNavbarStyle.fixed4(context, config, null),
  onTabChanged: (index) { /* Handle tab change */ },
);
```

**Pattern**: Persistent state and visual hierarchy for navigation.

## Modal/Overlay Interactions

```dart
// Dialog
showDialog(
  context: context,
  builder: (_) => TDialog(
    title: 'Confirm Action',
    content: 'Are you sure?',
    direction: Axis.horizontal,
    onPositivePressed: () => Navigator.pop(context),
    onNegativePressed: () => Navigator.pop(context),
  ),
);

// Alert notification
TAlert.destructive(
  title: 'Error occurred',
  subtitle: 'Something went wrong',
);
```

**Pattern**: Clear action hierarchy, dismissible or confirming.

## Loading States

```dart
final theme = TThemeProvider.of(context);

// Progress bar
TProgress(
  value: 0.75,
  backgroundColor: theme.border,
  color: theme.primary,
);

// Stepper (multi-step)
TStepper(currentStep: 1, totalSteps: 4);
```

**Pattern**: Clear progress indication for long operations.

## General Principles

| Principle | Implementation |
|-----------|-----------------|
| **Feedback** | Visual change on interaction (color, scale, shadow) |
| **Disabled State** | Reduced opacity or muted colors; disable via `onPressed: null` / `isEnabled: false` |
| **Loading State** | Spinner/disabled actions/clear messaging (`loading: true`) |
| **Error State** | Destructive color and error text (`errorMessage`, `error`, `isError: true`) |
| **Success State** | `TAlert.primary` or success tokens (`theme.success`) |
| **Hover/Focus** | Highlight, shadow, or border change |
