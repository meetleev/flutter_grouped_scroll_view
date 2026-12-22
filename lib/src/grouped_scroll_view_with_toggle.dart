import 'package:flutter/gestures.dart';
import 'package:flutter/widgets.dart';
import 'grouped_scroll_view.dart';
import 'toggle/toggle.dart';
import 'options/grouped_scroll_view_options.dart';
import 'toggle/toggle_controller.dart';

class GroupedScrollViewWithToggle<T, H> extends StatefulWidget {
  /// data
  final List<T> data;

  /// Header
  final HeaderBuilder? headerBuilder;

  /// Footer
  final FooterBuilder? footerBuilder;

  /// Optional [Function] that helps sort the groups by comparing the [T] items.
  final Comparator<T>? itemsSorter;

  /// itemBuilder
  final ItemBuilder<T>? itemBuilder;

  /// Builds each item with its index within the current group
  /// (or the overall list index when [groupedOptions] is null).
  ///
  /// Note: [GroupedToggleController.selectedIndexes],
  /// [GroupedToggleController.onToggleChanged], and
  /// [GroupedToggleController.onTogglePressed] use the item's index in [data]
  /// rather than the per-group index passed to this builder.
  final IndexedItemBuilder<T>? indexedItemBuilder;

  /// The amount of space by which to inset the scroll view's children.
  final EdgeInsetsGeometry? padding;

  /// The builder to use on this toggle when the toggle is on.
  final Widget Function(BuildContext context, T item)? itemSelectedBuilder;

  /// The delegate that controls the size and position of the children.
  final SliverGridDelegate? gridDelegate;

  /// separatorBuilder for [List]
  final IndexedWidgetBuilder? separatorBuilder;

  /// findChildIndexCallback for [SliverChildBuilderDelegate].
  final ChildIndexGetter? findChildIndexCallback;

  /// AutomaticKeepAlive for [SliverChildBuilderDelegate].
  final bool addAutomaticKeepAlives;

  /// addRepaintBoundaries for [SliverChildBuilderDelegate].
  final bool addRepaintBoundaries;

  /// addSemanticIndexes for [SliverChildBuilderDelegate].
  final bool addSemanticIndexes;

  /// semanticIndexOffset for [SliverChildBuilderDelegate].
  final int semanticIndexOffset;

  /// semanticIndexCallback for [SliverChildBuilderDelegate].
  final SemanticIndexCallback semanticIndexCallback;

  /// scrollDirection for [CustomScrollView]
  final Axis scrollDirection;

  /// reverse for [CustomScrollView]
  final bool reverse;

  /// controller for [CustomScrollView]
  final ScrollController? scrollController;

  /// primary for [CustomScrollView]
  final bool? primary;

  /// physics for [CustomScrollView]
  final ScrollPhysics? physics;

  /// scrollBehavior for [CustomScrollView]
  final ScrollBehavior? scrollBehavior;

  /// shrinkWrap for [CustomScrollView]
  final bool shrinkWrap;

  /// center for [CustomScrollView]
  final Key? center;

  /// anchor for [CustomScrollView]
  final double anchor;

  /// cacheExtent for [CustomScrollView]
  final double? cacheExtent;

  /// semanticChildCount for [CustomScrollView]
  final int? semanticChildCount;

  /// dragStartBehavior for [CustomScrollView]
  final DragStartBehavior dragStartBehavior;

  /// keyboardDismissBehavior for [CustomScrollView]
  final ScrollViewKeyboardDismissBehavior keyboardDismissBehavior;

  /// restorationId for [CustomScrollView]
  final String? restorationId;

  /// clipBehavior for [CustomScrollView]
  final Clip clipBehavior;

  /// Grouped by the groupedOptions.
  final GroupedScrollViewOptions<T, H>? groupedOptions;

  /// toggleController on edit mode.
  final GroupedToggleController? toggleController;

  /// If true, open edit mode. Default false;
  final bool toggleEnabled;

  /// used to determine whether the item can be selected
  final bool Function(T t)? toggleSelectable;

