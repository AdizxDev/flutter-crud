import 'package:flutter/material.dart';
import 'package:flutterlist/userdata.dart';
import 'package:flutter_gravatar/flutter_gravatar.dart';

class UserItem extends StatefulWidget {
  final UserData userData;
  UserItem(this.userData);

  @override
  State<UserItem> createState() => _UserItemState();
}

class _UserItemState extends State<UserItem> {
  Gravatar? gravatar;

  @override
  void initState() {
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    gravatar = Gravatar(widget.userData.email);

    return Container(
      padding: EdgeInsets.all(5),
      child: Row(
        children: [
          CircleAvatar(
            backgroundImage: NetworkImage(gravatar!.imageUrl()),
          ),
          SizedBox(width: 10),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  widget.userData.nama,
                  style: TextStyle(fontWeight: FontWeight.bold),
                ),
              
                Text("NIM: ${widget.userData.nim}"),
                Text("Prodi: ${widget.userData.prodi}"),
                Text("IPK: ${widget.userData.ipk.toStringAsFixed(2)}"),
                Text("Alamat: ${widget.userData.alamat}"),
                Text("No. Telp: ${widget.userData.noTelp}"),
                Text("Umur: ${widget.userData.umur}"),
                Text("Email: ${widget.userData.email}"),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
