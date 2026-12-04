import 'package:flutter/material.dart';
import 'package:flutter_application_1/entities/user.dart';
import 'package:flutter_application_1/user_remote_repository/user_remote_repository.dart';

class UserPage extends StatefulWidget {
  const UserPage({Key? key}) : super(key: key);

  @override
  State<UserPage> createState() => _UserPageState();
}

class _UserPageState extends State<UserPage> {
  final TextEditingController controller = TextEditingController(text: '0');
  User? user;

  @override
  void dispose() {
    controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('TDD demo')),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            user == null ? const Text('no data') : Text('ID: ${user!.id}'),
            if (user != null) Text('Name: ${user!.name}'),
            const SizedBox(height: 15),
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                SizedBox(
                  width: 50,
                  child: TextField(
                    controller: controller,
                    keyboardType: TextInputType.number,
                  ),
                ),
                const SizedBox(width: 15),
                ElevatedButton(
                  onPressed: () async {
                    final id = int.tryParse(controller.text);
                    if (id == null) return;

                    final result = await UserRemoteRepository().getUser(id);
                    if (!mounted) return;
                    setState(() => user = result);
                  },
                  child: const Text('Get User'),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
