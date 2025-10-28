import 'package:flutter/material.dart';
import 'package:tugas_akhir_btng/pages/home.dart';
import 'package:tugas_akhir_btng/pages/notification.dart';
import 'package:tugas_akhir_btng/pages/profile.dart';
import 'package:tugas_akhir_btng/pages/search.dart';

class Botnav extends StatefulWidget {
  const Botnav({super.key});

  @override
  State<Botnav> createState() => _BotnavState();
}

class _BotnavState extends State<Botnav> {
  int currentIndex = 0;

  final screens = [HomePage(), SearchPage(), NotificationPage(), ProfilePage()];
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: screens[currentIndex],
      bottomNavigationBar: Theme(
        data: Theme.of(context).copyWith(
          splashColor: Colors.transparent,
          highlightColor: Colors.transparent,
        ),
        child: BottomNavigationBar(
          type: BottomNavigationBarType.fixed,
          currentIndex: currentIndex,

          onTap: (value) {
            setState(() {
              currentIndex = value;
            });
          },
          selectedLabelStyle: TextStyle(color: Colors.black, fontSize: 11),
          selectedItemColor: Colors.black,
          unselectedLabelStyle: TextStyle(
            color: Color(0xFF49454F),
            fontSize: 11,
          ),
          unselectedItemColor: Color(0xFF49454F),
          showUnselectedLabels: true,

          items: [
            BottomNavigationBarItem(
              icon: Container(
                padding: EdgeInsets.symmetric(horizontal: 20, vertical: 4),
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(16),
                  color: currentIndex == 0 ? Colors.black : Colors.transparent,
                ),
                child: Image.asset(
                  "assets/icons/home.png",
                  height: 24,
                  width: 24,
                ),
              ),
              label: "Home",
            ),
            BottomNavigationBarItem(
              icon: Container(
                padding: EdgeInsets.symmetric(horizontal: 20, vertical: 4),
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(16),
                  color: currentIndex == 1 ? Colors.black : Colors.transparent,
                ),
                child: Image.asset(
                  "assets/icons/search.png",
                  height: 24,
                  width: 24,
                ),
              ),
              label: "Search",
            ),
            BottomNavigationBarItem(
              icon: Container(
                padding: EdgeInsets.symmetric(horizontal: 20, vertical: 4),
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(16),
                  color: currentIndex == 2 ? Colors.black : Colors.transparent,
                ),
                child: Image.asset(
                  "assets/icons/notif.png",
                  height: 24,
                  width: 24,
                ),
              ),
              label: "Notif",
            ),
            BottomNavigationBarItem(
              icon: Container(
                padding: EdgeInsets.symmetric(horizontal: 20, vertical: 4),
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(16),
                  color: currentIndex == 3 ? Colors.black : Colors.transparent,
                ),
                child: Image.asset(
                  "assets/icons/profile.png",
                  height: 24,
                  width: 24,
                ),
              ),
              label: "Profile",
            ),
          ],
        ),
      ),
    );
  }
}
