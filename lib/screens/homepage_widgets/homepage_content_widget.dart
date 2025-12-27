import 'package:flutter/material.dart';
import 'package:flutter/rendering.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:simple_chat_app/bloc/homecontent_tab_cubit/home_content_tab_cubit.dart';
import 'package:simple_chat_app/screens/contentpage_widgets/chats_content_page.dart';
import 'package:simple_chat_app/screens/contentpage_widgets/users_content_page.dart';
import 'package:simple_chat_app/widgets/indicator.dart';

class HomepageContentWidget extends StatefulWidget {
  const HomepageContentWidget({super.key});

  @override
  State<HomepageContentWidget> createState() => _HomepageContentWidgetState();
}

class _HomepageContentWidgetState extends State<HomepageContentWidget> with SingleTickerProviderStateMixin{

  TabController? homeContentTabController;
  bool _showTabBar = true;
  List<Widget> contentScreens = [
    const UsersContentPage(key: PageStorageKey('usersTab'),),
    const ChatsContentPage(key: PageStorageKey('chatsTab'),)
  ];

  @override
  void initState() {
    homeContentTabController ??= TabController(length: 2, vsync: this);
    WidgetsBinding.instance.addPostFrameCallback((timeStamp) {
      homeContentTabController?.addListener(() {
        if(homeContentTabController!=null && !homeContentTabController!.indexIsChanging){
          context.read<HomeContentTabCubit>().changeIndex(index: homeContentTabController?.index??0);
        }
      },);
    },);

    super.initState();
  }


  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Container(
        alignment: Alignment.center,
        child: Column(
          children: [
            AnimatedSize(
              duration: const Duration(milliseconds: 200),
              curve: Curves.easeOut,
              child: _showTabBar
                  ? Column(
                children: [
                  const SizedBox(height: 24),
                  _buildTabbar(context),
                  const SizedBox(height: 16),
                  _buildDivider(context),
                  const SizedBox(height: 16),
                ],
              )
                  : const SizedBox.shrink(),
            ),
           Expanded(
               child: Padding(
                 padding: const EdgeInsets.only(top: 8),
                 child: NotificationListener<ScrollNotification>(
                   onNotification: (notification) {
                     if (notification is UserScrollNotification) {
                       if (notification.metrics.axis != Axis.vertical) {
                         return false;
                       }
                       if (notification.direction == ScrollDirection.reverse) {
                         if (_showTabBar) {
                           setState(() => _showTabBar = false);
                         }
                       } else if (notification.direction == ScrollDirection.forward) {
                         if (!_showTabBar) {
                           setState(() => _showTabBar = true);
                         }
                       }
                     }
                     return false;
                   },
                   child: TabBarView(
                       controller: homeContentTabController,
                       children: contentScreens,
                   ),
                 ),
               )
           )
          ],
        ),
      ),
    );
  }

  Container _buildTabbar(BuildContext context) {
    return Container(
            child: IntrinsicWidth(
              child: Container(
                height: 40,
                padding: EdgeInsets.symmetric(horizontal: 8),
                decoration: BoxDecoration(
                  color: const Color(0xFFF1F3F5),
                  borderRadius: BorderRadius.circular(24),
                ),
                child: TabBar(
                  controller: homeContentTabController,
                  dividerColor: Colors.transparent,
                  tabAlignment: TabAlignment.start,
                  indicator: const CustomTabIndicator(
                    indicatorColor: Colors.white,
                    indicatorHeight: 30,
                    insets: EdgeInsets.symmetric(horizontal: 24),
                    tabBarIndicatorSize: TabBarIndicatorSize.label,
                    padding: EdgeInsets.symmetric(horizontal: 16)
                  ),
                  indicatorSize: TabBarIndicatorSize.label,
                  labelColor: Colors.black,
                  unselectedLabelColor: Colors.grey,
                  isScrollable: true,
                  labelStyle: const TextStyle(
                    fontWeight: FontWeight.w600,
                  ),
                  tabs: const [
                    Tab(text: 'Users'),
                    Tab(text: 'Chat History'),
                  ],
                ),
              ),
            ),
          );
  }

  Container _buildDivider(BuildContext context) {
    return Container(
            color: Colors.grey.withAlpha(24),
            height: 1,
            width: MediaQuery.of(context).size.width,
          );
  }

  @override
  void dispose() {
    homeContentTabController?.dispose();
    super.dispose();
  }

}
