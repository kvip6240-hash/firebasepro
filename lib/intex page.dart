import 'package:flutter/material.dart';


class task02 extends StatelessWidget {
  final Color headerColor = Color(0xFFFFCC80); // light orange

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: 1,
        items: [
          BottomNavigationBarItem(icon: Icon(Icons.home), label: ''),
          BottomNavigationBarItem(icon: Icon(Icons.person), label: 'My'),
          BottomNavigationBarItem(icon: Icon(Icons.menu), label: ''),
        ],
      ),
      body: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            padding: EdgeInsets.only(top: 60, left: 20, right: 20, bottom: 20),
            decoration: BoxDecoration(
              color: headerColor,
              borderRadius: BorderRadius.vertical(bottom: Radius.circular(30)),
            ),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Row(
                  children: [
                    CircleAvatar(
                      backgroundImage: AssetImage('assets/down.jpeg'), // Add your image in assets
                      radius: 30,
                    ),
                    SizedBox(width: 15),
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text('Julie Robert', style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
                        Text('Software Tester'),
                      ],
                    )
                  ],
                ),
                Icon(Icons.search),
              ],
            ),
          ),
          SizedBox(height: 20),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 20),
            child: Text('My Tasks', style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold)),
          ),
          SizedBox(height: 10),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 20),
            child: Column(
              children: [
                TaskItem(icon: Icons.task, color: Colors.redAccent, title: "My Tasks", subtitle: "I have tasks to do"),
                TaskItem(icon: Icons.calendar_today, color: Colors.orangeAccent, title: "April Tasks", subtitle: "Business Trip days"),
                TaskItem(icon: Icons.location_on, color: Colors.blueAccent, title: "Location", subtitle: " Clients is the best answer "),
              ],
            ),
          ),
          SizedBox(height: 20),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 20),
            child: Text('Active Projects', style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold)),
          ),
          SizedBox(height: 10),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 20),
            child: Row(
              children: [
                Expanded(
                  child: ProjectCard(color: Colors.teal, icon: Icons.work),
                ),
                SizedBox(width: 10),
                Expanded(
                  child: ProjectCard(color: Colors.redAccent, icon: Icons.wifi),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class TaskItem extends StatelessWidget {
  final IconData icon;
  final Color color;
  final String title;
  final String subtitle;

  TaskItem({required this.icon, required this.color, required this.title, required this.subtitle});

  @override
  Widget build(BuildContext context) {
    return ListTile(
      leading: CircleAvatar(
        backgroundColor: color,
        child: Icon(icon, color: Colors.white),
      ),
      title: Text(title),
      subtitle: Text(subtitle),
    );
  }
}

class ProjectCard extends StatelessWidget {
  final Color color;
  final IconData icon;

  ProjectCard({required this.color, required this.icon});

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 100,
      decoration: BoxDecoration(
        color: color,
        borderRadius: BorderRadius.circular(20),
      ),
      child: Center(
        child: Icon(icon, size: 40, color: Colors.white),
      ),
    );
  }
}