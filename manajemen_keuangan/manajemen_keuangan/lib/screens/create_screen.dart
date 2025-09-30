import 'package:flutter/material.dart';
import 'package:manajemen_keuangan/db/database_instance.dart';

//? langkah 8: buat createScreen StatelessWidget
class CreateScreen extends StatefulWidget {
  const CreateScreen({super.key});

  @override
  State<CreateScreen> createState() => _CreateScreenState();
}

class _CreateScreenState extends State<CreateScreen> {
  DatabaseInstance databaseInstance = DatabaseInstance();
  TextEditingController nameController = TextEditingController();
  TextEditingController totalController = TextEditingController();
  int _value = 1;

  void initState(){
    databaseInstance.database();
    super.initState();
  }
//? Langkah 11: buat value data menggunakan integer 
 //nilai sementara
  @override
  Widget build(BuildContext context) {
    return Scaffold(appBar: AppBar(
      backgroundColor: Colors.grey,

      //? Langkah 16: membuat function kembali ke halaman sebelumnya
      leading: IconButton(icon: Icon(Icons.arrow_back, color: Colors.amberAccent,),
      onPressed: () {
        Navigator.pop(context); // kembali ke halaman sebelumnya
      },
      ),
      title: Text('Create',
      style: TextStyle(color: Colors.white,
      fontWeight: FontWeight.bold
      ),
      ),
      ),
      //? Langkah 10: buat child column kemudian
      //? Pencet lampu untuk buat padding
    body: SafeArea(child: Padding(
      padding: const EdgeInsets.all(8.0),
      //? Langkah 11: crossAxisAlignment buat bikin texfield
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text('Nama'),
          TextField(
            controller: nameController,
          ),
          SizedBox( height: 30,),
          Text('Tipe Transaksi'),
          //? Langkah 12: buat Listtile & Leading radio untuk membuat pemasukan
          ListTile(
            title: Text('Pemasukan'),
            leading: Radio(groupValue: _value, value: 1, onChanged: (value){
              setState(() {
                _value = int.parse(value.toString());
              });
            }),
          ),

          //? Langkah 13: buat Listtile & Leading radio untuk membuat pengeluaran
          ListTile(
            title: Text('Pengeluaran'),
            leading: Radio(groupValue: _value, value: 1000, onChanged: (value){
              setState(() {
                _value = int.parse(value.toString());
              });
            }),
          ),
          SizedBox(height: 30,),
          Text('Total'),
          TextField(
            controller: totalController,
          ),
          SizedBox(height: 30,),

          //? Langkah 14: buat elevatedButton untuk menyimpan data
          ElevatedButton(onPressed: () async {
            int idInsert = await databaseInstance.insert({
              'name': nameController.text,
              'type': _value,
              'total': totalController.text,
              'create_at': DateTime.now().toString(),
              'update_at': DateTime.now().toString(),
            });
          print('Sudah masuk : ' + idInsert.toString());
          Navigator.pop(context);
          }, 
          child: Text('Simpan'),
          ),
        ],
      ),
    ),
    ),
    );
  }
}
