class NoteModel {
  String id,userId, title, desc;
  DateTime createdTime;

   NoteModel(this.title,this.desc, this.id,this.userId, this.createdTime);


   factory NoteModel.fromMap(Map<String, dynamic>map) =>NoteModel(
    map['title'], 
    map['desc'], 
    map['id'], 
    map['user_id'], 
    DateTime.parse(map['created_at'])
    );
 
  Map<String, dynamic> toMap(){
    return{
      'id' : id,
      'user_id' : userId,
      'title': title,
      'desc': desc,
      'created_at':createdTime.toString()
    };
  }
}