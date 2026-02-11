import 'dart:convert';
import 'package:api_connect/models/photos_model/post_model1.dart';
import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;

class HomeScreen1 extends StatefulWidget {
  const HomeScreen1({super.key});

  @override
  State<HomeScreen1> createState() => _HomeScreen1State();
}

class _HomeScreen1State extends State<HomeScreen1> {
  List<PhotosModel1> photosList = [];

  Future<List<PhotosModel1>> getPhotos() async {
    photosList.clear();
    final response = await http.get(
      Uri.parse('https://jsonplaceholder.typicode.com/photos'),
      headers: {'Accept': 'application/json', 'User-Agent': 'Mozilla/5.0'},
    );
    var data = jsonDecode(response.body.toString());

    if (response.statusCode == 200) {
      for (Map i in data) {
        PhotosModel1 photosModel = PhotosModel1(
          title: i['title'],
          url: i['url'],
        );
        photosList.add(photosModel);
      }

      return photosList;
    } else {
      return photosList;
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Center(child: Text('Rest Api'))),
      body: FutureBuilder<List<PhotosModel1>>(
        future: getPhotos(),
        builder: (context, snapshot) {
          if (snapshot.connectionState == ConnectionState.waiting) {
            return Center(child: CircularProgressIndicator());
          }

          if (snapshot.hasError) {
            return Center(child: Text('Something went wrong'));
          }

          if (!snapshot.hasData || snapshot.data!.isEmpty) {
            return Center(child: Text('No data found'));
          }

          final photos = snapshot.data!; 

          return ListView.builder(
            itemCount: photos.length,
            itemBuilder: (context, index) {
              return ListTile(
                leading: CircleAvatar(
                  backgroundImage: NetworkImage(photos[index].url),
                ),
                title: Text(photos[index].title),
              );
            },
          );
        },
      ),
    );
  }
}