  const GroupedScrollViewWithToggle(
      {super.key,
      required this.data,
      this.headerBuilder,
      this.footerBuilder,
      this.itemBuilder,
      this.indexedItemBuilder,
      this.padding,
      this.itemsSorter,

      /// grid
      this.gridDelegate,

      /// list
      this.separatorBuilder,

      /// grouped
      this.groupedOptions,

      /// SliverChildBuilderDelegate
      this.findChildIndexCallback,
      this.addAutomaticKeepAlives = true,
      this.addRepaintBoundaries = true,
      this.addSemanticIndexes = true,
      this.semanticIndexCallback = kDefaultSemanticIndexCallback,
      this.semanticIndexOffset = 0,

      /// CustomScrollView
      this.scrollDirection = Axis.vertical,
      this.reverse = false,
      this.scrollController,
      this.primary,
      this.physics,
      this.scrollBehavior,
      this.shrinkWrap = false,
      this.center,
      this.anchor = 0.0,
      this.cacheExtent,
      this.semanticChildCount,
      this.dragStartBehavior = DragStartBehavior.start,
      this.keyboardDismissBehavior = ScrollViewKeyboardDismissBehavior.manual,
      this.restorationId,
      this.clipBehavior = Clip.hardEdge,

      /// toggle
      this.toggleController,
      this.toggleEnabled = false,
      this.toggleSelectable,
      this.itemSelectedBuilder})
      : assert(
          itemBuilder != null || indexedItemBuilder != null,
          'Either itemBuilder or indexedItemBuilder must be provided.',
        ),
        assert(
          itemBuilder == null || indexedItemBuilder == null,
          'Cannot provide both itemBuilder and indexedItemBuilder.',
        );

  const GroupedScrollViewWithToggle.grid({
    super.key,
    required this.data,
    this.itemBuilder,
    this.indexedItemBuilder,
    this.padding,
    required this.gridDelegate,
    this.headerBuilder,
    this.footerBuilder,
    this.itemsSorter,

    /// grouped
    this.groupedOptions,

    /// toggle
    this.toggleController,
    this.toggleEnabled = false,
    this.itemSelectedBuilder,
    this.toggleSelectable,

    /// SliverChildBuilderDelegate
    this.findChildIndexCallback,
    this.addAutomaticKeepAlives = true,
    this.addRepaintBoundaries = true,
    this.addSemanticIndexes = true,
    this.semanticIndexCallback = kDefaultSemanticIndexCallback,
    this.semanticIndexOffset = 0,

    /// CustomScrollView
    this.scrollDirection = Axis.vertical,
    this.reverse = false,
    this.scrollController,
    this.primary,
    this.physics,
    this.scrollBehavior,
    this.shrinkWrap = false,
    this.center,
    this.anchor = 0.0,
    this.cacheExtent,
    this.semanticChildCount,
    this.dragStartBehavior = DragStartBehavior.start,
    this.keyboardDismissBehavior = ScrollViewKeyboardDismissBehavior.manual,
    this.restorationId,
    this.clipBehavior = Clip.hardEdge,
  })  : separatorBuilder = null,
        assert(
          itemBuilder != null || indexedItemBuilder != null,
          'Either itemBuilder or indexedItemBuilder must be provided.',
        ),
        assert(
          itemBuilder == null || indexedItemBuilder == null,
          'Cannot provide both itemBuilder and indexedItemBuilder.',
        );

  const GroupedScrollViewWithToggle.list({
    super.key,
    required this.data,
    this.itemBuilder,
    this.indexedItemBuilder,
    this.padding,
    this.headerBuilder,
    this.footerBuilder,
    this.itemsSorter,
    this.separatorBuilder,

    /// grouped
    this.groupedOptions,

    /// toggle
    this.toggleController,
    this.toggleEnabled = false,
    this.itemSelectedBuilder,
    this.toggleSelectable,

    /// SliverChildBuilderDelegate
    this.findChildIndexCallback,
    this.addAutomaticKeepAlives = true,
    this.addRepaintBoundaries = true,
    this.addSemanticIndexes = true,
    this.semanticIndexCallback = kDefaultSemanticIndexCallback,
    this.semanticIndexOffset = 0,

    /// CustomScrollView
    this.scrollDirection = Axis.vertical,
    this.reverse = false,
    this.scrollController,
    this.primary,
    this.physics,
    this.scrollBehavior,
    this.shrinkWrap = false,
    this.center,
    this.anchor = 0.0,
    this.cacheExtent,
    this.semanticChildCount,
    this.dragStartBehavior = DragStartBehavior.start,
    this.keyboardDismissBehavior = ScrollViewKeyboardDismissBehavior.manual,
    this.restorationId,
    this.clipBehavior = Clip.hardEdge,
  })  : gridDelegate = null,
        assert(
          itemBuilder != null || indexedItemBuilder != null,
          'Either itemBuilder or indexedItemBuilder must be provided.',
        ),
        assert(
          itemBuilder == null || indexedItemBuilder == null,
          'Cannot provide both itemBuilder and indexedItemBuilder.',
        );

