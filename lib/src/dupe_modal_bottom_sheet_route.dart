import 'package:flutter/material.dart';
import 'dart:ui' show DisplayFeature;

const Duration _kDefaultTransitionDuration = Duration(milliseconds: 250);
const Duration _kDefaultReverseTransitionDuration = Duration(milliseconds: 200);

/// A custom route that displays a modal bottom sheet with Hero animation support.
///
/// This route extends [PageRoute] to provide a modal bottom sheet that properly
/// supports Hero animations. Unlike the standard [ModalBottomSheetRoute], this
/// implementation ensures correct Hero animation positioning by aligning the
/// content during the build phase rather than in the transition phase.
///
/// The route handles:
/// - Hero animation support
/// - Custom transition animations
/// - Safe area padding
/// - Display features (e.g., foldable screen hinges)
/// - Draggable dismiss behavior
/// - Height constraints for non-scrollable sheets
class DupeModalBottomSheetRoute<T> extends PageRoute<T> {
  /// Creates a route that displays a modal bottom sheet.
  DupeModalBottomSheetRoute({
    required this.builder,
    this.capturedThemes,
    this.barrierLabel,
    this.barrierOnTapHint,
    this.backgroundColor,
    this.elevation,
    this.shape,
    this.clipBehavior,
    this.constraints,
    this.surfaceTintColor,
    this.isScrollControlled = false,
    this.scrollControlDisabledMaxHeightRatio = 9.0 / 16.0,
    this.useRootNavigator = false,
    this.isDismissible = true,
    this.enableDrag = true,
    this.showDragHandle,
    this.useSafeArea = false,
    this.transitionAnimationController,
    this.anchorPoint,
    this.sheetAnimationStyle,
    super.settings,
    this.modalBarrierColor,
    super.requestFocus,
  })  : transitionDuration =
            sheetAnimationStyle?.duration ?? _kDefaultTransitionDuration,
        reverseTransitionDuration = sheetAnimationStyle?.reverseDuration ??
            _kDefaultReverseTransitionDuration;

  /// A builder function that creates the content of the bottom sheet.
  final WidgetBuilder builder;

  /// The themes that were captured from the context when the route was created.
  final CapturedThemes? capturedThemes;

  /// The semantic label for the barrier.
  final String? barrierOnTapHint;

  /// The background color of the bottom sheet.
  final Color? backgroundColor;

  /// The elevation of the bottom sheet.
  final double? elevation;

  /// The shape of the bottom sheet.
  final ShapeBorder? shape;

  /// The clipping behavior for the bottom sheet.
  final Clip? clipBehavior;

  /// Additional constraints to apply to the bottom sheet.
  final BoxConstraints? constraints;

  /// The surface tint color of the bottom sheet.
  final Color? surfaceTintColor;

  /// Whether the bottom sheet can expand to full height.
  final bool isScrollControlled;

  /// The maximum height ratio when scroll control is disabled.
  final double scrollControlDisabledMaxHeightRatio;

  /// Whether to use the root navigator.
  final bool useRootNavigator;

  /// Whether the bottom sheet can be dismissed by tapping outside.
  final bool isDismissible;

  /// Whether dragging is enabled to dismiss the bottom sheet.
  final bool enableDrag;

  /// Whether to show a drag handle at the top of the sheet.
  final bool? showDragHandle;

  /// Whether to apply safe area padding.
  final bool useSafeArea;

  /// An optional animation controller for custom transitions.
  final AnimationController? transitionAnimationController;

  /// The anchor point for positioning the bottom sheet.
  final Offset? anchorPoint;

  /// The animation style for the bottom sheet transition.
  final AnimationStyle? sheetAnimationStyle;

  @override
  final Duration transitionDuration;

  @override
  final Duration reverseTransitionDuration;

  /// The modal barrier color.
  final Color? modalBarrierColor;

  @override
  Color? get barrierColor => modalBarrierColor ?? Colors.black54;

  @override
  bool get barrierDismissible => isDismissible;

  @override
  final String? barrierLabel;

  @override
  bool get maintainState => true;

  @override
  bool get opaque => false;

  /// The animation controller for the bottom sheet transition.
  AnimationController? _animationController;

  @override
  AnimationController createAnimationController() {
    if (transitionAnimationController != null) {
      _animationController = transitionAnimationController;
      return transitionAnimationController!;
    }
    _animationController = super.createAnimationController();
    return _animationController!;
  }

