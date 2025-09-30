void main() {
  dynamic name = 'Agus';
  dynamic age = '25';
  dynamic height = 1.8;
  dynamic isStudent = true;
  dynamic data = ['Agus', 100, 15.8, false];
  dynamic map = {
    'name': 'Agus',
    'age': 10,
    'height': 1.8,
    'isStudent': true,
  };
  print('Menampilkan nama $name');
  print('Menampilkan usia $age tahun');
  print('Menampilkan tinggi badan $height cm');
  print('Menampilkan data $data');
  print('Menampilkan data $map');

  /* 
  Dynamic juga bisa kita rubah dengan value sebelumnya,
  */

  /*
  dynamic data = 'Ahmad Sahroni';
  data = 10;
  data = 10.5;
  data = true;
  data = [1, 2, 3];
  data = {'name': 'Ahmad Sahroni', 'age': 21};

  print(data); //Hasilnya sesuai dengan data terakhir yang di rubah 
  */
}