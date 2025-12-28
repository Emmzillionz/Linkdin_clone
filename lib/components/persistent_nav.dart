import 'package:first_flutter_app/screens/jobs.dart';
import 'package:first_flutter_app/screens/my_network.dart';
import 'package:first_flutter_app/screens/notification.dart';
import 'package:flutter/material.dart';
import 'package:persistent_bottom_nav_bar_v2/persistent_bottom_nav_bar_v2.dart';

import '../screens/home.dart';
import '../screens/post.dart';

class PersistentTabScreen extends StatefulWidget {
  const PersistentTabScreen({super.key});

  @override
  State<PersistentTabScreen> createState() => _PersistentTabScreenState();
}

class _PersistentTabScreenState extends State<PersistentTabScreen> {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Persistent Bottom Navigation Bar Demo',
      home: PersistentTabView(
        drawerEdgeDragWidth: 40,
        backgroundColor: Colors.black,
        gestureNavigationEnabled: true,
        popAllScreensOnTapAnyTabs: true,
        stateManagement: true,
        tabs: [
          PersistentTabConfig(
            screen: Home(),
            item: ItemConfig(activeColorSecondary: Colors.black,activeForegroundColor: Colors.black,
              icon: const Icon(Icons.house,),
              title: "Home",
            ),
          ),
          PersistentTabConfig(
            screen: const network(),
            item: ItemConfig(activeColorSecondary: Colors.black,activeForegroundColor: Colors.black,
              icon: const Icon(Icons.people_alt,),
              title: "My Network",
            ),
          ),
          PersistentTabConfig(
            screen: const Post(),
            item: ItemConfig(activeColorSecondary: Colors.black,activeForegroundColor: Colors.black,
              icon: const Icon(Icons.add_box,),
              title: "Post",
            ),
          ),
          PersistentTabConfig(
            screen: const Notifications(),
            item: ItemConfig(activeColorSecondary: Colors.black,activeForegroundColor: Colors.black,
              icon: const Icon(Icons.notifications,color: Colors.grey),
              title: "Notifications",
            ),
          ),
          PersistentTabConfig(
            screen: const Jobs(),
            item: ItemConfig(activeColorSecondary: Colors.black,activeForegroundColor: Colors.black,
              icon: const Icon(Icons.people_alt,color: Colors.grey),
              title: "Jobs",
            ),
          ),
        ],
        navBarBuilder: (navBarConfig) => Style4BottomNavBar(
          navBarConfig: navBarConfig,
        ),
      ),
    );
  }
}
