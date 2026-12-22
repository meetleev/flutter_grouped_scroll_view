# grouped_scroll_view

[![Pub Version](https://img.shields.io/pub/v/grouped_scroll_view.svg?style=flat-square)](https://pub.dev/packages/grouped_scroll_view)
[![Pub Points](https://img.shields.io/pub/points/grouped_scroll_view?style=flat-square)](https://pub.dev/packages/grouped_scroll_view/score)
[![Pub Likes](https://img.shields.io/pub/likes/grouped_scroll_view?style=flat-square)](https://pub.dev/packages/grouped_scroll_view)
[![Platform Support](https://img.shields.io/badge/platform-android%20%7C%20ios%20%7C%20web%20%7C%20macos%20%7C%20windows%20%7C%20linux-blue.svg?style=flat-square)](https://pub.dev/packages/grouped_scroll_view)
[![License](https://img.shields.io/badge/license-Apache%202.0-green.svg?style=flat-square)](LICENSE)

A **Flutter grouped ListView & GridView** package with **sticky headers**, **section headers & footers**, **custom sorting**, and built-in **checkbox / radio multi-select** support — built purely on `package:flutter/widgets.dart` with zero Material/Cupertino dependency.

Pass a flat `List<T>` and an `itemGrouper`, and render it as a sliver-based grouped `ListView`, separated list, or `GridView` across Android, iOS, Web (Wasm-ready), macOS, Windows, and Linux.

## Preview

<table>
    <tr>
        <td><img width="130px" src="https://github.com/meetleev/static_resources/raw/main/grouped_scroll_view/grouped_grid.gif" alt="Flutter grouped GridView with sticky headers"/></td>
        <td><img width="130px" src="https://github.com/meetleev/static_resources/raw/main/grouped_scroll_view/grouped_list.gif" alt="Flutter grouped ListView with sticky headers"/></td>
        <td><img width="130px" src="https://github.com/meetleev/static_resources/raw/main/grouped_scroll_view/grid_toggle_edit.gif" alt="Flutter grouped GridView edit mode multi-select"/></td>
        <td><img width="130px" src="https://github.com/meetleev/static_resources/raw/main/grouped_scroll_view/list_toggle_edit.gif" alt="Flutter grouped ListView edit mode multi-select"/></td>
    </tr>
    <tr>
        <td><img width="130px" src="https://github.com/meetleev/static_resources/raw/main/grouped_scroll_view/grouped_grid_checkbox.gif" alt="Flutter grouped GridView with checkbox selection"/></td>
        <td><img width="130px" src="https://github.com/meetleev/static_resources/raw/main/grouped_scroll_view/grouped_list_radio.gif" alt="Flutter grouped ListView with radio single selection"/></td>
        <td><img width="130px" src="https://github.com/meetleev/static_resources/raw/main/grouped_scroll_view/grid_checkbox.gif" alt="Flutter GridView with checkbox multi-select"/></td>
        <td><img width="130px" src="https://github.com/meetleev/static_resources/raw/main/grouped_scroll_view/list_radio.gif" alt="Flutter ListView with radio single select"/></td>
    </tr>
</table>

## Features

* **Sticky section headers & section footers** powered by `sliver_tools` (`SliverPinnedHeader` / `MultiSliver`).
* **ListView, separated list, and GridView** constructors sharing a single API (`GroupedScrollView.list`, `GroupedScrollView.grid`, and default `GroupedScrollView`).
* **Custom grouping & sorting** via `itemGrouper`, `stickyHeaderSorter`, and non-mutating `itemsSorter`.
* **Scroll view header & footer** (`headerBuilder`, `footerBuilder`) that render consistently even when `data` is empty.
* **Inner `padding` & `indexedItemBuilder`** — add `SliverPadding` around content and access per-group indices (or overall list indices when ungrouped) directly in the builder.
* **Built-in checkbox & radio selection** (`GroupedScrollViewWithToggle`) with `toggleEnabled`, `toggleSelectable`, `allowEmpty`, `isStacked`, `absorbChildPointer`, and `GroupedToggleController` (`selected`, `unselected`, `radioSelected`, `clear`).
* **Lightweight & cross-platform** — pure `flutter/widgets.dart`, all 6 Flutter platforms, Dart 3 (`>=3.4.0`), Flutter `>=3.22.0`, and Wasm-ready.

## Use Cases

* **Photo or media gallery grouped by date** with sticky month/day headers and multi-select edit mode.
* **Alphabetical contacts directory** with pinned A–Z section headers and separators.
* **Chat messages or activity feed grouped by day** inside a single sliver scroll view.
* **Multi-select or single-select picker** in a grid or list using `checkbox` or `radio` mode.

## Getting Started

Add the package to your `pubspec.yaml`:

```yaml
dependencies:
  grouped_scroll_view: ^0.3.0
```

## Usage

### Grouped GridView with sticky headers

```dart
GroupedScrollView.grid(
  padding: const EdgeInsets.all(8),
  gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
    mainAxisSpacing: 5,
    crossAxisSpacing: 5,
    crossAxisCount: widget.crossAxisCount,
  ),
  groupedOptions: GroupedScrollViewOptions(
    itemGrouper: (Person person) => person.birthYear,
    stickyHeaderBuilder: (BuildContext context, int year, int groupedIndex) =>
        Container(
      color: Colors.white,
      padding: const EdgeInsets.all(8),
      constraints: const BoxConstraints.tightFor(height: 30),
      child: Text(
        '$year',
        style: const TextStyle(fontWeight: FontWeight.bold),
      ),
    ),
  ),
  itemBuilder: (BuildContext context, Person item) {
    return Container(
      color: Colors.lightGreen,
      padding: const EdgeInsets.all(8),
      constraints: const BoxConstraints.tightFor(width: 100),
      child: Center(
        child: Text(
          item.name,
          style: const TextStyle(fontWeight: FontWeight.bold),
        ),
      ),
    );
  },
  data: DataCache.instance.persons,
  headerBuilder: (BuildContext context) => const Column(
    children: [
      Divider(thickness: 5),
      Center(
        child: Text(
          'CustomHeader',
          style: TextStyle(fontWeight: FontWeight.bold),
        ),
      ),
      Divider(thickness: 5),
    ],
  ),
  footerBuilder: (BuildContext context) => const Column(
    children: [
      Divider(thickness: 5),
      Center(
        child: Text(
          'CustomFooter',
          style: TextStyle(fontWeight: FontWeight.bold),
        ),
      ),
      Divider(thickness: 5),
    ],
  ),
);
```

### Grouped ListView with sticky headers

```dart
GroupedScrollView.list(
  groupedOptions: GroupedScrollViewOptions(
    itemGrouper: (Person person) => person.birthYear,
    stickyHeaderBuilder: (BuildContext context, int year, int groupedIndex) =>
        Container(
      color: Colors.white,
      padding: const EdgeInsets.all(8),
      constraints: const BoxConstraints.tightFor(height: 30),
      child: Text(
        '$year',
        style: const TextStyle(fontWeight: FontWeight.bold),
      ),
    ),
  ),
  itemBuilder: (BuildContext context, Person item) {
    return Container(
      constraints: const BoxConstraints.expand(height: 35),
      child: Column(
        children: [
          Container(
            constraints: const BoxConstraints.expand(height: 30),
            color: Colors.lightGreen,
            child: Center(
              child: Text(
                item.name,
                style: const TextStyle(fontWeight: FontWeight.bold),
              ),
            ),
          ),
        ],
      ),
    );
  },
  data: DataCache.instance.persons,
  headerBuilder: (BuildContext context) => const Column(
    children: [
      Divider(thickness: 5),
      Center(
        child: Text(
          'CustomHeader',
          style: TextStyle(fontWeight: FontWeight.bold),
        ),
      ),
      Divider(thickness: 5),
    ],
  ),
  footerBuilder: (BuildContext context) => const Column(
    children: [
      Divider(thickness: 5),
      Center(
        child: Text(
          'CustomFooter',
          style: TextStyle(fontWeight: FontWeight.bold),
        ),
      ),
      Divider(thickness: 5),
    ],
  ),
);
```

### Using `padding` and `indexedItemBuilder`

```dart
GroupedScrollView.list(
  padding: const EdgeInsets.all(8),
  data: items,
  indexedItemBuilder: (BuildContext context, T item, int index) {
    // index is the per-group index when groupedOptions is provided,
    // or the overall list index otherwise.
    return Text('$index: $item');
  },
);
```

### Checkbox or radio multi-select (`GroupedScrollViewWithToggle`)

Set `toggleEnabled: true` to enable selection mode:

```dart
final controller = GroupedToggleController(
  onToggleChanged: (int idx, bool selected) {
    // idx is the item's index in `data`.
  },
  toggleStyle: const GroupedToggleStyle(
    toggleType: GroupedToggleType.checkbox,
    allowEmpty: true,
    isStacked: true,
  ),
);

GroupedScrollViewWithToggle.grid(
  data: items,
  gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
    crossAxisCount: 3,
  ),
  itemBuilder: (BuildContext context, T item) {
    return /* item widget */;
  },
  toggleController: controller,
  toggleEnabled: true,
);

// Dispose when done
controller.dispose();
```

## API Overview

| Class | Key Properties | Description |
| --- | --- | --- |
| `GroupedScrollView` | `data`, `itemBuilder` / `indexedItemBuilder`, `padding`, `groupedOptions`, `itemsSorter`, `separatorBuilder`, `gridDelegate`, `headerBuilder`, `footerBuilder` | Sliver-based grouped or ungrouped `ListView` / `GridView`. |
| `GroupedScrollViewOptions` | `itemGrouper`, `stickyHeaderBuilder`, `sectionFooterBuilder`, `stickyHeaderSorter` | `const` configuration for grouping, pinning headers, sorting groups, and section footers. |
| `GroupedScrollViewWithToggle` | `toggleController`, `toggleEnabled`, `toggleSelectable`, `itemSelectedBuilder` (+ all `GroupedScrollView` options) | Adds checkbox (multi-select) or radio (single-select) mode on top of `GroupedScrollView`. |
| `GroupedToggleController` | `selectedIndexes`, `toggleStyle`, `onToggleChanged`, `onTogglePressed`, `selected()`, `unselected()`, `radioSelected()`, `clear()` | Manages selected indices in `data` and notifies listeners on changes. |
| `GroupedToggleStyle` | `toggleType`, `toggleAlignment`, `absorbChildPointer`, `isStacked`, `allowEmpty` | Customizes toggle behavior and overlay layout. |
