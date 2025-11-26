# Widgets Checklist

This checklist compares a recommended set of useful Flutter widgets against what exists in this project (as of scan). Use this to decide what to implement next.

Legend: ✅ implemented (example found) | ❌ missing (no dedicated example file)

## Core / Text & Icons
- Text: ✅
- SelectableText: ❌
- RichText: ✅
- Icon: ✅

## Images
- Image.asset / network / file / memory: ✅ (asset examples present)

## Layout (recommended)
- Row / Column: ✅
- Stack / Align / Center: ✅
- Padding / Margin: ✅
- AspectRatio: ❌
- FittedBox: ❌
- FractionallySizedBox: ❌
- ConstrainedBox: ❌
- Spacer: ❌
- Flexible / Expanded: ✅ (some examples exist)

## Lists & Scrolling
- ListView: ✅
- GridView: ✅
- Scrollbar: ❌
- ReorderableListView: ❌

## Input & Forms
- TextField / Form: ✅
- Checkbox / Radio / Switch / Slider: ✅
- RangeSlider: ❌
- CupertinoTextField: ❌ (some Cupertino examples exist elsewhere)

## Buttons
- Elevated/Text/Outlined/Icon/FAB: ✅
- ToggleButtons: ❌

## Display & Feedback
- Card / Chip / Tooltip / SnackBar / Dialog / BottomSheet: ✅
- DataTable / PaginatedDataTable: ❌
- ListTile: ✅ (used across examples but no dedicated page) 

## Animation & Motion
- AnimatedContainer / AnimatedOpacity / Hero / AnimatedList / AnimatedSwitcher: ✅
- AnimatedBuilder / AnimationController example: ❌

## Advanced / Behavior / Performance
- CustomPaint / CustomClipper: ✅
- GestureDetector / InkWell: ✅
- Draggable / DragTarget: ✅
- Semantics (accessibility): ❌
- Keys (GlobalKey/ValueKey): ❌
- RepaintBoundary: ❌

## Navigation & Routing
- Navigator.push / pop: ✅ (Other → Navigator example)
- Router / Navigation 2.0 example: ❌

## Platform & Theming
- Material widgets: ✅
- Cupertino widgets: ✅
- Theme (app-level): ✅ (local theme demo exists; global toggle may be missing)

---

Recommendation (next priorities)
1. Add Layout helpers: `AspectRatio`, `FittedBox`, `FractionallySizedBox` (helpful for responsive layout).
2. Scrolling ergonomics: `Scrollbar`, `ReorderableListView`.
3. Data & tables: `DataTable`/`PaginatedDataTable`.
4. Animation control: `AnimatedBuilder` with `AnimationController` example.
5. Accessibility & behavior: `Semantics`, `Keys` demo.
6. Navigation 2.0 (Router) skeleton for advanced routing.

If you confirm, I'll create an `Extras` category with compact stubs for the items above and wire it into the app. After that we can expand any stub into a full interactive example.
