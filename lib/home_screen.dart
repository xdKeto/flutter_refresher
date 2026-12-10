import 'package:flutter_refresh/gap_helper.dart';
import 'package:material_ui/material_ui.dart';

class HomeScreen extends StatefulWidget {
  const new({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  double followerCount = 10;
  bool isFollowed = false;

  void followAccount() {
    setState(() {
      isFollowed = !isFollowed;
      if (isFollowed) {
        followerCount += 1;
      } else {
        followerCount -= 1;
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(
          "Refresh Flutter",
          style: TextStyle(
            color: Colors.white,
            fontWeight: FontWeight.bold,
            fontSize: 24,
          ),
        ),
        centerTitle: true,
        backgroundColor: Colors.lightBlueAccent,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadiusGeometry.vertical(
            bottom: Radius.circular(10),
          ),
        ),
        actions: [
          ElevatedButton.icon(
            icon: const Icon(Icons.exit_to_app),
            label: const Text("Logout"),
            style: ElevatedButton.styleFrom(
              backgroundColor: Colors.black,
              foregroundColor: Colors.white,
            ),
            onPressed: () {
              Navigator.pushReplacementNamed(context, "/login");
            },
          ),
        ],
        actionsPadding: EdgeInsets.symmetric(horizontal: 12),
      ),
      backgroundColor: Colors.deepPurple,
      body: Padding(
        padding: EdgeInsetsGeometry.symmetric(vertical: 12, horizontal: 16),
        child: Column(
          children: [
            Container(
              width: double.infinity,
              // height: 500,
              padding: EdgeInsets.symmetric(vertical: 8, horizontal: 12),
              decoration: BoxDecoration(
                color: Colors.amberAccent,
                borderRadius: BorderRadius.circular(10),
              ),
              child: Row(
                children: [
                  CircleAvatar(
                    backgroundImage: NetworkImage(
                      "https://static.vecteezy.com/system/resources/thumbnails/063/477/470/small/gray-avatar-defoult-photo-placeholder-silhouette-of-faceless-businessman-in-suit-and-tie-on-plain-background-representing-anonymity-and-professionalism-in-workplace-vector.jpg",
                    ),
                    minRadius: 32,
                  ),
                  12.width,
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          "Yesto | $followerCount Followers",
                          style: TextStyle(
                            fontSize: 18,
                            fontWeight: FontWeight.w700,
                          ),
                        ),
                        Text("flowstate in the bruh dimension"),
                      ],
                    ),
                  ),
                  Column(
                    children: [
                      ElevatedButton(
                        style: ElevatedButton.styleFrom(
                          backgroundColor: isFollowed
                              ? Colors.red
                              : Colors.green,
                          foregroundColor: Colors.white,
                        ),
                        onPressed: followAccount,
                        child: Text(isFollowed ? "Unfollow" : "Follow"),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
