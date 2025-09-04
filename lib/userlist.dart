import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';
import 'package:flutterlist/firebase_servis.dart';
import 'package:flutterlist/userdata.dart';
import 'package:flutterlist/useritem.dart';
import 'package:fluttertoast/fluttertoast.dart';

class UserList extends StatefulWidget {
  @override
  State<UserList> createState() => _UserListState();
}

class _UserListState extends State<UserList> {
  FirebaseServis firebaseServis = new FirebaseServis();
  TextEditingController nama = TextEditingController();
  TextEditingController nim = TextEditingController();
  TextEditingController prodi = TextEditingController();
  TextEditingController ipk = TextEditingController();
  TextEditingController alamat = TextEditingController();
  TextEditingController noTelp = TextEditingController();
  TextEditingController umur = TextEditingController();
  TextEditingController email = TextEditingController();

  Color btnSimpanColorDefault = Colors.blue;
  Color btnSimpanColor = Colors.blue;
  Color btnUbahColor = Colors.blueGrey;
  String btnSimpanTextDefault = "Simpan";
  String btnSimpanText = "Simpan";
  String btnUbahText = "Ubah";
  bool isReadOnly = false;

  int selectedDaftarUserIndex = 0;
  
  get daftarUser => null;

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: Scaffold(
        body: SingleChildScrollView(
          child: Container(
            padding: EdgeInsets.all(10),
            decoration: BoxDecoration(
              gradient: LinearGradient(
                colors: [Colors.blueAccent.shade100, Colors.blue.shade200],
                begin: Alignment.topCenter,
                end: Alignment.bottomCenter,
              ),
            ),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.start,
              children: [
                Text(
                  "User Information Form UBG",
                  style: TextStyle(
                    fontSize: 24,
                    fontWeight: FontWeight.bold,
                    color: Colors.white,
                  ),
                ),
                SizedBox(height: 20),
                _buildTextField(controller: nama, readOnly: isReadOnly, label: "Nama", icon: Icons.person),
                _buildTextField(controller: nim, label: "NIM", icon: Icons.badge, isNumeric: true),
                _buildTextField(controller: prodi, label: "Prodi", icon: Icons.school),
                _buildTextField(controller: ipk, label: "IPK", icon: Icons.grade, isNumeric: true),
                _buildTextField(controller: alamat, label: "Alamat", icon: Icons.home),
                _buildTextField(controller: noTelp, label: "No. Telp", icon: Icons.phone, isNumeric: true),
                _buildTextField(controller: umur, label: "Umur", icon: Icons.cake, isNumeric: true),
                _buildTextField(controller: email, label: "Email", icon: Icons.email),
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    _buildButton(
                      text: btnSimpanText,
                      color: btnSimpanColor,
                      onPressed: () {
                        try {
                          if (nama.text.isEmpty || nim.text.isEmpty || prodi.text.isEmpty || ipk.text.isEmpty || alamat.text.isEmpty || noTelp.text.isEmpty || umur.text.isEmpty || email.text.isEmpty) {
                            throw ("Data tidak boleh kosong");
                          }
                          if (btnSimpanText == btnSimpanTextDefault) {
                            UserData userData = new UserData(
                              nama.text,
                              int.parse(nim.text),
                              prodi.text,
                              double.parse(ipk.text),
                              alamat.text,
                              noTelp.text,
                              int.parse(umur.text),
                              email.text,
                            );
                            firebaseServis.tambah(userData);
                          } else {
                            UserData userData = new UserData(
                              nama.text,
                              int.parse(nim.text),
                              prodi.text,
                              double.parse(ipk.text),
                              alamat.text,
                              noTelp.text,
                              int.parse(umur.text),
                              email.text,
                            );
                            // userData.nama = nama.text;
                            // userData.nim = int.parse(nim.text);
                            // userData.prodi = prodi.text;
                            // userData.ipk = double.parse(ipk.text);
                            // userData.alamat = alamat.text;
                            // userData.noTelp = noTelp.text;
                            // userData.umur = int.parse(umur.text);
                            // userData.email = email.text;

                            firebaseServis.ubah(userData);
                            // daftarUser[selectedDaftarUserIndex] = userData;
                            btnSimpanColor = btnSimpanColorDefault;
                            btnSimpanText = btnSimpanTextDefault;
                            
                          }

                          setState(() {
                            daftarUser;
                            isReadOnly = false;
                            
                          });

                          nama.clear();
                          nim.clear();
                          prodi.clear();
                          ipk.clear();
                          alamat.clear();
                          noTelp.clear();
                          umur.clear();
                          email.clear();
                        } catch (e) {
                          Fluttertoast.showToast(msg: '$e');
                        }
                      },
                    ),
                    _buildButton(
                      text: "Clear",
                      color: Colors.redAccent,
                      onPressed: () {
                        nama.clear();
                        nim.clear();
                        prodi.clear();
                        ipk.clear();
                        alamat.clear();
                        noTelp.clear();
                        umur.clear();
                        email.clear();
                        btnSimpanColor = btnSimpanColorDefault;
                        btnSimpanText = btnSimpanTextDefault;
                        isReadOnly = false;
                        setState(() {
                          false;
                        });
                      },
                    ),
                  ],
                ),
                Divider(
                  height: 20,
                  thickness: 3,
                  color: Colors.white,
                ),
                Container(
                  height: 400, 
                  child: StreamBuilder<QuerySnapshot>(
                    stream: firebaseServis.ambilData(),
                    builder: (context, snapshot) {
                      if (!snapshot.hasData) {
                        return Center(child: CircularProgressIndicator());
                      }
                      return ListView.separated(
                        scrollDirection: Axis.vertical,
                        shrinkWrap: true,
                        itemBuilder: (context, index) {
                          DocumentSnapshot documentSnapshot = snapshot.data!.docs[index];
                          UserData userData = UserData(
                            documentSnapshot['nama'],
                            documentSnapshot['nim'],
                            documentSnapshot['prodi'],
                            (documentSnapshot['ipk'] as num).toDouble(),
                            documentSnapshot['alamat'],
                            documentSnapshot['noTelp'],
                            documentSnapshot['umur'],
                            documentSnapshot['email']
                          );
                          
                          return Dismissible(
                            key: ValueKey(documentSnapshot.id), // Gunakan ID dokumen sebagai key
                            child: InkWell(
                              child: UserItem(userData),
                              onTap: () {
                                nama.text = userData.nama;
                                nim.text = userData.nim.toString();
                                prodi.text = userData.prodi;
                                ipk.text = userData.ipk.toString();
                                alamat.text = userData.alamat;
                                noTelp.text = userData.noTelp;
                                umur.text = userData.umur.toString();
                                email.text = userData.email;
                                btnSimpanColor = btnUbahColor;
                                btnSimpanText = btnUbahText;
                                isReadOnly = true;
                                setState(() {
                                  selectedDaftarUserIndex = index;
                                  isReadOnly;
                                });
                              },
                            ),
                            background: Container(
                              padding: EdgeInsets.only(left: 25),
                              color: Colors.red,
                              child: Align(
                                alignment: Alignment.centerLeft,
                                child: Icon(Icons.delete, color: Colors.white),
                              ),
                            ),
                            onDismissed: (direction){
                              firebaseServis.hapus(userData);
                            },
                            confirmDismiss: (direction) async {
                              return await showDialog(
                                context: context,
                                builder: (BuildContext context) {
                                  return AlertDialog(
                                    title: const Text("Confirm"),
                                    content: const Text("Are you sure you wish to delete this item?"),
                                    actions: [
                                      ElevatedButton(
                                        onPressed: () => Navigator.of(context).pop(true),
                                        child: const Text("DELETE"),
                                      ),
                                      ElevatedButton(
                                        onPressed: () => Navigator.of(context).pop(false),
                                        child: const Text("CANCEL"),
                                      ),
                                    ],
                                  );
                                },
                              );
                            },
                          );
                        },
                        separatorBuilder: (context, index) => Divider(),
                        itemCount: snapshot.data!.docs.length,
                      );
                    }
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildTextField({
    required TextEditingController controller,
    required String label,
    required IconData icon,
    bool isNumeric = false,
    bool readOnly = false, // Tambahkan parameter readOnly dengan nilai default
  }) {
    return Container(
      margin: EdgeInsets.symmetric(vertical: 5),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(10),
        boxShadow: [
          BoxShadow(
            color: Colors.grey.withOpacity(0.5),
            spreadRadius: 2,
            blurRadius: 5,
            offset: Offset(0, 3),
          ),
        ],
      ),
      child: TextField(
        controller: controller,
        keyboardType: isNumeric ? TextInputType.number : TextInputType.text,
        readOnly: readOnly, // Gunakan parameter readOnly pada TextField
        decoration: InputDecoration(
          labelText: label,
          prefixIcon: Icon(icon, color: Colors.blueAccent),
          border: OutlineInputBorder(borderRadius: BorderRadius.circular(10)),
          contentPadding: EdgeInsets.symmetric(vertical: 15, horizontal: 10),
        ),
      ),
    );
  }

  Widget _buildButton({
    required String text,
    required Color color,
    required VoidCallback onPressed,
  }) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 5),
      child: ElevatedButton(
        style: ElevatedButton.styleFrom(backgroundColor: color),
        onPressed: onPressed,
        child: Text(text, style: TextStyle(color: Colors.white)),
      ),
    );
  }
}
