


import 'dart:convert';
import 'package:api_demo/models/user.dart';
import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;

class ApiService {

  final String baseUrl='http://jsonplaceholder.typpicode.com';
  Future <List<User>> fetchUsers() async{
    final uri=Uri.parse('$baseUrl/users');
    final response =await http.get(uri).timeout(Duration(seconds:10));
    if (response.statusCode==200) {
      final List<dynamic> data =jsonDecode(response.body);
      return data.map((e) => User.fromJson(e)).toList();
    }else{
      throw Exception('Erreur API:${response.statusCode}');

    }
      
    
  }

  Future<User> createUser(User,user) async{
    final uri=Uri.parse('$baseUrl/users');
    final response=await http.post(uri,headers: {'Content-Type':'application/json'},
    body: jsonEncode(user.toJson()),
    ).timeout(Duration(seconds: 10));
    if (response.statusCode==201 || response.statusCode==201) {
      return User.fromJson(jsonDecode(response.body));
    }{
      throw Exception('Erreur création: ${response.statusCode}');
    }
      
  }
}

  
