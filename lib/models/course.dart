class Course{
  int id;
  String title;
  String? subtitle;
  String duration;
  double  fee;
  String? description;
   String? image;

   Course({required this.id, required this.title, required this.duration,
   required this.fee,
   this.description,
   this.subtitle,
   this.image});


}