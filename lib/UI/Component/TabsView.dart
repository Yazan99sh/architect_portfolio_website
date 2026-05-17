import 'package:flutter/material.dart';

class TabsView extends StatefulWidget {
  final List<Tab>? tabs;
  final Widget? view;
  final List<Widget>? children;
  final TabController? tabController;
  TabsView(
      {this.tabs,
      this.view,
      this.children,
      this.tabController});

  @override
  _TabsViewState createState() => _TabsViewState();
}

class _TabsViewState extends State<TabsView> {
  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Row(
          children: [
            Expanded(child: Container()),
            Expanded(
              child: TabBar(
                controller: widget.tabController,
                indicatorColor: Colors.black,
                labelStyle: TextStyle(
                  fontFamily: 'Cairo',
                  fontSize: 18,
                  color: Colors.black,
                  fontWeight: FontWeight.bold,
                ),
                tabs: widget.tabs ?? [],
              ),
            ),
          ],
        ),
        Expanded(
          child: TabBarView(
            physics: NeverScrollableScrollPhysics(),
            controller: widget.tabController,
            children: widget.children ?? [],
          ),
        ),
      ],
    );
  }
}
