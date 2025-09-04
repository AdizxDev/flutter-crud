class UserData {
  String nama;
  int nim;
  String prodi;
  double ipk;
  String alamat;
  String noTelp; 
  int umur;
  String email;

  UserData(this.nama, this.nim, this.prodi, this.ipk, this.alamat, this.noTelp, this.umur, this.email);

  Map <String, dynamic> toJson(){
    return{
      "nama": this.nama,
      "nim": this.nim,
      "prodi": this.prodi,
      "ipk": this.ipk,
      "alamat": this.alamat,
      "noTelp": this.noTelp,
      "umur": this.umur,
      "email": this.email,
    };
  }
}
