import 'package:flutter/material.dart';
import 'package:grid_maker/Data/grid_data.dart';
import 'package:grid_maker/Preview/grid_preview_page.dart';
import '../widgets/grid_tile.dart';

class SelectGridPage extends StatefulWidget {
  const SelectGridPage({super.key});

  @override
  State<SelectGridPage> createState() => _SelectGridPageState();
}

class _SelectGridPageState extends State<SelectGridPage> {
  int pageIndex = 0;
  int? selectedPage;
  int? selectedIndex;



  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF2F3F7),
      appBar: AppBar(
        title: const Text(
          "Select Grid",
          style: TextStyle(fontWeight: FontWeight.w600),
        ),
        centerTitle: true,
        backgroundColor: const Color(0xFFF2F3F7),
      ),
      body: Column(
        children: [
          Expanded(
            child: PageView.builder(
              itemCount: gridPages.length,
              onPageChanged: (i) {
                setState(() {
                  pageIndex = i;
                  selectedIndex = null;
                });
              },
              itemBuilder: (_, page) {
                return Padding(
                  padding: const EdgeInsets.all(24),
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
                  color: pageIndex == i ? Colors.blue : Colors.grey,
                  shape: BoxShape.circle,
                ),
              ),
            ),
          ),
          const SizedBox(height: 16),
        ],
      ),
    );
  }
}
