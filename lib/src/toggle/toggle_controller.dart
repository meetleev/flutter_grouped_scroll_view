import 'package:flutter/widgets.dart';
import 'toggle.dart';
import 'toggle_style.dart';
import 'toggle_type.dart';

class GroupedToggleController extends ChangeNotifier {
  /// toggleStyle used to custom toggle.
  final GroupedToggleStyle? toggleStyle;

  /// This callback responds when the item is changed.
  final OnToggleChanged? onToggleChanged;

  /// This callback responds when the item is pressed.
  final OnTogglePressed? onTogglePressed;

  final Set<int> _selectedIndexes;

  /// selected indexes
  Set<int> get selectedIndexes => _selectedIndexes;

  GroupedToggleController(
      {this.toggleStyle,
      this.onToggleChanged,
      this.onTogglePressed,
      List<int> selectedIndexes = const []})
      : _selectedIndexes = selectedIndexes.toSet();

  /// selected index on only single type
  void radioSelected(int index) {
    if (_selectedIndexes.length != 1 || _selectedIndexes.first != index) {
      _selectedIndexes
        ..clear()
        ..add(index);
      notifyListeners();
    }
  }

  /// selected index
  void selected(int index) {
    if (_selectedIndexes.contains(index)) return;
    _selectedIndexes.add(index);
    notifyListeners();
  }

  /// unselected index
  void unselected(int index) {
    if (!_selectedIndexes.contains(index)) return;
    bool notify = false;
    if (1 == _selectedIndexes.length &&
        null != toggleStyle &&
        GroupedToggleType.checkbox == toggleStyle!.toggleType) {
      notify = toggleStyle!.allowEmpty;
    } else {
      notify = true;
    }
    if (notify) {
      _selectedIndexes.remove(index);
      notifyListeners();
    }
  }

  /// Clears all selected indexes and notifies listeners if any were selected.
  void clear() {
    if (_selectedIndexes.isEmpty) return;
    _selectedIndexes.clear();
    notifyListeners();
  }
}
