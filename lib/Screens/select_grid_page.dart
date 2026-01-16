import 'package:flutter/material.dart';
import 'package:grid_maker/Data/grid_data.dart';
import 'package:grid_maker/Preview/grid_preview_page.dart';
import '../widgets/grid_tile.dart';

class SelectGridPage extends StatefulWidget {
  final int initialPage;

  const SelectGridPage({super.key, this.initialPage = 0});

  @override
  State<SelectGridPage> createState() => _SelectGridPageState();
}

class _SelectGridPageState extends State<SelectGridPage> {
  late PageController _controller;

  int pageIndex = 0;
  int? selectedPage;
  int? selectedIndex;

  @override
  void initState() {
    super.initState();
    _controller = PageController(initialPage: widget.initialPage);
    pageIndex = widget.initialPage;
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black,
      appBar: AppBar(
        backgroundColor: Colors.black,
        foregroundColor: Colors.white,
        title: Text(
          pageIndex == 0
              ? "Select Grid"
              : "Select Shape",   // 👈 dynamic title
          style: TextStyle(fontWeight: FontWeight.w600),
        ),
        centerTitle: true,
      ),

      body: Column(
        children: [
          Expanded(
            child: PageView.builder(
              controller: _controller,
              itemCount: gridPages.length,
              onPageChanged: (i) {
                setState(() {
                  pageIndex = i;
                  selectedIndex = null;
                });
              },
              itemBuilder: (_, page) {
                return Padding(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 20,
                    vertical: 10,
                  ),
                  child: GridView.builder(
                    itemCount: gridPages[page].length,
                    gridDelegate:
                        const SliverGridDelegateWithFixedCrossAxisCount(
                          crossAxisCount: 4,
                          crossAxisSpacing: 20,
                          mainAxisSpacing: 20,
                        ),
                    itemBuilder: (_, index) {
                      final item = gridPages[page][index];
                      final isSelected =
                          selectedPage == page && selectedIndex == index;

                      return GestureDetector(
                        onTap: () {
                          setState(() {
                            selectedPage = page;
                            selectedIndex = index;
                          });

                          /// 👉 Navigate to next page
                          Navigator.push(
                            context,
                            MaterialPageRoute(
                              builder: (_) => GridPreviewPage(gridItem: item),
                            ),
                          );
                        },
                        child: GridTileWidget(item: item, selected: isSelected),
                      );
                    },
                  ),
                );
              },
            ),
          ),

          /// DOTS
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: List.generate(
              gridPages.length,
              (i) => Container(
                margin: const EdgeInsets.all(4),
                width: pageIndex == i ? 8 : 6,
                height: pageIndex == i ? 8 : 6,
                decoration: BoxDecoration(
                  color: pageIndex == i ? Colors.white : Colors.grey,
                  shape: BoxShape.circle,
                ),
              ),
            ),
          ),
          const SizedBox(height: 20),
        ],
      ),
    );
  }
}
