import 'package:flutter/material.dart';
import '../models/burung.dart';
import '../screens/detailpage.dart';

Widget buildListView() {
  return ListView.builder(
    itemCount: dataBurung.length,
    itemBuilder: (context, index) {
      final burung = dataBurung[index];
      return Card(
        margin: const EdgeInsets.all(8),
        elevation: 4,
        child: ListTile(
          leading: Image.network(burung.gambar, width: 60, fit: BoxFit.cover),
          title: Text(burung.judul),
          trailing: const Icon(Icons.arrow_forward_ios),
          onTap: () {
            Navigator.push(
              context,
              MaterialPageRoute(
                builder: (context) => DetailPage(burung: burung),
              ),
            );
          },
        ),
      );
    },
  );
}
