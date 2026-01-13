

import 'package:cloud_firestore/cloud_firestore.dart';

class CategoryModel{
  String id;
  String name;
  String image;
  String parentId;
  bool isFeatured;

  CategoryModel({
    required this.id,
    required this.name,
    required this.image,
    this.isFeatured = false,
    this.parentId = '',

});

  /// Empty Helper Function for model
  static CategoryModel empty() => CategoryModel(id: '', name: '', image: '',isFeatured: false);

  /// Convert model to json structure so that we can store data in firebase
  Map<String, dynamic> toJson(){
    return{
      'name': name,
      'image': image,
      'parentId': parentId,
      'isFeatured': isFeatured,
    };
  }

  /// Map to Json oriented document snapshot from firebase to User Model
  factory CategoryModel.fromSnapshot(DocumentSnapshot<Map<String, dynamic>> document){
    if(document.data() != null){
      final data = document.data()!;

      // map JsonRecord to model
      return CategoryModel(
          id: document.id,
          name: data['name'] ?? '',
          image: data['image'] ?? '',
          parentId: data['parentId'] ?? '',
          isFeatured: data['isFeatured'] ?? false
      );
    }else{
      return CategoryModel.empty();
    }
  }
}