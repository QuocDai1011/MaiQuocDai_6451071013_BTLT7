import 'package:bai3/data/models/post_model.dart';
import 'package:bai3/screens/post_success_screen.dart';
import 'package:flutter/material.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  PostModel postModel = PostModel(
    id: '1',
    name: 'dai',
    content: 'hello',
    createAt: DateTime.now(),
  );

  final TextEditingController _nameController = TextEditingController();
  final TextEditingController _contentController = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Home Page - 6451071013"),
        centerTitle: true,
      ),
      body: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 20),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.start,
          children: [
            const SizedBox(height: 20),

            TextFormField(
              autofocus: true,
              controller: _nameController,
              decoration: const InputDecoration(
                hintText: "Nhập tên của bạn",
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.all(Radius.circular(20)),
                ),
                labelText: "Họ tên",
              ),
            ),

            const SizedBox(height: 10),

            TextFormField(
              autofocus: true,
              controller: _contentController,
              decoration: const InputDecoration(
                hintText: "Nhập nội dung của bạn",
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.all(Radius.circular(20)),
                ),
                labelText: "Nội dung",
              ),
            ),

            const SizedBox(height: 20),
            ElevatedButton(
              onPressed: () {
                postModel.id = _nameController.text + DateTime.now().toString();
                postModel.name = _nameController.text;
                postModel.content = _contentController.text;
                postModel.createAt = DateTime.now();

                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (context) =>
                        PostSuccessScreen(postModel: postModel),
                  ),
                );
              },
              child: const Text("Create Post"),
            ),
          ],
        ),
      ),
    );
  }
}
