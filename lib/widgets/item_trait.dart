import 'package:flutter/material.dart';

class ItemTrait extends StatelessWidget{
    final String text;
    final IconData icon;
    const ItemTrait({super.key,required this.text,required this.icon});
    @override
    Widget build(BuildContext context){
        return Row(
            children: [
                Icon(icon,color: Colors.white),
                const SizedBox(width: 2),
                Text(text,
                style: TextStyle(color: Colors.white,
                fontWeight: FontWeight.bold,
                fontSize: 20),)     
              ],
        );
    }
}