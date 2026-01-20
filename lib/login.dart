import 'package:flutter/material.dart';

class Loginpage extends StatelessWidget {
  const Loginpage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('loginpage',style: TextStyle(fontWeight: FontWeight.bold),),
        backgroundColor: const Color.fromARGB(255, 177, 164, 124),
        centerTitle: true,
      ),
      
      body: Padding(
        padding: const EdgeInsets.all(14.0),
        child: Center(
          child: Column(
            mainAxisAlignment: .center,
            spacing: 10,
            children: [
            TextFormField(
              decoration:InputDecoration(
                labelText: 'username',
                border: OutlineInputBorder(borderRadius: BorderRadius.circular(12))
              ),
            ),
            
            TextFormField(
              decoration: InputDecoration(
                labelText: 'password',
                border: OutlineInputBorder(borderRadius: BorderRadius.circular(12))),
            ),
            SizedBox(height: 20,),
            ElevatedButton(
              style: ElevatedButton.styleFrom(backgroundColor: Colors.amber,foregroundColor: Colors.blue),
              onPressed: (){}, child: Text('login'))
          ],),
        ),
      ),
    );
  }
}
