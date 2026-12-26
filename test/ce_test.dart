import 'package:convex_bottom_bar_ce/convex_bottom_bar.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

const _items = [
  TabItem(icon: Icons.home, title: 'Home'),
  TabItem(icon: Icons.map, title: 'Map'),
  TabItem(icon: Icons.add, title: 'Add'),
  TabItem(icon: Icons.message, title: 'Message'),
  TabItem(icon: Icons.people, title: 'Profile'),
];

ConvexAppBarState _bar(WidgetTester tester) =>
    tester.state<ConvexAppBarState>(find.byType(ConvexAppBar));

void main() {
  testWidgets('changing initialActiveIndex from the parent moves the tab',
      (tester) async {
    Widget app(int index) => MaterialApp(
          home: Scaffold(
            bottomNavigationBar:
                ConvexAppBar(items: _items, initialActiveIndex: index),
          ),
        );
    await tester.pumpWidget(app(0));
    expect(_bar(tester).currentIndex, 0);
    await tester.pumpWidget(app(3));
    await tester.pumpAndSettle();
    expect(_bar(tester).currentIndex, 3);
  });

  testWidgets('swiping a TabBarView updates the bar', (tester) async {
    await tester.pumpWidget(MaterialApp(
      home: DefaultTabController(
        length: _items.length,
        child: Scaffold(
          body: TabBarView(
            children: [for (final i in _items) Center(child: Text(i.title!))],
          ),
          bottomNavigationBar: ConvexAppBar(items: _items),
        ),
      ),
    ));
    await tester.fling(find.byType(TabBarView), const Offset(-400, 0), 1000);
    await tester.pumpAndSettle();
    expect(
        DefaultTabController.of(tester.element(find.byType(TabBarView))).index,
        1);
    expect(_bar(tester).currentIndex, 1);
  });

  testWidgets('long labels do not overflow', (tester) async {
    for (final style in TabStyle.values) {
      await tester.pumpWidget(MaterialApp(
        home: Scaffold(
          bottomNavigationBar: ConvexAppBar(
            style: style,
            items: [
              for (final i in _items)
                TabItem(
                    icon: i.icon, title: 'A very long label for ${i.title}'),
            ],
          ),
        ),
      ));
      await tester.pumpAndSettle();
      expect(tester.takeException(), isNull, reason: '$style');
    }
  });

  testWidgets('tabs are exposed to screen readers as buttons', (tester) async {
    final handle = tester.ensureSemantics();
    await tester.pumpWidget(MaterialApp(
      home: Scaffold(bottomNavigationBar: ConvexAppBar(items: _items)),
    ));
    expect(
      find.bySemanticsLabel(RegExp('Map')),
      findsOneWidget,
    );
    expect(
      tester.getSemantics(find.bySemanticsLabel(RegExp('Map'))),
      isSemantics(isButton: true, hasTapAction: true),
    );
    handle.dispose();
  });
}
