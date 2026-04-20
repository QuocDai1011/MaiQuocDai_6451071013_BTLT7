import 'package:bai4/data/repositories/user_repo.dart';
import 'package:flutter/material.dart';

class SearchUserScreen extends StatefulWidget {
  const SearchUserScreen({super.key});

  @override
  State<SearchUserScreen> createState() => _SearchUserScreenState();
}

class _SearchUserScreenState extends State<SearchUserScreen> {
  final TextEditingController searchController = TextEditingController();
  final UserRepo _userRepo = UserRepo();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Search User - 6451071013"),
        centerTitle: true,
      ),

      body: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 20),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.start,
          children: [
            TextFormField(
              controller: searchController,
              decoration: const InputDecoration(
                hintText: "Enter id user...",
                labelText: "ID",
                border: OutlineInputBorder(),
              ),
            ),

            const SizedBox(height: 20),

            ElevatedButton(
              onPressed: () async {
                print('=== BẮT ĐẦU TÌM KIẾM ===');
                print('ID đang tìm: ${searchController.text}');

                try {
                  var res = await _userRepo.getUserById(searchController.text);
                  print('=== KẾT QUẢ ===');
                  print('User data: ${res.toString()}');
                  print('ID: ${res.id}');
                  print('Name: ${res.name}');
                  print('Phone: ${res.phone}');
                  print('CreateAt: ${res.createAt}');
                } catch (e) {
                  print('=== LỖI ===');
                  print('Error: $e');
                }
              },
              child: const Text("Search Now"),
            ),
          ],
        ),
      ),
    );
  }
}
