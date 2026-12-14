import 'package:flutter/material.dart';
import 'package:recarepoint/views/profile/profile_page.dart';

class EditPage extends StatefulWidget {
  const EditPage({super.key});

  @override
  State<EditPage> createState() => _EditPageState();
}

class _EditPageState extends State<EditPage> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(14),
          child: Column(
            children: [
              Row(children: [
                InkWell(
                  onTap: () {
                    Navigator.push(context, MaterialPageRoute(builder: (_)=>ProfilePage()));
                  },
                  child: Icon(Icons.arrow_back)),
                SizedBox(width: 10,),
                Text("Edit page",style: TextStyle(fontSize: 18),)])
            ],
          ),
        ),
      ),
    );
  }
}