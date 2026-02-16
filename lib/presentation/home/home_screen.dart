import 'package:flutter/material.dart';
import 'package:phosphor_flutter/phosphor_flutter.dart';
import 'package:playstack/core/fonts.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  final tab = ['Featured', 'Popular', 'Treanding'];
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.transparent,
      appBar: AppBar(
        centerTitle: false,
        leading: Container(),
        leadingWidth: 0,
        title: Text('Playstack'),
        titleTextStyle: poppins(
          fontWeight: FontWeight.w500,
          fontSize: 20,
          color: Colors.white70,
        ),
        actions: [
          Container(
            padding: EdgeInsets.all(5),
            decoration: BoxDecoration(
              border: Border.all(color: Colors.grey, width: 0.8),
              borderRadius: BorderRadius.circular(10),
            ),
            child: Icon(PhosphorIcons.bell()),
          ),
          SizedBox(width: 8),
          Container(
            padding: EdgeInsets.all(5),
            decoration: BoxDecoration(
              border: Border.all(color: Colors.grey, width: 0.8),
              borderRadius: BorderRadius.circular(10),
            ),
            child: Icon(PhosphorIcons.magnifyingGlass()),
          ),
        ],
      ),
      body: Container(
        child: Column(
          children: [
            ListView.builder(
              itemCount: tab.length,
              itemBuilder: (context, index) => Container(
                padding: EdgeInsets.all(5),
                decoration: BoxDecoration(
                  border: Border.all(color: Colors.grey, width: 0.8),
                  borderRadius: BorderRadius.circular(10),
                ),
                child: Text(tab[index], style: poppins(
                  color: Colors.white,
                ),),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
