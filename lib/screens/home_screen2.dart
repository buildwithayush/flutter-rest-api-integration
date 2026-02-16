import 'dart:convert';

import 'package:api_connect/models/photos_model/user_model/user_model.dart';
import 'package:flutter/material.dart';
import 'package:http/http.dart';
import 'package:http/http.dart' as http;

class HomeScreen2 extends StatefulWidget {
  const HomeScreen2({super.key});

  @override
  State<HomeScreen2> createState() => _HomeScreen2State();
}


class _HomeScreen2State extends State<HomeScreen2> {

  @override
void initState() {
  super.initState();
  getApi();
}

  List<UserModel> data = [];
  Future<void> getApi() async {
    Response response = await http.get(
      Uri.parse('https://jsonplaceholder.typicode.com/users'),
      headers: {'Accept': 'application/json', 'User-Agent': 'Mozilla/5.0'},
    );

    if (response.statusCode == 200) {
      List<dynamic> jsondata =  jsonDecode(response.body);
     setState(() {
      data = jsondata.map((e) => UserModel.fromMap(e)).toList();

     });
    } else {
      debugPrint('Error ${response.statusCode}');
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(backgroundColor: Colors.amber),
      body: Column(
        children: [
          
          Expanded(
            child: ListView.builder(
              itemCount: data.length,
              itemBuilder: (context, index) {
                final user = data[index];
                return ListTile(
                  title: Text(user.name.toString()),
                  subtitle: Text(user.username.toString()),
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}
