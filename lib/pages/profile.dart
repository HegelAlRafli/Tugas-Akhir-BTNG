import 'package:flutter/material.dart';

class ProfilePage extends StatefulWidget {
  const ProfilePage({super.key});

  @override
  State<ProfilePage> createState() => _ProfilePageState();
}

class _ProfilePageState extends State<ProfilePage> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        centerTitle: true,
        title: Text(
          "Profile",
          style: TextStyle(fontSize: 17, fontWeight: FontWeight.w600),
        ),
      ),
      body: Padding(
        padding: EdgeInsetsGeometry.all(23),
        child: Column(
          children: [
            Container(
              padding: EdgeInsets.symmetric(horizontal: 12, vertical: 16),
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(16),
                border: Border.all(),
              ),
              child: Row(
                children: [
                  Container(
                    height: 48,
                    width: 48,
                    decoration: BoxDecoration(
                      shape: BoxShape.circle,
                      image: DecorationImage(
                        fit: BoxFit.cover,
                        image: NetworkImage(
                          "https://ichef.bbci.co.uk/ace/ws/640/cpsprodpb/e8be/live/5817be40-e830-11ef-bb33-794ac9966f19.jpg.webp",
                        ),
                      ),
                    ),
                  ),
                  SizedBox(width: 12),
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text("Bahlil Lahadalia", style: TextStyle(fontSize: 16)),
                      Text(
                        "Fullturu Dev",
                        style: TextStyle(
                          fontSize: 13,
                          color: Color(0xFF595959),
                        ),
                      ),
                    ],
                  ),
                  Spacer(),
                  Container(
                    height: 24,
                    width: 24,
                    decoration: BoxDecoration(
                      color: Colors.black,
                      borderRadius: BorderRadius.circular(8),
                    ),
                    child: Center(
                      child: Icon(
                        Icons.arrow_forward_rounded,
                        color: Colors.white,
                        size: 12,
                      ),
                    ),
                  ),
                ],
              ),
            ),
            SizedBox(height: 35),
            InkWell(
              onTap: () {},
              child: Column(
                children: [
                  Row(
                    children: [
                      Icon(Icons.edit),
                      SizedBox(width: 16),
                      Text(
                        "Edit Profile",
                        style: TextStyle(
                          fontSize: 15,
                          fontWeight: FontWeight.w500,
                          color: Colors.black.withOpacity(0.75),
                        ),
                      ),
                      Spacer(),
                      Icon(Icons.arrow_forward_ios_rounded, size: 14),
                    ],
                  ),
                  SizedBox(height: 16),
                  Divider(),
                ],
              ),
            ),
            SizedBox(height: 16),
            InkWell(
              onTap: () {},
              child: Column(
                children: [
                  Row(
                    children: [
                      Icon(Icons.history),
                      SizedBox(width: 16),
                      Text(
                        "Order Delivered",
                        style: TextStyle(
                          fontSize: 15,
                          fontWeight: FontWeight.w500,
                          color: Colors.black.withOpacity(0.75),
                        ),
                      ),
                      Spacer(),
                      Icon(Icons.arrow_forward_ios_rounded, size: 14),
                    ],
                  ),
                  SizedBox(height: 16),
                  Divider(),
                ],
              ),
            ),
            SizedBox(height: 16),
            InkWell(
              onTap: () {},
              child: Column(
                children: [
                  Row(
                    children: [
                      Icon(Icons.settings),
                      SizedBox(width: 16),
                      Text(
                        "Settings",
                        style: TextStyle(
                          fontSize: 15,
                          fontWeight: FontWeight.w500,
                          color: Colors.black.withOpacity(0.75),
                        ),
                      ),
                      Spacer(),
                      Icon(Icons.arrow_forward_ios_rounded, size: 14),
                    ],
                  ),
                  SizedBox(height: 16),
                  Divider(),
                ],
              ),
            ),
            SizedBox(height: 16),
            InkWell(
              onTap: () {},
              child: Column(
                children: [
                  Row(
                    children: [
                      Icon(Icons.question_answer),
                      SizedBox(width: 16),
                      Text(
                        "FAQ",
                        style: TextStyle(
                          fontSize: 15,
                          fontWeight: FontWeight.w500,
                          color: Colors.black.withOpacity(0.75),
                        ),
                      ),
                      Spacer(),
                      Icon(Icons.arrow_forward_ios_rounded, size: 14),
                    ],
                  ),
                  SizedBox(height: 16),
                  Divider(),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
