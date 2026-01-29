import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:statemanagement/provider.dart';
class Homepage extends StatefulWidget {
  const Homepage({super.key});

  @override
  State<Homepage> createState() => _HomepageState();
}

class _HomepageState extends State<Homepage> {
  final AuthProvider authProvider = AuthProvider();
  final CartProvider cartProvider = CartProvider();
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        centerTitle: true,
        title: Text("Provider testing"),
        leading: Text('${context.watch<CartProvider>().quantity}'),
      ),
      body: Column(
        children: [
          Text("user name : ${context.watch<AuthProvider>().name}"),
          ElevatedButton(onPressed: (){
            context.read<AuthProvider>().changeName("Sharjeel Farooqui");
          },
              child: Text("User Logged in ")),
          
          ElevatedButton(onPressed: (){
            context.read<CartProvider>().incrementQuantity();
          }, 
              child: Text('Add to cart'))
        ],
      ),
    );
  }
}