  @override
  State<GroupedScrollViewWithToggle<T, H>> createState() =>
      _GroupedToggleScrollViewState<T, H>();
}

class _GroupedToggleScrollViewState<T, H>
    extends State<GroupedScrollViewWithToggle<T, H>> {
  GroupedToggleController? _defaultController;
  final Map<T, int> _itemIndexMap = {};

  GroupedToggleController get _controller =>
      widget.toggleController ?? _defaultController!;

  @override
  void initState() {
    super.initState();
    if (null == widget.toggleController) {
      _defaultController = GroupedToggleController();
    }
  }

  @override
  Widget build(BuildContext context) {
    _itemIndexMap.clear();
    for (var i = 0; i < widget.data.length; i++) {
      _itemIndexMap.putIfAbsent(widget.data[i], () => i);
    }
    return GroupedScrollView<T, H>(
      data: widget.data,
      indexedItemBuilder: _itemBuilder,
      padding: widget.padding,
      headerBuilder: widget.headerBuilder,
      footerBuilder: widget.footerBuilder,
      itemsSorter: widget.itemsSorter,
      gridDelegate: widget.gridDelegate,
      separatorBuilder: widget.separatorBuilder,
      groupedOptions: widget.groupedOptions,

      /// SliverChildBuilderDelegate
      findChildIndexCallback: widget.findChildIndexCallback,
      addAutomaticKeepAlives: widget.addAutomaticKeepAlives,
      addRepaintBoundaries: widget.addRepaintBoundaries,
      addSemanticIndexes: widget.addSemanticIndexes,
      semanticIndexCallback: widget.semanticIndexCallback,
      semanticIndexOffset: widget.semanticIndexOffset,

      /// CustomScrollView
      scrollDirection: widget.scrollDirection,
      reverse: widget.reverse,
      scrollController: widget.scrollController,
      primary: widget.primary,
      physics: widget.physics,
      scrollBehavior: widget.scrollBehavior,
      shrinkWrap: widget.shrinkWrap,
      center: widget.center,
      anchor: widget.anchor,
      cacheExtent: widget.cacheExtent,
      semanticChildCount: widget.semanticChildCount,
      dragStartBehavior: widget.dragStartBehavior,
      keyboardDismissBehavior: widget.keyboardDismissBehavior,
      restorationId: widget.restorationId,
      clipBehavior: widget.clipBehavior,
    );
  }

  Widget _itemBuilder(BuildContext context, T item, int index) {
    final Widget normal = widget.indexedItemBuilder != null
        ? widget.indexedItemBuilder!(context, item, index)
        : widget.itemBuilder!(context, item);
    return ToggleContainer(
        toggleEnabled: widget.toggleEnabled,
        controller: _controller,
        normal: normal,
        selected: widget.itemSelectedBuilder?.call(context, item),
        index: _itemIndexMap[item] ?? -1,
        selectable: widget.toggleSelectable?.call(item));
  }

  @override
  void didUpdateWidget(GroupedScrollViewWithToggle<T, H> oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (widget.toggleController != oldWidget.toggleController) {
      if (widget.toggleController == null) {
        _defaultController ??= GroupedToggleController();
      } else {
        _defaultController?.dispose();
        _defaultController = null;
      }
    }
  }

  @override
  void dispose() {
    _defaultController?.dispose();
    super.dispose();
  }
}
