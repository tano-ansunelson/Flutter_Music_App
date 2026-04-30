//import 'package:client/core/providers/current_user_notifier.dart';
//import 'package:client/core/providers/current_user_notifier.dart';
//import 'package:client/core/theme/app_pallate.dart';
import 'package:client/core/theme/app_pallate.dart';
import 'package:client/features/home/view/pages/library_page.dart';
import 'package:client/features/home/view/pages/song_page.dart';
import 'package:client/features/home/view/widgets/music_slab.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter/material.dart';

class HomePage extends ConsumerStatefulWidget {
  const HomePage({super.key});

  @override
  ConsumerState<ConsumerStatefulWidget> createState() => _HomePageState();
}

class _HomePageState extends ConsumerState<HomePage> {
  int selectedIndex = 0;
  List page = [SongPage(), LibraryPage()];
  @override
  Widget build(BuildContext context) {
    // final currentUser = ref.watch(currentUserNotifierProvider);
    return Scaffold(
      body: Stack(
        children: [
          page[selectedIndex],
          Positioned(bottom: 0, child: MusicSlab()),
        ],
      ),

      bottomNavigationBar: BottomNavigationBar(
        currentIndex: selectedIndex,
        onTap: (value) {
          setState(() {
            selectedIndex = value;
          });
        },
        items: [
          BottomNavigationBarItem(
            icon: Image.asset(
              selectedIndex == 0
                  ? 'assets/images/home_filled.png'
                  : 'assets/images/home_unfilled.png',
              color: selectedIndex == 0
                  ? AppPallate.whiteColor
                  : AppPallate.inactiveBottomBarItemColor,
            ),
            label: 'Home',
          ),
          BottomNavigationBarItem(
            icon: Image.asset(
              'assets/images/library.png',
              color: selectedIndex == 0
                  ? AppPallate.whiteColor
                  : AppPallate.inactiveBottomBarItemColor,
            ),

            label: 'Library',
          ),
        ],
      ),
    );
  }
}
