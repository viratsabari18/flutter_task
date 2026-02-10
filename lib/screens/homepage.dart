import 'package:flutter/material.dart';
import 'package:flutter_task/service/http_service.dart';
import '../models/user.dart';

import 'user_detail_page.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  List<User> users = [];
  List<User> filteredUsers = [];

  final ScrollController _scrollController = ScrollController();
  final TextEditingController _searchController =
      TextEditingController();

  int limit = 10;
  int skip = 0;
  bool isLoading = false;
  bool isFetchingMore = false;
  bool hasMore = true;
  String? errorMessage;

  @override
  void initState() {
    super.initState();
    fetchUsers();
    _scrollController.addListener(scrollListener);
  }

  void scrollListener() {
    if (_scrollController.position.pixels ==
        _scrollController.position.maxScrollExtent) {
      if (!isFetchingMore && hasMore) {
        fetchMoreUsers();
      }
    }
  }

  Future<void> fetchUsers() async {
    setState(() {
      isLoading = true;
      errorMessage = null;
    });

    try {
      final result =
          await HttpService().getUsers(limit: limit, skip: skip);
      setState(() {
        users = result;
      });
    } catch (e) {
      errorMessage = "Something went wrong!";
    }

    setState(() {
      isLoading = false;
    });
  }

  Future<void> fetchMoreUsers() async {
    setState(() {
      isFetchingMore = true;
    });

    skip += limit;

    try {
      final result =
          await HttpService().getUsers(limit: limit, skip: skip);

      if (result.isEmpty) {
        hasMore = false;
      } else {
        users.addAll(result);
      }
    } catch (e) {}

    setState(() {
      isFetchingMore = false;
    });
  }

  void searchUser(String value) {
    if (value.isEmpty) {
      filteredUsers.clear();
      setState(() {});
      return;
    }

    filteredUsers = users
        .where((user) => user.username
            .toLowerCase()
            .contains(value.toLowerCase()))
        .toList();

    setState(() {});
  }

  @override
  Widget build(BuildContext context) {
    final displayList =
        filteredUsers.isNotEmpty ? filteredUsers : users;

    return Scaffold(
      appBar: AppBar(title: const Text("Users")),
      body: isLoading
          ? const Center(child: CircularProgressIndicator())
          : errorMessage != null
              ? Center(child: Text(errorMessage!))
              : users.isEmpty
                  ? const Center(child: Text("No Users Found"))
                  : Column(
                      children: [
                        Padding(
                          padding: const EdgeInsets.all(10),
                          child: TextField(
                            controller: _searchController,
                            onChanged: searchUser,
                            decoration: const InputDecoration(
                              hintText: "Search user...",
                              border: OutlineInputBorder(),
                            ),
                          ),
                        ),
                        Expanded(
                          child: ListView.builder(
                            controller: _scrollController,
                            itemCount: displayList.length +
                                (isFetchingMore ? 1 : 0),
                            itemBuilder: (context, index) {
                              if (index ==
                                  displayList.length) {
                                return const Padding(
                                  padding: EdgeInsets.all(16),
                                  child: Center(
                                      child:
                                          CircularProgressIndicator()),
                                );
                              }

                              final user = displayList[index];

                              return ListTile(
                                leading: CircleAvatar(
                                  backgroundImage:
                                      NetworkImage(user.image),
                                ),
                                title: Text(
                                    "${user.firstName} ${user.lastName}"),
                                subtitle: Text(user.email),
                                onTap: () {
                                  Navigator.push(
                                    context,
                                    MaterialPageRoute(
                                      builder: (_) =>
                                          UserDetailPage(
                                              user: user),
                                    ),
                                  );
                                },
                              );
                            },
                          ),
                        ),
                      ],
                    ),
    );
  }
}
