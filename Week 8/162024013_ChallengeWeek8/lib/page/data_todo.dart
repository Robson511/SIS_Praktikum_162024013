import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';
import 'package:week8/page/item_card.dart';

class DataMhs extends StatefulWidget {
  const DataMhs({super.key});

  @override
  State<DataMhs> createState() => _DataMhs();
}

class _DataMhs extends State<DataMhs> {
  @override
  Widget build(BuildContext context) {
    FirebaseFirestore firestore = FirebaseFirestore.instance;
    CollectionReference mahasiswa = firestore.collection('todo');

    return Scaffold(
      appBar: AppBar(
        centerTitle: true,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back, color: Colors.white),
          onPressed: () {
            Navigator.pushNamed(context, 'home_screen');
          },
        ),
        title: const Text('To-Do-List', style: TextStyle(color: Colors.white)),
        backgroundColor: const Color(0xFF6F35A5),
      ),
      body: Center(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 24.0),
          child: SingleChildScrollView(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                ListView(
                  scrollDirection: Axis.vertical,
                  shrinkWrap: true,
                  physics: const NeverScrollableScrollPhysics(),
                  children: [
                    StreamBuilder<QuerySnapshot>(
                      stream: mahasiswa.snapshots(),
                      builder: (_, snapshot) {
                        if (snapshot.hasError) {
                          return Text('Gagal memuat data: ${snapshot.error}');
                        }
                        if (snapshot.hasData) {
                          return Column(
                            children: snapshot.data!.docs
                                .map(
                                  (e) => ItemCard(
                                    (e.data() as dynamic)['desc_task'] ?? 'N/A',
                                    (e.data() as dynamic)['date_create'] ??
                                        'N/A',
                                    (e.data() as dynamic)['due_date'] ?? 'N/A',
                                    (e.data() as dynamic)['priority'] ?? 'N/A',
                                    e.id,
                                  ),
                                )
                                .toList(),
                          );
                        } else {
                          return const Text('Loading');
                        }
                      },
                    ),
                  ],
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
