import 'dart:ui' show DisplayFeature, DisplayFeatureType, DisplayFeatureState;
import 'package:flutter/material.dart';
import 'package:flutter/scheduler.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:dupe_modal_bottom_sheet/dupe_modal_bottom_sheet.dart';

void main() {
  testWidgets('showDupeModalBottomSheet displays bottom sheet',
      (WidgetTester tester) async {
    await tester.pumpWidget(
      MaterialApp(
        home: Scaffold(
          body: Builder(
            builder: (BuildContext context) {
              return ElevatedButton(
                onPressed: () {
                  showDupeModalBottomSheet(
                    context: context,
                    builder: (BuildContext context) {
                      return const SizedBox(
                        height: 200,
                        child: Center(
                          child: Text('Test Bottom Sheet'),
                        ),
                      );
                    },
                  );
                },
                child: const Text('Show Bottom Sheet'),
              );
            },
          ),
        ),
      ),
    );

    // Find and tap the button
    await tester.tap(find.text('Show Bottom Sheet'));
    await tester.pumpAndSettle();

    // Verify bottom sheet is displayed
    expect(find.text('Test Bottom Sheet'), findsOneWidget);
  });

  testWidgets('showDupeModalBottomSheet can be dismissed',
      (WidgetTester tester) async {
    await tester.pumpWidget(
      MaterialApp(
        home: Scaffold(
          body: Builder(
            builder: (BuildContext context) {
              return ElevatedButton(
                onPressed: () {
                  showDupeModalBottomSheet(
                    context: context,
                    isDismissible: true,
                    builder: (BuildContext context) {
                      return const SizedBox(
                        height: 200,
                        child: Center(
                          child: Text('Dismissible Bottom Sheet'),
                        ),
                      );
                    },
                  );
                },
                child: const Text('Show Bottom Sheet'),
              );
            },
          ),
        ),
      ),
    );

    // Show bottom sheet
    await tester.tap(find.text('Show Bottom Sheet'));
    await tester.pumpAndSettle();

    expect(find.text('Dismissible Bottom Sheet'), findsOneWidget);

    // Tap outside to dismiss
    await tester.tapAt(const Offset(10, 10));
    await tester.pumpAndSettle();

    // Verify bottom sheet is dismissed
    expect(find.text('Dismissible Bottom Sheet'), findsNothing);
  });

  testWidgets('showDupeModalBottomSheet with custom styling',
      (WidgetTester tester) async {
    await tester.pumpWidget(
      MaterialApp(
        home: Scaffold(
          body: Builder(
            builder: (BuildContext context) {
              return ElevatedButton(
                onPressed: () {
                  showDupeModalBottomSheet(
                    context: context,
                    backgroundColor: Colors.red,
                    elevation: 10,
                    shape: const RoundedRectangleBorder(
                      borderRadius: BorderRadius.vertical(
                        top: Radius.circular(20),
                      ),
                    ),
                    builder: (BuildContext context) {
                      return const SizedBox(
                        height: 200,
                        child: Center(
                          child: Text('Styled Bottom Sheet'),
                        ),
                      );
                    },
                  );
                },
                child: const Text('Show Bottom Sheet'),
              );
            },
          ),
        ),
      ),
    );

    // Show bottom sheet
    await tester.tap(find.text('Show Bottom Sheet'));
    await tester.pumpAndSettle();

    // Verify bottom sheet is displayed
    expect(find.text('Styled Bottom Sheet'), findsOneWidget);
  });

  testWidgets('showDupeModalBottomSheet with surfaceTintColor',
      (WidgetTester tester) async {
    await tester.pumpWidget(
      MaterialApp(
        home: Scaffold(
          body: Builder(
            builder: (BuildContext context) {
              return ElevatedButton(
                onPressed: () {
                  showDupeModalBottomSheet(
                    context: context,
                    surfaceTintColor: Colors.blue,
                    builder: (BuildContext context) {
                      return const SizedBox(
                        height: 200,
                        child: Center(
                          child: Text('Tinted Bottom Sheet'),
                        ),
                      );
                    },
                  );
                },
                child: const Text('Show Bottom Sheet'),
              );
            },
          ),
        ),
      ),
    );

    await tester.tap(find.text('Show Bottom Sheet'));
    await tester.pumpAndSettle();

    expect(find.text('Tinted Bottom Sheet'), findsOneWidget);
  });

  testWidgets('showDupeModalBottomSheet with custom AnimationStyle',
      (WidgetTester tester) async {
    await tester.pumpWidget(
      MaterialApp(
        home: Scaffold(
          body: Builder(
            builder: (BuildContext context) {
              return ElevatedButton(
                onPressed: () {
                  showDupeModalBottomSheet(
                    context: context,
                    sheetAnimationStyle: const AnimationStyle(
                      duration: Duration(milliseconds: 500),
                      reverseDuration: Duration(milliseconds: 300),
                    ),
                    builder: (BuildContext context) {
                      return const SizedBox(
                        height: 200,
                        child: Center(
                          child: Text('Custom Animation'),
                        ),
                      );
                    },
                  );
                },
                child: const Text('Show Bottom Sheet'),
              );
            },
          ),
        ),
      ),
    );

    await tester.tap(find.text('Show Bottom Sheet'));
    await tester.pump();
    await tester.pump(const Duration(milliseconds: 100));

    expect(find.text('Custom Animation'), findsOneWidget);
    await tester.pumpAndSettle();
  });

  testWidgets('showDupeModalBottomSheet with transitionAnimationController',
      (WidgetTester tester) async {
    await tester.pumpWidget(
      MaterialApp(
        home: Scaffold(
          body: Builder(
            builder: (BuildContext context) {
              return ElevatedButton(
                onPressed: () {
                  final controller = AnimationController(
                    vsync: const TestVSync(),
                    duration: const Duration(milliseconds: 300),
                  );
                  showDupeModalBottomSheet(
                    context: context,
                    transitionAnimationController: controller,
                    builder: (BuildContext context) {
                      return const SizedBox(
                        height: 200,
                        child: Center(
                          child: Text('Custom Controller'),
                        ),
                      );
                    },
                  );
                },
                child: const Text('Show Bottom Sheet'),
              );
            },
          ),
        ),
      ),
    );

    await tester.tap(find.text('Show Bottom Sheet'));
    await tester.pumpAndSettle();

    expect(find.text('Custom Controller'), findsOneWidget);
  });

  testWidgets('showDupeModalBottomSheet with useSafeArea',
      (WidgetTester tester) async {
    await tester.pumpWidget(
      MaterialApp(
        home: Scaffold(
          body: Builder(
            builder: (BuildContext context) {
              return ElevatedButton(
                onPressed: () {
                  showDupeModalBottomSheet(
                    context: context,
                    useSafeArea: true,
                    builder: (BuildContext context) {
                      return const SizedBox(
                        height: 200,
                        child: Center(
                          child: Text('Safe Area Sheet'),
                        ),
                      );
                    },
                  );
                },
                child: const Text('Show Bottom Sheet'),
              );
            },
          ),
        ),
      ),
    );

    await tester.tap(find.text('Show Bottom Sheet'));
    await tester.pumpAndSettle();

    expect(find.text('Safe Area Sheet'), findsOneWidget);
  });

  testWidgets('showDupeModalBottomSheet with isScrollControlled false',
      (WidgetTester tester) async {
    await tester.pumpWidget(
      MaterialApp(
        home: Scaffold(
          body: Builder(
            builder: (BuildContext context) {
              return ElevatedButton(
                onPressed: () {
                  showDupeModalBottomSheet(
                    context: context,
                    isScrollControlled: false,
                    builder: (BuildContext context) {
                      return const SizedBox(
                        height: 800,
                        child: Center(
                          child: Text('Not Scroll Controlled'),
                        ),
                      );
                    },
                  );
                },
                child: const Text('Show Bottom Sheet'),
              );
            },
          ),
        ),
      ),
    );

    await tester.tap(find.text('Show Bottom Sheet'));
    await tester.pumpAndSettle();

    expect(find.text('Not Scroll Controlled'), findsOneWidget);
  });

  testWidgets('showDupeModalBottomSheet with all parameters',
      (WidgetTester tester) async {
    await tester.pumpWidget(
      MaterialApp(
        home: Scaffold(
          body: Builder(
            builder: (BuildContext context) {
              return ElevatedButton(
                onPressed: () {
                  showDupeModalBottomSheet(
                    context: context,
                    backgroundColor: Colors.white,
                    barrierLabel: 'Custom Barrier',
                    elevation: 8,
                    shape: const RoundedRectangleBorder(
                      borderRadius: BorderRadius.vertical(
                        top: Radius.circular(16),
                      ),
                    ),
                    clipBehavior: Clip.antiAlias,
                    constraints: const BoxConstraints(maxWidth: 500),
                    barrierColor: Colors.black45,
                    surfaceTintColor: Colors.green,
                    isScrollControlled: true,
                    scrollControlDisabledMaxHeightRatio: 0.5,
                    useRootNavigator: false,
                    isDismissible: true,
                    enableDrag: true,
                    showDragHandle: true,
                    useSafeArea: true,
                    routeSettings: const RouteSettings(name: '/test'),
                    anchorPoint: const Offset(0.5, 0.5),
                    sheetAnimationStyle: const AnimationStyle(
                      duration: Duration(milliseconds: 400),
                      curve: Curves.easeInOut,
                    ),
                    builder: (BuildContext context) {
                      return const SizedBox(
                        height: 300,
                        child: Center(
                          child: Text('Full Parameters'),
                        ),
                      );
                    },
                  );
                },
                child: const Text('Show Bottom Sheet'),
              );
            },
          ),
        ),
      ),
    );

    await tester.tap(find.text('Show Bottom Sheet'));
    await tester.pumpAndSettle();

    expect(find.text('Full Parameters'), findsOneWidget);
  });

  testWidgets('showDupeModalBottomSheet can be closed by dragging',
      (WidgetTester tester) async {
    await tester.pumpWidget(
      MaterialApp(
        home: Scaffold(
          body: Builder(
            builder: (BuildContext context) {
              return ElevatedButton(
                onPressed: () {
                  showDupeModalBottomSheet(
                    context: context,
                    enableDrag: true,
                    builder: (BuildContext context) {
                      return const SizedBox(
                        height: 200,
                        child: Center(
                          child: Text('Draggable Sheet'),
                        ),
                      );
                    },
                  );
                },
                child: const Text('Show Bottom Sheet'),
              );
            },
          ),
        ),
      ),
    );

    await tester.tap(find.text('Show Bottom Sheet'));
    await tester.pumpAndSettle();

    expect(find.text('Draggable Sheet'), findsOneWidget);

    // Drag the sheet down to close
    await tester.drag(find.text('Draggable Sheet'), const Offset(0, 300));
    await tester.pumpAndSettle();

    // Should be closed
    expect(find.text('Draggable Sheet'), findsNothing);
  });

  testWidgets('DupeModalBottomSheetRoute with display features',
      (WidgetTester tester) async {
    tester.view.physicalSize = const Size(400, 800);
    tester.view.devicePixelRatio = 1.0;

    addTearDown(() {
      tester.view.resetPhysicalSize();
      tester.view.resetDevicePixelRatio();
    });

    await tester.pumpWidget(
      MaterialApp(
        builder: (context, child) {
          return MediaQuery(
            data: MediaQuery.of(context).copyWith(
              displayFeatures: const [
                DisplayFeature(
                  bounds: Rect.fromLTWH(0, 400, 400, 2),
                  type: DisplayFeatureType.hinge,
                  state: DisplayFeatureState.unknown,
                ),
              ],
            ),
            child: child!,
          );
        },
        home: Scaffold(
          body: Builder(
            builder: (BuildContext context) {
              return ElevatedButton(
                onPressed: () {
                  showDupeModalBottomSheet(
                    context: context,
                    builder: (BuildContext context) {
                      return const SizedBox(
                        height: 200,
                        child: Center(
                          child: Text('Display Features'),
                        ),
                      );
                    },
                  );
                },
                child: const Text('Show Bottom Sheet'),
              );
            },
          ),
        ),
      ),
    );

    await tester.tap(find.text('Show Bottom Sheet'));
    await tester.pumpAndSettle();

    expect(find.text('Display Features'), findsOneWidget);
  });
}

class TestVSync extends TickerProvider {
  const TestVSync();

  @override
  Ticker createTicker(TickerCallback onTick) {
    return Ticker(onTick);
  }
}
