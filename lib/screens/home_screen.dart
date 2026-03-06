
import 'package:api_demo/models/user.dart';
import 'package:api_demo/services/api_service.dart';
import 'package:flutter/material.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({Key? key}):super(key: key);

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  final ApiService api=ApiService();
  late Future<List<User>> futureUsers;

  @override
  void initState() {
    // TODO: implement initState
    super.initState();
    futureUsers=api.fetchUsers();
  }
  void _createState() async{
    try {
      final newUser=User(name: 'Nouvel Utilisateur', email: 'ros@gmail.com',);
      final created = await api.createUser(newUser);
      ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text('créé: id=${created.id},nom=${created.name}')),);
      setState(() {
        futureUsers=api.fetchUsers();
      });
    } catch (e) {
      ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text('Erreur:$e')));
    }
  }
  
  @override
  Widget build(BuildContext context) {
    // TODO: implement build
    throw UnimplementedError();
  }
}
