import 'package:flutter/material.dart';
import 'dupe_modal_bottom_sheet_route.dart';

/// Shows a modal bottom sheet with Hero animation support.
///
/// This is a customizable alternative to [showModalBottomSheet] that supports
/// Hero animations and provides all the features of the standard modal bottom sheet.
///
/// The [builder] function is called to create the content of the bottom sheet.
///
/// Returns a [Future] that resolves to the value (if any) that was passed to
/// [Navigator.pop] when the bottom sheet was closed.
///
/// Example:
/// ```dart
/// await showDupeModalBottomSheet(
///   context: context,
///   builder: (BuildContext context) {
///     return Container(
///       height: 200,
///       child: Center(
///         child: Text('Bottom Sheet Content'),
///       ),
///     );
///   },
/// );
/// ```
Future<T?> showDupeModalBottomSheet<T>({
  required BuildContext context,
  required WidgetBuilder builder,
  Color? backgroundColor,
  String? barrierLabel,
  double? elevation,
  ShapeBorder? shape,
  Clip? clipBehavior,
  BoxConstraints? constraints,
  Color? barrierColor,
  Color? surfaceTintColor,
  bool isScrollControlled = false,
  double scrollControlDisabledMaxHeightRatio = 9.0 / 16.0,
  bool useRootNavigator = false,
  bool isDismissible = true,
  bool enableDrag = true,
  bool? showDragHandle,
  bool useSafeArea = false,
  RouteSettings? routeSettings,
  AnimationController? transitionAnimationController,
  Offset? anchorPoint,
  AnimationStyle? sheetAnimationStyle,
  bool? requestFocus,
}) {
  assert(debugCheckHasMediaQuery(context));
  assert(debugCheckHasMaterialLocalizations(context));

  final NavigatorState navigator = Navigator.of(
    context,
    rootNavigator: useRootNavigator,
  );

  final MaterialLocalizations localizations = MaterialLocalizations.of(context);

  return navigator.push<T>(
    DupeModalBottomSheetRoute<T>(
      builder: builder,
      capturedThemes:
          InheritedTheme.capture(from: context, to: navigator.context),
      barrierLabel: barrierLabel ?? localizations.scrimLabel,
      barrierOnTapHint:
          localizations.scrimOnTapHint(localizations.bottomSheetLabel),
      backgroundColor: backgroundColor,
      elevation: elevation,
      shape: shape,
      clipBehavior: clipBehavior,
      constraints: constraints,
      surfaceTintColor: surfaceTintColor,
      isScrollControlled: isScrollControlled,
      scrollControlDisabledMaxHeightRatio: scrollControlDisabledMaxHeightRatio,
      useRootNavigator: useRootNavigator,
      isDismissible: isDismissible,
      enableDrag: enableDrag,
      showDragHandle: showDragHandle,
      useSafeArea: useSafeArea,
      settings: routeSettings,
      transitionAnimationController: transitionAnimationController,
      anchorPoint: anchorPoint,
      sheetAnimationStyle: sheetAnimationStyle,
      modalBarrierColor:
          barrierColor ?? Theme.of(context).bottomSheetTheme.modalBarrierColor,
      requestFocus: requestFocus,
    ),
  );
}
