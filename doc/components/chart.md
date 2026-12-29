# Charts

## Overview

Bamboo provides thin, themed wrappers around `syncfusion_flutter_charts` for common chart types:
line, line-area, bar, grouped bar, pie, and doughnut. Use these wrappers rather than raw Syncfusion
widgets so styling, legends, and option menus stay consistent.

## Features

- Six chart widgets with a shared card-style container (`title`, optional `optionTap`, height 300).
- Built-in legends and optional overflow option button.
- Theme-aware card background/border/text colors.
- Typed data models for each chart family.

## When to Use

- Use line/area charts for trends over time, bar/grouped bar for category comparisons, and
  pie/doughnut for part-to-whole breakdowns.
- Avoid pie/doughnut charts with many slices or values without a clear total.
- Avoid placing charts in very small containers; they need room for labels and legends.

## Import

```dart
import 'package:flutter_bamboo_ui_kit/core.dart';
import 'package:material_ui/material_ui.dart';
```

> Snippets assume `context` is a `BuildContext` inside `build()` and `theme` is
> `TThemeProvider.of(context)`. See [Documentation index](../README.md#read-this-first-humans-and-ai).

## API

All six chart widgets accept:

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `title` | `String` | required | Chart title in the card header. |
| `data` | chart-specific list | required | Data points/series. |
| `optionTap` | `VoidCallback?` | `null` | Called when the header option icon is tapped. |
| `showOption` | `bool` | `true` | Shows the `more_horiz` option button. |
| `showLegends` | `bool` | `true` | Shows the legend. |
| `height` | `double?` | `300` | Chart body height. |

Widget-specific data and parameters:

| Widget | Data parameter | Extra parameters |
| --- | --- | --- |
| `TLineChart` | `List<List<LineChartData>> data` | `legendLabels: List<LegendLabel>?` |
| `TLineAreaChart` | `List<List<LineChartData>> data` | `legendLabels: List<LegendLabel>?` |
| `TBarChart` | `List<ChartData> data` | `direction: Axis.horizontal` (default), `barColor` |
| `TGroupBarChart` | `List<ChartSeriesData> seriesList` | `direction: Axis.horizontal` (default) |
| `TPieChart` | `List<PieChartData> data` | — |
| `TDoughnutChart` | `List<DoughnutChartData> data` | — |

### Data models

| Model | Fields |
| --- | --- |
| `LineChartData({required x, required y, required color})` | `String x`, `double y`, `Color color` |
| `LegendLabel({required label, required color})` | `String label`, `Color color` |
| `ChartData(label, value)` | `String label`, `double value` |
| `ChartSeriesData({required label, required data, required color})` | `String label`, `List<ChartData> data`, `Color color` |
| `PieChartData({required label, value, color, labelColor?, valueColor?})` | `String label`, `double value`, `Color color`, optional label/value colors |
| `DoughnutChartData({required label, required value, required color})` | `String label`, `double value`, `Color color` |

## Usage Example

```dart
TBarChart(
  title: 'Monthly revenue',
  optionTap: () {},
  data: [
    ChartData('Jan', 42),
    ChartData('Feb', 58),
    ChartData('Mar', 35),
  ],
);
```

## Variants

### Line chart

```dart
TLineChart(
  title: 'Active users',
  legendLabels: [
    LegendLabel(label: 'Mobile', color: theme.primary),
    LegendLabel(label: 'Web', color: theme.secondary),
  ],
  data: [
    [
      LineChartData(x: 'Mon', y: 10, color: theme.primary),
      LineChartData(x: 'Tue', y: 14, color: theme.primary),
    ],
    [
      LineChartData(x: 'Mon', y: 7, color: theme.secondary),
      LineChartData(x: 'Tue', y: 9, color: theme.secondary),
    ],
  ],
);
```

### Grouped bar chart

```dart
TGroupBarChart(
  title: 'Quarterly sales',
  seriesList: [
    ChartSeriesData(
      label: '2025',
      color: theme.primary,
      data: [ChartData('Q1', 30), ChartData('Q2', 45)],
    ),
    ChartSeriesData(
      label: '2026',
      color: theme.secondary,
      data: [ChartData('Q1', 38), ChartData('Q2', 52)],
    ),
  ],
);
```

### Pie / doughnut chart

```dart
TPieChart(
  title: 'Traffic sources',
  data: [
    PieChartData(label: 'Direct', value: 60, color: theme.primary),
    PieChartData(label: 'Referral', value: 40, color: theme.secondary),
  ],
);
```

## Behavior & States

- Charts are display-only; they do not expose selection callbacks beyond `optionTap`.
- `showOption: false` removes the header `more_horiz` button.
- `showLegends: false` hides the legend area.
- The chart is wrapped in a bordered card using `theme.background` / `theme.border`.
- Syncfusion charts handle empty data internally; still guard against empty lists when computing
  totals or labels.

## Accessibility

- Charts are visual; pair each chart with a textual summary or data table for screen-reader users.
- Ensure series colors have sufficient contrast against the card background in light and dark mode.
- Keep titles descriptive; avoid relying only on color to distinguish series; legends provide labels.

## Related Components

- [Progress](progress.md) — single-value completion indicators.
- [Tile](tile.md) — summary metrics or list of data points.
- [Title Section](title_section.md) — section header above a dashboard chart.

## UI Preview

Run `example/lib/chart/chart_screen.dart` and the per-type screens under `example/lib/chart/`
(`bar_chart_screen.dart`, `line_chart_screen.dart`, `pie_chart_screen.dart`,
`doughnut_chart_screen.dart`). No preview GIF is committed under `doc/assets/chart/` yet.
