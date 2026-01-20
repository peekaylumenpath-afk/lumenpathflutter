import 'package:flutter/material.dart';

class Register extends StatefulWidget {
  const Register({super.key});

  @override
  State<Register> createState() => _RegisterState();
}

class _RegisterState extends State<Register> {

  String? selectedGender;
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Register',style: TextStyle(fontWeight: FontWeight.bold),),
        backgroundColor: const Color.fromARGB(255, 77, 95, 158),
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
                labelText: 'email',
                border: OutlineInputBorder(borderRadius: BorderRadius.circular(12))),
            ),

            TextFormField(
              decoration:InputDecoration(
                labelText: 'college',
                border: OutlineInputBorder(borderRadius: BorderRadius.circular(12))
              ),
            ),
            
            const SizedBox(height: 8),
            Row(
              mainAxisAlignment: .start,
              children: [
                Text('Select a gender:'),
              ],
            ),
            RadioGroup<String>(
              groupValue: selectedGender,
           
              
               
              onChanged: (value) {
                setState(() {
                  selectedGender = value;
                });
              },
              child: Row(
                children: [
                  Expanded(
                    child:RadioListTile<String>(
                      title: Text('Male'),
                      value: 'Male',
                      contentPadding: EdgeInsets.zero,
                    )
                  ),
                   Expanded(
                    child:RadioListTile<String>(
                      title: Text('Female'),
                      value: 'Female',
                      contentPadding: EdgeInsets.zero,
                    )
                  )
                ],
              ),

              
            ),
             



             SizedBox(height: 20,),
            ElevatedButton(
              style: ElevatedButton.styleFrom(backgroundColor: const Color.fromARGB(255, 123, 146, 165),foregroundColor: Colors.blue),
              onPressed: (){}, child: Text('Register'))
          ],),
        ),
      ),
    
  



    );
  }
}
            
            
            
              
          

           