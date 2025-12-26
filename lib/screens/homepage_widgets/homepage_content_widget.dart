import 'package:flutter/material.dart';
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
            const SizedBox(height: 24,),
            Container(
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
            ),
            const SizedBox(height: 16,),
            Container(
              color: Colors.grey.withAlpha(24),
              height: 1,
              width: MediaQuery.of(context).size.width,
            ),
           Expanded(
               child: Padding(
                 padding: const EdgeInsets.only(top: 24),
                 child: TabBarView(
                     controller: homeContentTabController,
                     children: contentScreens,
                 ),
               )
           )
          ],
        ),
      ),
    );
  }

  @override
  void dispose() {
    homeContentTabController?.dispose();
    super.dispose();
  }

}
