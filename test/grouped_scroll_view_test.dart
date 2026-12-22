import 'package:flutter/widgets.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:grouped_scroll_view/grouped_scroll_view.dart';

class _TestItem {
  final String name;
  final int group;

  const _TestItem(this.name, this.group);
}

int _topLevelGrouper(_TestItem item) => item.group;

Widget _topLevelStickyHeader(
  BuildContext context,
  int header,
  int groupedIndex,
) =>
    Text('G$header');

Widget _wrap(Widget child) {
  return Directionality(
    textDirection: TextDirection.ltr,
    child: child,
  );
}

void main() {
  const sampleItems = [
    _TestItem('A1', 1),
    _TestItem('A2', 1),
    _TestItem('B1', 2),
    _TestItem('B2', 2),
    _TestItem('B3', 2),
  ];

  group('GroupedScrollView itemBuilder and indexedItemBuilder', () {
    testWidgets('list normal mode with itemBuilder', (tester) async {
      await tester.pumpWidget(
        _wrap(
          GroupedScrollView<_TestItem, int>.list(
            data: sampleItems,
            itemBuilder: (context, item) => Text(item.name),
          ),
        ),
      );

      for (final item in sampleItems) {
        expect(find.text(item.name), findsOneWidget);
      }
    });

    testWidgets('grid normal mode with itemBuilder', (tester) async {
      await tester.pumpWidget(
        _wrap(
          GroupedScrollView<_TestItem, int>.grid(
            data: sampleItems,
            gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
              crossAxisCount: 2,
              mainAxisExtent: 60,
            ),
            itemBuilder: (context, item) => Text(item.name),
          ),
        ),
      );

      for (final item in sampleItems) {
        expect(find.text(item.name), findsOneWidget);
      }
    });

    testWidgets('list normal mode with indexedItemBuilder', (tester) async {
      await tester.pumpWidget(
        _wrap(
          GroupedScrollView<_TestItem, int>.list(
            data: sampleItems,
            indexedItemBuilder: (context, item, index) =>
                Text('${item.name}:$index'),
          ),
        ),
      );

      expect(find.text('A1:0'), findsOneWidget);
      expect(find.text('A2:1'), findsOneWidget);
      expect(find.text('B1:2'), findsOneWidget);
      expect(find.text('B2:3'), findsOneWidget);
      expect(find.text('B3:4'), findsOneWidget);
    });

    testWidgets(
        'list grouped mode with separatorBuilder and indexedItemBuilder',
        (tester) async {
      await tester.pumpWidget(
        _wrap(
          GroupedScrollView<_TestItem, int>.list(
            data: sampleItems,
            groupedOptions: GroupedScrollViewOptions(
              itemGrouper: (item) => item.group,
              stickyHeaderBuilder: (context, header, groupedIndex) =>
                  Text('G$header'),
            ),
            separatorBuilder: (context, index) => Text('sep:$index'),
            indexedItemBuilder: (context, item, index) =>
                Text('${item.name}:$index'),
          ),
        ),
      );

      expect(find.text('G1'), findsOneWidget);
      expect(find.text('A1:0'), findsOneWidget);
      expect(find.text('A2:1'), findsOneWidget);
      expect(find.text('G2'), findsOneWidget);
      expect(find.text('B1:0'), findsOneWidget);
      expect(find.text('B2:1'), findsOneWidget);
      expect(find.text('B3:2'), findsOneWidget);
      expect(find.text('sep:0'), findsNWidgets(2));
      expect(find.text('sep:1'), findsOneWidget);
    });

    testWidgets('grid grouped mode with indexedItemBuilder', (tester) async {
      await tester.pumpWidget(
        _wrap(
          GroupedScrollView<_TestItem, int>.grid(
            data: sampleItems,
            gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
              crossAxisCount: 2,
              mainAxisExtent: 60,
            ),
            groupedOptions: GroupedScrollViewOptions(
              itemGrouper: (item) => item.group,
              stickyHeaderBuilder: (context, header, groupedIndex) =>
                  Text('G$header'),
            ),
            indexedItemBuilder: (context, item, index) =>
                Text('${item.name}:$index'),
          ),
        ),
      );

      expect(find.text('A1:0'), findsOneWidget);
      expect(find.text('A2:1'), findsOneWidget);
      expect(find.text('B1:0'), findsOneWidget);
      expect(find.text('B2:1'), findsOneWidget);
      expect(find.text('B3:2'), findsOneWidget);
    });

    test('constructor assertions enforce exactly one item builder', () {
      expect(
        () => GroupedScrollView<_TestItem, int>(data: sampleItems),
        throwsAssertionError,
      );
      expect(
        () => GroupedScrollView<_TestItem, int>(
          data: sampleItems,
          itemBuilder: (context, item) => const SizedBox.shrink(),
          indexedItemBuilder: (context, item, index) => const SizedBox.shrink(),
        ),
        throwsAssertionError,
      );
      expect(
        () => GroupedScrollView<_TestItem, int>.list(data: sampleItems),
        throwsAssertionError,
      );
      expect(
        () => GroupedScrollView<_TestItem, int>.list(
          data: sampleItems,
          itemBuilder: (context, item) => const SizedBox.shrink(),
          indexedItemBuilder: (context, item, index) => const SizedBox.shrink(),
        ),
        throwsAssertionError,
      );
      expect(
        () => GroupedScrollView<_TestItem, int>.grid(
          data: sampleItems,
          gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
            crossAxisCount: 2,
          ),
        ),
        throwsAssertionError,
      );
      expect(
        () => GroupedScrollView<_TestItem, int>.grid(
          data: sampleItems,
          gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
            crossAxisCount: 2,
          ),
          itemBuilder: (context, item) => const SizedBox.shrink(),
          indexedItemBuilder: (context, item, index) => const SizedBox.shrink(),
        ),
        throwsAssertionError,
      );

      expect(
        () => GroupedScrollViewWithToggle<_TestItem, int>(data: sampleItems),
        throwsAssertionError,
      );
      expect(
        () => GroupedScrollViewWithToggle<_TestItem, int>(
          data: sampleItems,
          itemBuilder: (context, item) => const SizedBox.shrink(),
          indexedItemBuilder: (context, item, index) => const SizedBox.shrink(),
        ),
        throwsAssertionError,
      );
      expect(
        () => GroupedScrollViewWithToggle<_TestItem, int>.list(
          data: sampleItems,
        ),
        throwsAssertionError,
      );
      expect(
        () => GroupedScrollViewWithToggle<_TestItem, int>.list(
          data: sampleItems,
          itemBuilder: (context, item) => const SizedBox.shrink(),
          indexedItemBuilder: (context, item, index) => const SizedBox.shrink(),
        ),
        throwsAssertionError,
      );
      expect(
        () => GroupedScrollViewWithToggle<_TestItem, int>.grid(
          data: sampleItems,
          gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
            crossAxisCount: 2,
          ),
        ),
        throwsAssertionError,
      );
      expect(
        () => GroupedScrollViewWithToggle<_TestItem, int>.grid(
          data: sampleItems,
          gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
            crossAxisCount: 2,
          ),
          itemBuilder: (context, item) => const SizedBox.shrink(),
          indexedItemBuilder: (context, item, index) => const SizedBox.shrink(),
        ),
        throwsAssertionError,
      );
    });
  });

  group('GroupedScrollView padding', () {
    testWidgets('applies SliverPadding in normal mode', (tester) async {
      const pad = EdgeInsets.fromLTRB(12, 16, 20, 24);
      await tester.pumpWidget(
        _wrap(
          GroupedScrollView<_TestItem, int>.list(
            data: const [_TestItem('First', 1)],
            padding: pad,
            itemBuilder: (context, item) => SizedBox(
              height: 40,
              child: Text(item.name),
            ),
          ),
        ),
      );

      expect(find.byType(SliverPadding), findsOneWidget);
      final topLeft = tester.getTopLeft(find.text('First'));
      expect(topLeft, const Offset(12, 16));
    });

    testWidgets('applies SliverPadding in grouped mode and scrolls cleanly',
        (tester) async {
      const pad = EdgeInsets.fromLTRB(10, 20, 10, 20);
      final items = List.generate(
        20,
        (i) => _TestItem('Item$i', i ~/ 5),
      );
      final controller = ScrollController();
      addTearDown(controller.dispose);

      await tester.pumpWidget(
        _wrap(
          GroupedScrollView<_TestItem, int>.list(
            scrollController: controller,
            data: items,
            padding: pad,
            groupedOptions: GroupedScrollViewOptions(
              itemGrouper: (item) => item.group,
              stickyHeaderBuilder: (context, header, groupedIndex) => SizedBox(
                height: 30,
                child: Text('Header$header'),
              ),
            ),
            itemBuilder: (context, item) => SizedBox(
              height: 50,
              child: Text(item.name),
            ),
          ),
        ),
      );

      expect(find.byType(SliverPadding), findsOneWidget);
      expect(tester.getTopLeft(find.text('Header0')), const Offset(10, 20));

      controller.jumpTo(350);
      await tester.pumpAndSettle();
      expect(tester.takeException(), isNull);
      expect(tester.getTopLeft(find.text('Header1')), const Offset(10, 0));
      // 4 headers * 30 + 20 items * 50 + top(20) + bottom(20) - viewport(600) = 560.
      expect(controller.position.maxScrollExtent, 560.0);
    });

    testWidgets('renders cleanly with empty data, groupedOptions, and padding',
        (tester) async {
      await tester.pumpWidget(
        _wrap(
          GroupedScrollView<_TestItem, int>.list(
            data: const [],
            padding: const EdgeInsets.all(16),
            groupedOptions: GroupedScrollViewOptions(
              itemGrouper: (item) => item.group,
              stickyHeaderBuilder: (context, header, groupedIndex) =>
                  Text('Header$header'),
            ),
            itemBuilder: (context, item) => Text(item.name),
          ),
        ),
      );

      expect(tester.takeException(), isNull);
      expect(find.byType(SliverPadding), findsOneWidget);
    });
  });

  group('GroupedScrollView duplicate key regression', () {
    testWidgets('ValueKey with multiple groups in list and grid',
        (tester) async {
      await tester.pumpWidget(
        _wrap(
          GroupedScrollView<_TestItem, int>.list(
            key: const ValueKey('grouped_key'),
            data: sampleItems,
            groupedOptions: GroupedScrollViewOptions(
              itemGrouper: (item) => item.group,
              stickyHeaderBuilder: (context, header, groupedIndex) =>
                  Text('G$header'),
            ),
            itemBuilder: (context, item) => Text(item.name),
          ),
        ),
      );
      expect(tester.takeException(), isNull);
      expect(find.byKey(const ValueKey('grouped_key')), findsOneWidget);

      await tester.pumpWidget(
        _wrap(
          GroupedScrollView<_TestItem, int>.grid(
            key: const ValueKey('grouped_grid_key'),
            data: sampleItems,
            gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
              crossAxisCount: 2,
            ),
            groupedOptions: GroupedScrollViewOptions(
              itemGrouper: (item) => item.group,
              stickyHeaderBuilder: (context, header, groupedIndex) =>
                  Text('G$header'),
            ),
            itemBuilder: (context, item) => Text(item.name),
          ),
        ),
      );
      expect(tester.takeException(), isNull);
      expect(find.byKey(const ValueKey('grouped_grid_key')), findsOneWidget);
    });

    testWidgets('GlobalKey with multiple groups', (tester) async {
      final globalKey = GlobalKey();
      await tester.pumpWidget(
        _wrap(
          GroupedScrollView<_TestItem, int>.list(
            key: globalKey,
            data: sampleItems,
            groupedOptions: GroupedScrollViewOptions(
              itemGrouper: (item) => item.group,
              stickyHeaderBuilder: (context, header, groupedIndex) =>
                  Text('G$header'),
            ),
            itemBuilder: (context, item) => Text(item.name),
          ),
        ),
      );
      expect(tester.takeException(), isNull);
      expect(globalKey.currentContext, isNotNull);
    });
  });

  group('GroupedScrollViewWithToggle', () {
    testWidgets('supports padding, indexedItemBuilder, and default checkmark',
        (tester) async {
      final controller = GroupedToggleController();
      addTearDown(controller.dispose);

      await tester.pumpWidget(
        _wrap(
          GroupedScrollViewWithToggle<_TestItem, int>.list(
            data: sampleItems,
            padding: const EdgeInsets.fromLTRB(8, 12, 8, 12),
            toggleEnabled: true,
            toggleController: controller,
            groupedOptions: GroupedScrollViewOptions(
              itemGrouper: (item) => item.group,
              stickyHeaderBuilder: (context, header, groupedIndex) => SizedBox(
                height: 24,
                child: Text('G$header'),
              ),
            ),
            indexedItemBuilder: (context, item, index) => SizedBox(
              height: 40,
              child: Text('${item.name}:$index'),
            ),
          ),
        ),
      );

      expect(find.byType(SliverPadding), findsOneWidget);
      expect(tester.getTopLeft(find.text('G1')), const Offset(8, 12));
      expect(find.text('B1:0'), findsOneWidget);

      await tester.tap(find.text('B1:0'), warnIfMissed: false);
      await tester.pump();

      // B1 is at index 2 in sampleItems (data.indexOf), not per-group index 0.
      expect(controller.selectedIndexes, equals({2}));
      expect(find.byType(CustomPaint), findsWidgets);
    });

    testWidgets(
        'switches toggleController between null, external, and null cleanly',
        (tester) async {
      final externalController = GroupedToggleController();
      addTearDown(externalController.dispose);

      Widget buildWidget(GroupedToggleController? controller) {
        return _wrap(
          GroupedScrollViewWithToggle<_TestItem, int>.list(
            data: sampleItems,
            toggleEnabled: true,
            toggleController: controller,
            itemBuilder: (context, item) => SizedBox(
              height: 40,
              child: Text(item.name),
            ),
          ),
        );
      }

      // Start with internal controller (null).
      await tester.pumpWidget(buildWidget(null));
      await tester.tap(find.text('A1'), warnIfMissed: false);
      await tester.pump();
      expect(tester.takeException(), isNull);

      // Switch to external controller (old internal controller must be disposed).
      await tester.pumpWidget(buildWidget(externalController));
      await tester.tap(find.text('A2'), warnIfMissed: false);
      await tester.pump();
      expect(externalController.selectedIndexes, equals({1}));
      expect(tester.takeException(), isNull);

      // Switch back to internal controller (new internal controller must be created).
      await tester.pumpWidget(buildWidget(null));
      await tester.tap(find.text('B1'), warnIfMissed: false);
      await tester.pump();
      expect(tester.takeException(), isNull);
    });

    testWidgets('allows child GestureDetector taps when toggleEnabled is false',
        (tester) async {
      var tapped = false;
      await tester.pumpWidget(
        _wrap(
          GroupedScrollViewWithToggle<_TestItem, int>.list(
            data: const [_TestItem('TapMe', 1)],
            toggleEnabled: false,
            itemBuilder: (context, item) => GestureDetector(
              onTap: () => tapped = true,
              child: SizedBox(
                height: 40,
                child: Text(item.name),
              ),
            ),
          ),
        ),
      );

      await tester.tap(find.text('TapMe'));
      await tester.pump();
      expect(tapped, isTrue);
    });

    testWidgets('stacked mode sizes selected overlay on first frame',
        (tester) async {
      final controller = GroupedToggleController(
        selectedIndexes: const [0],
      );
      addTearDown(controller.dispose);

      await tester.pumpWidget(
        _wrap(
          GroupedScrollViewWithToggle<_TestItem, int>.list(
            data: const [_TestItem('First', 1)],
            toggleEnabled: true,
            toggleController: controller,
            itemBuilder: (context, item) => ConstrainedBox(
              constraints: const BoxConstraints.expand(height: 48),
              child: Text(item.name),
            ),
            itemSelectedBuilder: (context, item) => const ColoredBox(
              key: ValueKey('selected_overlay'),
              color: Color(0x5500FF00),
            ),
          ),
        ),
      );

      final stackSize = tester.getSize(find.byType(Stack));
      final overlaySize =
          tester.getSize(find.byKey(const ValueKey('selected_overlay')));
      expect(overlaySize, stackSize);
      expect(overlaySize, const Size(800.0, 48.0));
    });

    testWidgets('stacked mode matches fixed-size item inside larger grid cell',
        (tester) async {
      final controller = GroupedToggleController(
        selectedIndexes: const [0],
      );
      addTearDown(controller.dispose);

      await tester.pumpWidget(
        _wrap(
          GroupedScrollViewWithToggle<_TestItem, int>.grid(
            data: const [_TestItem('Item', 1)],
            gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
              crossAxisCount: 3,
              childAspectRatio: 2 / 1,
            ),
            toggleEnabled: true,
            toggleController: controller,
            itemBuilder: (context, item) => SizedBox(
              key: const ValueKey('normal_box'),
              width: 100,
              height: 50,
              child: Text(item.name),
            ),
            itemSelectedBuilder: (context, item) => const ColoredBox(
              key: ValueKey('selected_overlay'),
              color: Color(0x5500FF00),
            ),
          ),
        ),
      );

      final normalRect =
          tester.getRect(find.byKey(const ValueKey('normal_box')));
      final overlayRect =
          tester.getRect(find.byKey(const ValueKey('selected_overlay')));
      expect(overlayRect.size, const Size(100.0, 50.0));
      expect(overlayRect, normalRect);
    });

    testWidgets(
        'stacked mode matches narrow list item and keeps full row tappable',
        (tester) async {
      final controller = GroupedToggleController();
      addTearDown(controller.dispose);

      await tester.pumpWidget(
        _wrap(
          GroupedScrollViewWithToggle<_TestItem, int>.list(
            data: const [_TestItem('Narrow', 1)],
            toggleEnabled: true,
            toggleController: controller,
            itemBuilder: (context, item) => SizedBox(
              key: const ValueKey('normal_box'),
              width: 120,
              height: 48,
              child: Text(item.name),
            ),
            itemSelectedBuilder: (context, item) => const ColoredBox(
              key: ValueKey('selected_overlay'),
              color: Color(0x5500FF00),
            ),
          ),
        ),
      );

      // Tap empty space in the same full-width row.
      await tester.tapAt(const Offset(700, 24));
      await tester.pump();
      expect(controller.selectedIndexes, equals({0}));

      final normalRect =
          tester.getRect(find.byKey(const ValueKey('normal_box')));
      final overlayRect =
          tester.getRect(find.byKey(const ValueKey('selected_overlay')));
      expect(overlayRect.size, const Size(120.0, 48.0));
      expect(overlayRect, normalRect);
    });
  });

  group('GroupedScrollView sorting and empty header/footer', () {
    testWidgets('normal mode with unmodifiable data and itemsSorter',
        (tester) async {
      const immutableItems = [
        _TestItem('C', 1),
        _TestItem('A', 1),
        _TestItem('B', 1),
      ];
      final rendered = <String>[];

      await tester.pumpWidget(
        _wrap(
          GroupedScrollView<_TestItem, int>.list(
            data: immutableItems,
            itemsSorter: (a, b) => a.name.compareTo(b.name),
            itemBuilder: (context, item) {
              rendered.add(item.name);
              return SizedBox(height: 40, child: Text(item.name));
            },
          ),
        ),
      );

      expect(tester.takeException(), isNull);
      expect(rendered, equals(['A', 'B', 'C']));
      // Original list order must remain untouched.
      expect(immutableItems.map((e) => e.name).toList(), ['C', 'A', 'B']);
    });

    testWidgets('grouped mode renders header and footer when data is empty',
        (tester) async {
      await tester.pumpWidget(
        _wrap(
          GroupedScrollView<_TestItem, int>.list(
            data: const [],
            headerBuilder: (context) => const Text('EmptyHeader'),
            footerBuilder: (context) => const Text('EmptyFooter'),
            groupedOptions: GroupedScrollViewOptions(
              itemGrouper: (item) => item.group,
              stickyHeaderBuilder: (context, header, groupedIndex) =>
                  Text('G$header'),
            ),
            itemBuilder: (context, item) => Text(item.name),
          ),
        ),
      );

      expect(tester.takeException(), isNull);
      expect(find.text('EmptyHeader'), findsOneWidget);
      expect(find.text('EmptyFooter'), findsOneWidget);
    });
  });

  group('GroupedToggleController and GroupedScrollViewOptions', () {
    test('radioSelected trims multi-selection and avoids redundant notifies',
        () {
      final controller = GroupedToggleController(selectedIndexes: const [0, 1]);
      addTearDown(controller.dispose);
      var notifications = 0;
      controller.addListener(() => notifications++);

      controller.radioSelected(0);
      expect(controller.selectedIndexes, equals({0}));
      expect(notifications, 1);

      controller.radioSelected(0);
      expect(controller.selectedIndexes, equals({0}));
      expect(notifications, 1);
    });

    test('clear empties selection and notifies only when non-empty', () {
      final controller = GroupedToggleController(selectedIndexes: const [0, 2]);
      addTearDown(controller.dispose);
      var notifications = 0;
      controller.addListener(() => notifications++);

      controller.clear();
      expect(controller.selectedIndexes, isEmpty);
      expect(notifications, 1);

      controller.clear();
      expect(controller.selectedIndexes, isEmpty);
      expect(notifications, 1);
    });

    test('GroupedScrollViewOptions supports const construction', () {
      const options = GroupedScrollViewOptions<_TestItem, int>(
        itemGrouper: _topLevelGrouper,
        stickyHeaderBuilder: _topLevelStickyHeader,
      );
      expect(options.itemGrouper(const _TestItem('A', 3)), 3);
    });
  });
}
