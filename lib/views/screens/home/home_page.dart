import 'package:flutter/material.dart';
import 'package:sdtps_2f/views/screens/auth/login_page.dart';
import 'package:sdtps_2f/views/widgets/navbar.dart';

class Homepage extends StatelessWidget {
  const Homepage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: PreferredSize(
        preferredSize: const Size.fromHeight(70),
        child: AppBar(
          title: Row(
            children: [
              IconButton(
                onPressed: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(builder: (_) => const LoginPage()),
                  );
                },
                icon: Column(
                  children: [
                    Container(width: 20, height: 2, color: Colors.teal),
                    const SizedBox(height: 4),
                    Container(width: 20, height: 2, color: Colors.teal),
                    const SizedBox(height: 4),
                    Container(width: 20, height: 2, color: Colors.teal),
                  ],
                ),
              ),
              const SizedBox(width: 1),
              ClipOval(
                child: Image.network(
                  'https://d1q9hzew9xklnj.cloudfront.net/thumbs/sgmb/articles/fit826/255/18f15958.webp',
                  width: 70,
                  height: 70,
                  fit: BoxFit.cover,
                ),
              ),
              const SizedBox(width: 10),
              const Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text('Government of Sharjah', style: TextStyle(fontSize: 15, fontWeight: FontWeight.bold)),
                  Text('Department of Town Planning & Survey', style: TextStyle(fontSize: 9, fontWeight: FontWeight.bold)),
                ],
              ),
            ],
          ),
          toolbarHeight: 1000,
        ),
      ),
      bottomNavigationBar: const Navbar(),
      body: Container(
        decoration: const BoxDecoration(
          image: DecorationImage(
            image: NetworkImage(
              'https://img.magnific.com/premium-vector/simple-clean-flat-monochrome-vertical-background-with-mandala-pattern-flourish-detail_179530-1782.jpg?semt=ais_hybrid&w=740&q=80',
            ),
            fit: BoxFit.fill,
          ),
        ),
      ),
    );
  }
}