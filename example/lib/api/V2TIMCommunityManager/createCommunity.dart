// ignore_for_file: file_names

import 'package:flutter/material.dart';

class CreateCommunity extends StatefulWidget {
  const CreateCommunity({super.key});

  @override
  State<StatefulWidget> createState() => _CreateCommunityState();
}

class _CreateCommunityState extends State<CreateCommunity> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("CreateCommunityPage"),
      ),
      body: Container(),
    );
  }
}
