import 'dart:convert';

import 'package:api_connect/models/photos_model/photos_model.dart';
import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    List<PhotosModel> postList = [];
    Future<List<PhotosModel>> getPostApi() async {
      final response = await http.get(
        Uri.parse('https://jsonplaceholder.typicode.com/posts'),
        headers: {'Accept': 'application/json', 'User-Agent': 'Mozilla/5.0'},
      );
      var data = jsonDecode(response.body.toString());
      if (response.statusCode == 200) {
        postList.clear();
        for (var i in data) {
          postList.add(PhotosModel.fromMap(i));
        }

        return postList;
      } else {
        return postList;
      }
    }

    return Scaffold(
      appBar: AppBar(
        toolbarHeight: 25,
        backgroundColor: Colors.orange,
        title: Center(child: Text('REST API', style: TextStyle(fontSize: 25))),
      ),
      body: Padding(
        padding: const EdgeInsets.all(8.0),
        child: Column(
          children: [
            Expanded(
              child: FutureBuilder<List<PhotosModel>>(
                future: getPostApi(),
                builder: (context, snapshot) {
                  if (!snapshot.hasData) {
                    return Center(child: CircularProgressIndicator());
                  }

                  //  var data = snapshot.data!;
                  return ListView.builder(
                    itemCount: postList.length,
                    itemBuilder: (context, index) {
                      return Card(
                        color: const Color.fromARGB(255, 250, 171, 53),
                        child: Padding(
                          padding: const EdgeInsets.all(12),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text('Title',style: TextStyle(fontSize: 18,fontWeight: FontWeight.bold),),
                              Text(
                                '${postList[index].title}',
                                
                              ),
                              Text('Description' ,style: TextStyle(
                                fontSize: 20,fontWeight: FontWeight.bold
                              ),),
                              Text('${postList[index].body}'),
                            ],
                          ),
                        ),
                      );
                    },
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}
