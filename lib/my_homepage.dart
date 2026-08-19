import 'package:ebook_app/trending_tab.dart';
import 'package:flutter/material.dart';
import 'package:ebook_app/app_colors.dart' as app_colors;
import 'package:ebook_app/my_tabs.dart';
import 'dart:convert';

class MyHomePage extends StatefulWidget {
  const MyHomePage({super.key});

  @override
  State<MyHomePage> createState() => _MyHomePageState();
}

class _MyHomePageState extends State<MyHomePage>
    with SingleTickerProviderStateMixin {
  List? popularBooks;
  List? books;
  late ScrollController _scrollController;
  late TabController _tabController;

  Future<void> readData() async {
    final popularBooksData = await DefaultAssetBundle.of(context)
        .loadString("json/popularBooks.json");

    if (!mounted) return;
    setState(() {
      popularBooks = json.decode(popularBooksData);
    });

    final booksData = await DefaultAssetBundle.of(context)
        .loadString("json/books.json");

    if (!mounted) return;
    setState(() {
      books = json.decode(booksData);
    });
  }

  @override
  void initState() {
    super.initState();
    _scrollController = ScrollController();
    _tabController = TabController(length: 3, vsync: this);
    readData();
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      color: app_colors.background,
      child: SafeArea(
        child: Scaffold(
          body: Column(
            children: [
              Container(
                margin: const EdgeInsets.only(left: 20, right: 20),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    ImageIcon(
                      AssetImage("assets/images/menu.png"),
                      size: 30,
                      color: Colors.black,
                    ),
                    Row(
                      children: [
                        Icon(Icons.search),
                        SizedBox(width: 10),
                        Icon(Icons.notifications),
                      ],
                    ),
                  ],
                ),
              ),
              SizedBox(height: 10),
              Row(
                children: [
                  Container(
                    margin: EdgeInsets.only(left: 20),
                    child: Text(
                      "Popular Books",
                      style: TextStyle(fontSize: 30),
                    ),
                  ),
                ],
              ),
              SizedBox(height: 10),
              SizedBox(
                height: 180,
                child: Stack(
                  children: [
                    Positioned(
                      top: 0,
                      left: -20,
                      right: 0,
                      child: SizedBox(
                        height: 180,
                        child: PageView.builder(
                          controller: PageController(viewportFraction: 0.8),
                          itemCount: popularBooks == null
                              ? 0
                              : popularBooks?.length,
                          itemBuilder: (_, i) {
                            return Container(
                              height: 180,
                              width: MediaQuery.of(context).size.width,
                              margin: const EdgeInsets.only(right: 10),
                              decoration: BoxDecoration(
                                borderRadius: BorderRadius.circular(15),
                                image: DecorationImage(
                                  image: AssetImage(popularBooks?[i]["image"]),
                                  fit: BoxFit.fill,
                                ),
                              ),
                            );
                          },
                        ),
                      ),
                    ),
                  ], //children
                ),
              ),
              Expanded(
                child: NestedScrollView(
                  controller: _scrollController,
                  headerSliverBuilder:
                      (BuildContext context, bool innerBoxIsScrolled) {
                        return [
                          SliverAppBar(
                            pinned: true,
                            backgroundColor: app_colors.silverBackground,
                            bottom: PreferredSize(
                              preferredSize: Size.fromHeight(50),

                              child: Container(
                                margin: const EdgeInsets.only(
                                  bottom: 20,
                                  left: 20,
                                ),
                                child: TabBar(
                                  indicatorPadding: const EdgeInsets.all(0),
                                  indicatorSize: TabBarIndicatorSize.label,
                                  labelPadding: const EdgeInsets.only(
                                    right: 10,
                                  ),
                                  controller: _tabController,
                                  isScrollable: false,
                                  indicator: BoxDecoration(
                                    borderRadius: BorderRadius.circular(10),
                                    boxShadow: [
                                      BoxShadow(
                                        // ignore: deprecated_member_use
                                        color: Colors.grey.withOpacity(0.2),
                                        blurRadius: 7,
                                        offset: Offset(0, 0),
                                      ),
                                    ],
                                  ),
                                  tabs: [
                                    AppTabs(
                                      color: app_colors.menu1,
                                      text: "New",
                                    ),
                                    AppTabs(
                                      color: app_colors.menu2,
                                      text: "Popular",
                                    ),
                                    AppTabs(
                                      color: app_colors.menu3,
                                      text: "Trending",
                                    ),
                                  ],
                                ),
                              ),
                            ),
                          ),
                        ];
                      },
                  body: TabBarView(
                    controller: _tabController,
                    children: [
                      ListView.builder(
                        itemCount: books == null ? 0 : books?.length,
                        itemBuilder: (_, i) {
                          return Container(
                            margin: const EdgeInsets.only(
                              right: 20,
                              left: 20,
                              top: 10,
                              bottom: 10,
                            ),
                            child: Container(
                              decoration: BoxDecoration(
                                borderRadius: BorderRadius.circular(10),
                                color: app_colors.tabVarView,
                                boxShadow: [
                                  BoxShadow(
                                    blurRadius: 2,
                                    offset: Offset(0, 0),
                                    // ignore: deprecated_member_use
                                    color: Colors.grey.withOpacity(0.2),
                                  ),
                                ],
                              ),
                              child: Container(
                                padding: const EdgeInsets.all(8),
                                child: Row(
                                  children: [
                                    Container(
                                      width: 90,
                                      height: 120,
                                      decoration: BoxDecoration(
                                        borderRadius: BorderRadius.circular(10),
                                        image: DecorationImage(
                                          image: AssetImage(books?[i]["image"]),
                                        ),
                                      ),
                                    ),
                                    SizedBox(width: 10),
                                    Column(
                                      crossAxisAlignment:
                                          CrossAxisAlignment.start,
                                      children: [
                                        Row(
                                          children: [
                                            Icon(
                                              Icons.star,
                                              size: 24,
                                              color: app_colors.star,
                                            ),
                                            SizedBox(width: 5),
                                            Text(
                                              books?[i]["rating"],
                                              style: TextStyle(
                                                color: app_colors.menu2,
                                              ),
                                            ),
                                          ],
                                        ),
                                        Text(
                                          books?[i]["title"],
                                          style: TextStyle(
                                            fontSize: 16,
                                            fontFamily: "Avenger",
                                            fontWeight: FontWeight.bold,
                                          ),
                                        ),
                                        Text(
                                          books?[i]["text"],
                                          style: TextStyle(
                                            fontSize: 16,
                                            fontFamily: "Avenger",
                                            color: app_colors.subTitleText,
                                          ),
                                        ),

                                        Container(
                                          height: 20,
                                          width: 60,
                                          decoration: BoxDecoration(
                                            borderRadius: BorderRadius.circular(
                                              3,
                                            ),
                                            color: app_colors.love,
                                          ),
                                          alignment: Alignment.center,
                                          child: Text(
                                            "Love",
                                            style: TextStyle(
                                              fontSize: 10,
                                              fontFamily: "Avenir",
                                              color: Colors.white,
                                            ),
                                          ),
                                        ),
                                      ],
                                    ),
                                  ],
                                ),
                              ),
                            ),
                          );
                        },
                      ),
                      Material(
                        child: ListTile(
                          leading: CircleAvatar(backgroundColor: Colors.grey),
                          title: Text("Content"),
                        ),
                      ),

                      // Trending TAB
                      const TrendingTab(),

                    ],
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
