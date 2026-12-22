import 'package:flutter/widgets.dart';
import 'toggle_style.dart';
import 'toggle_controller.dart';
import 'toggle_type.dart';

typedef OnToggleChanged = void Function(int idx, bool isChecked);
typedef OnTogglePressed = void Function(int idx, bool selectable);

class ToggleContainer extends StatefulWidget {
  final GroupedToggleController controller;
  final Widget normal;
  final Widget? selected;
  final int index;
  final bool toggleEnabled;
  final bool? selectable;
  const ToggleContainer(
      {super.key,
      required this.controller,
      required this.normal,
      this.selected,
      this.selectable,
      required this.index,
      required this.toggleEnabled});

  @override
  State<StatefulWidget> createState() => _ToggleContainerState();
}

class _ToggleContainerState extends State<ToggleContainer> {
  late GroupedToggleController _controller;
  late GroupedToggleStyle _toggleStyle;
  bool _isSelected = false;

  @override
  void initState() {
    super.initState();
    _buildController();
  }

  @override
  void didUpdateWidget(ToggleContainer oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (widget.controller != oldWidget.controller) {
      _buildController();
    } else if (widget.index != oldWidget.index) {
      _isSelected = widget.controller.selectedIndexes.contains(widget.index);
    }
  }

  @override
  Widget build(BuildContext context) {
    return _toggleStyle.isStacked ? _buildStacked() : _buildStateContainer();
  }

  Widget _buildStateContainer() {
    return GestureDetector(
      behavior: widget.toggleEnabled
          ? HitTestBehavior.opaque
          : HitTestBehavior.deferToChild,
      onTap: widget.toggleEnabled ? _onSelected : null,
      child: AbsorbPointer(
        absorbing: widget.toggleEnabled && _toggleStyle.absorbChildPointer,
        child: Container(
          alignment: _toggleStyle.toggleAlignment,
          child: AnimatedBuilder(
            animation: _controller,
            builder: (BuildContext __, Widget? _) {
              _isSelected =
                  widget.controller.selectedIndexes.contains(widget.index);
              return _Toggle(
                isChecked: _isSelected,
                selected: widget.selected,
                normal: widget.normal,
              );
            },
          ),
        ),
      ),
    );
  }

  Widget _buildStacked() {
    return GestureDetector(
      behavior: widget.toggleEnabled
          ? HitTestBehavior.opaque
          : HitTestBehavior.deferToChild,
      onTap: widget.toggleEnabled ? _onSelected : null,
      child: AbsorbPointer(
        absorbing: widget.toggleEnabled && _toggleStyle.absorbChildPointer,
        child: Align(
          alignment: _toggleStyle.toggleAlignment,
          child: Stack(
            alignment: _toggleStyle.toggleAlignment,
            children: [
              widget.normal,
              Positioned.fill(
                child: AnimatedBuilder(
                  animation: _controller,
                  builder: (BuildContext __, Widget? _) {
                    _isSelected = widget.controller.selectedIndexes
                        .contains(widget.index);
                    return _Toggle(
                      isChecked: _isSelected,
                      selected: widget.selected,
                    );
                  },
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  void _buildController() {
    _controller = widget.controller;
    _toggleStyle = _controller.toggleStyle ?? const GroupedToggleStyle();
    _isSelected = widget.controller.selectedIndexes.contains(widget.index);
  }

  void _onSelected() {
    int idx = widget.index;
    if (false == widget.selectable) {
      return _controller.onTogglePressed?.call(idx, false);
    }
    _controller.onTogglePressed?.call(idx, true);
    if (GroupedToggleType.radio == _toggleStyle.toggleType) {
      if (_isSelected) {
        return _controller.onToggleChanged?.call(idx, _isSelected);
      }
      _controller.radioSelected(idx);
    } else {
      _isSelected ? _controller.unselected(idx) : _controller.selected(idx);
    }
    _isSelected = widget.controller.selectedIndexes.contains(widget.index);
    _controller.onToggleChanged?.call(idx, _isSelected);
  }
}

class _Toggle extends StatelessWidget {
  final bool isChecked;
  final Widget normal;

  /// Th builder to use on this toggle when the toggle is on.
  final Widget? selected;

  const _Toggle(
      {required this.isChecked,
      this.normal = const SizedBox.shrink(),
      this.selected});

  @override
  Widget build(BuildContext context) {
    if (isChecked) {
      if (null != selected) {
        return selected!;
      }
      return Align(
        alignment: Alignment.bottomRight,
        child: Container(
          decoration: const BoxDecoration(color: Color(0xFF2196F3)),
          constraints: const BoxConstraints.expand(height: 25, width: 25),
          child: CustomPaint(
            painter: _CheckMarkPainter(
              color: IconTheme.of(context).color ?? const Color(0xFF000000),
            ),
          ),
        ),
      );
    }
    return normal;
  }
}

class _CheckMarkPainter extends CustomPainter {
  final Color color;

  const _CheckMarkPainter({required this.color});

  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = color
      ..strokeWidth = 2.5
      ..strokeCap = StrokeCap.round
      ..strokeJoin = StrokeJoin.round
      ..style = PaintingStyle.stroke;

    final path = Path()
      ..moveTo(size.width * 0.22, size.height * 0.52)
      ..lineTo(size.width * 0.42, size.height * 0.72)
      ..lineTo(size.width * 0.78, size.height * 0.30);

    canvas.drawPath(path, paint);
  }

  @override
  bool shouldRepaint(covariant _CheckMarkPainter oldDelegate) {
    return oldDelegate.color != color;
  }
}
