class UserModel {
  String id, email, password;
  DateTime createdAt;

  UserModel(this.id,this.email, this.password, this.createdAt);

  Map<String, dynamic> toMap() =>{
    'Id' : id,
    'email': email,
    'password': password,
    'created_at' : createdAt.toString()
  };

 
}