  @override
  Widget buildPage(
    BuildContext context,
    Animation<double> animation,
    Animation<double> secondaryAnimation,
  ) {
    // Create the bottom sheet widget
    Widget bottomSheet = BottomSheet(
      animationController: _animationController,
      onClosing: () => navigator?.pop(),
      builder: builder,
      backgroundColor: backgroundColor,
      elevation: elevation,
      shape: shape,
      clipBehavior: clipBehavior,
      constraints: constraints,
      enableDrag: enableDrag,
      showDragHandle: showDragHandle,
    );

    // Inject surfaceTintColor through Theme to match the official implementation
    if (surfaceTintColor != null) {
      bottomSheet = Theme(
        data: Theme.of(context).copyWith(
          bottomSheetTheme: Theme.of(context).bottomSheetTheme.copyWith(
                surfaceTintColor: surfaceTintColor,
              ),
        ),
        child: bottomSheet,
      );
    }

    Widget content = _DupeModalBottomSheetLayout(
      isScrollControlled: isScrollControlled,
      scrollControlDisabledMaxHeightRatio: scrollControlDisabledMaxHeightRatio,
      useSafeArea: useSafeArea,
      child: bottomSheet,
    );

    // Wrap with captured themes to ensure theme consistency
    return capturedThemes?.wrap(content) ?? content;
  }

  @override
  Widget buildTransitions(
    BuildContext context,
    Animation<double> animation,
    Animation<double> secondaryAnimation,
    Widget child,
  ) {
    final Curve curve = sheetAnimationStyle?.curve ?? Curves.fastOutSlowIn;
    final bool shouldApplyCurve = _animationController?.isAnimating ?? true;
    final Animation<double> positionAnimation = shouldApplyCurve
        // Apply the modal curve for programmatic open/close animations.
        ? CurvedAnimation(parent: animation, curve: curve)
        // Keep drag linear so the sheet tracks the user's finger.
        : animation;

    final Animation<Offset> offsetAnimation = Tween<Offset>(
      begin: const Offset(0.0, 1.0),
      end: Offset.zero,
    ).animate(positionAnimation);

    // Only perform slide animation, Align positioning is done in buildPage
    return SlideTransition(
      position: offsetAnimation,
      child: child,
    );
  }
}

/// Internal layout widget that handles the positioning and sizing of the bottom sheet.
///
/// This widget applies height constraints, safe area padding, and handles
/// special display features like foldable screen hinges.
class _DupeModalBottomSheetLayout extends StatelessWidget {
  const _DupeModalBottomSheetLayout({
    required this.child,
    required this.isScrollControlled,
    required this.scrollControlDisabledMaxHeightRatio,
    required this.useSafeArea,
  });

  /// The bottom sheet widget to be laid out.
  final Widget child;

  /// Whether the bottom sheet can expand to the full height.
  final bool isScrollControlled;

  /// The maximum height ratio when scroll control is disabled.
  final double scrollControlDisabledMaxHeightRatio;

  /// Whether to apply safe area padding.
  final bool useSafeArea;

  @override
  Widget build(BuildContext context) {
    final double screenHeight = MediaQuery.of(context).size.height;
    final Iterable<DisplayFeature> displayFeatures =
        MediaQuery.displayFeaturesOf(context);

    Widget content = child;

    // Apply height constraint when scroll control is disabled (default 9/16 of screen height)
    if (!isScrollControlled) {
      content = ConstrainedBox(
        constraints: BoxConstraints(
          maxHeight: screenHeight * scrollControlDisabledMaxHeightRatio,
        ),
        child: content,
      );
    }

    // Optimize repainting performance
    content = RepaintBoundary(child: content);

    // Position the sheet at the bottom center so Hero system can correctly calculate target position
    content = Align(
      alignment: Alignment.bottomCenter,
      child: content,
    );

    // Handle special display features like foldable screen hinges
    if (displayFeatures.isNotEmpty) {
      content = Padding(
        padding: MediaQuery.paddingOf(context),
        child: content,
      );
    }

    // Apply safe area padding (excluding bottom to match official implementation)
    if (useSafeArea) {
      content = SafeArea(bottom: false, child: content);
    }

    return content;
  }
}
