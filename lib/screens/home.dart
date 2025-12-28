
import 'package:flutter/material.dart';

class Home extends StatefulWidget {
  Home({super.key});

  @override
  State<Home> createState() => _NewsState();
}

class _NewsState extends State<Home> {
  get child => null;

  @override
  Widget build(BuildContext context) {
    return Scaffold(

      backgroundColor: Colors.grey.shade200,
      appBar: AppBar(
        centerTitle: true,
        backgroundColor: Colors.grey.shade200,
        actions: [
          IconButton(
            onPressed: () {},
            icon: Icon(
              Icons.message,
              size: 40,
            ),
          )
        ],
        title: Container(
          padding: EdgeInsets.fromLTRB(5, 5, 5, 5),
          height: 30,
          alignment: Alignment(7, 8),
          constraints: BoxConstraints(),
          decoration: ShapeDecoration(
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(4),
              ),
              color: Colors.black12),
          child: TextFormField(
            cursorRadius: Radius.zero,
            decoration: InputDecoration(
              labelText: 'Search',
              icon: Icon(Icons.search, color: Colors.grey.shade800),
            ),
          ),
        ),
      ),
      drawer: Drawer(
        backgroundColor: Colors.grey.shade200,
        child: ListView(
          children: [
            Padding(
              padding: EdgeInsets.fromLTRB(0, 0, 0, 0),
            ),
            Container(
              width: 30,
              child: Stack(
                children: [
                  Positioned(
                    top: 10,
                    left: 35,
                    child: CircleAvatar(
                        backgroundImage: AssetImage('images/emma.jpg'),
                        maxRadius: 40),
                  ),
                  Positioned(
                    left: 35,
                    top: 110,
                    child: Text(
                      'Okediji Emmanuel',
                      style: TextStyle(fontWeight: FontWeight.bold),
                    ),
                  ),
                  Positioned(
                    top: 130,
                    left: 35,
                    child: Text('--'),
                  ),
                  Positioned(
                    top: 150,
                    left: 35,
                    child: Text('Minna, Niger State, Nigeria'),
                  ),
                  Positioned(
                    top: 180,
                    left: 35,
                    child: Container(
                      height: 45,
                      width: 240,
                      color: Colors.grey.shade400,
                      constraints: BoxConstraints(),
                      child: TextFormField(
                        onTap: () {},
                        decoration: InputDecoration(
                          labelText: 'Experience',
                          labelStyle: TextStyle(color: Colors.grey.shade800),
                          prefixIcon: Icon(
                            Icons.add,
                            color: Colors.grey.shade800,
                          ),
                        ),
                      ),
                    ),
                  ),
                  Positioned(
                    left: 35,
                    top: 250,
                    child: Text('View all analytics'),
                  ),
                ],
              ),
              height: 280,
            ),
            Divider(
              color: Colors.grey.shade600,
              height: 20,
              thickness: 1,
            ),
            ListTile(
              onTap: () {},
              title: Positioned(
                left: 40,
                child: Container(
                  child: Text(
                    'Saved posts',
                  ),
                ),
              ),
              contentPadding: EdgeInsets.fromLTRB(35, 5, 0, 0),
            ),
            ListTile(
              onTap: () {},
              title: Text('Groups'),
              contentPadding: EdgeInsets.fromLTRB(35, 0, 0, 0),
            ),
            ListTile(
              onTap: () {},
              title: Text('Puzzle games'),
              contentPadding: EdgeInsets.fromLTRB(35, 0, 0, 0),
            ),
            Divider(
              height: 225,
              color: Colors.grey.shade600,
              thickness: 1,
            ),
            ListTile(
              onTap: () {},
              title: Text(
                'Settings',
                style: TextStyle(fontSize: 15, color: Colors.black),
              ),
              leading: Icon(Icons.settings, color: Colors.grey.shade700),
              contentPadding: EdgeInsets.fromLTRB(35, 0, 0, 5),
            ),
          ],
        ),
      ),
      extendBodyBehindAppBar: true,

    );
  }
}


