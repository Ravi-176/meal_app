import 'package:flutter/material.dart';
import 'package:meal_app/models/meals_model.dart';

class MealsDetailScreen extends StatefulWidget{
  final MealsModel meal;
  const MealsDetailScreen({required this.meal,super.key});

  @override
  State<MealsDetailScreen> createState() => _MealsDetailScreenState();
}

class _MealsDetailScreenState extends State<MealsDetailScreen> with SingleTickerProviderStateMixin {
 late AnimationController _animationController;
  @override
  void initState(){
    super.initState();
    _animationController = AnimationController(
      vsync:this,
      duration:const Duration(milliseconds:500),
    );
    _animationController.forward();
  }
  @override
  void dispose(){
    _animationController.dispose();
    super.dispose();
  }
  @override
  Widget build(BuildContext context){

    
    return 
       Scaffold(
        appBar:AppBar(
        backgroundColor: Theme.of(context).colorScheme.primary,
        title:Text(widget.meal.title,
            style:TextStyle(fontSize: 26,
            color:Colors.white,
            fontWeight: FontWeight.bold),
        ),
        ),
       body: AnimatedBuilder(
        animation:_animationController,
         child: SingleChildScrollView(
           child: Padding(
             padding: const EdgeInsets.all(8.0),
             child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Image.network(widget.meal.imageURL,
                width:double.infinity,
                height:250,
                fit:BoxFit.cover),
                SizedBox(height: 15,),
                const Text("Ingredients",
                style:TextStyle(
                 color:Colors.redAccent,
                 fontWeight:FontWeight.bold,
                 fontSize: 20 ) ,
                 ),
                 ...widget.meal.ingredients.map((item){
                         return Text(item,style:TextStyle(color: Colors.black));
                 }),
                SizedBox(height: 15,),
                const Text("Steps",
                style:TextStyle(
                 color:Colors.redAccent,
                 fontWeight:FontWeight.bold,
                 fontSize: 20,
                  ) ,
                 ),
               
                 ...widget.meal.steps.map((step){
                         return Padding(
                           padding:const EdgeInsets.symmetric(horizontal: 10,vertical: 6),
                           child: Text('-$step',style:TextStyle(color: Colors.black,),
                           textAlign: TextAlign.left,),
                         );
                 }),
              ]
           ),
             ),
          ),
         builder:(context,child){
          return SlideTransition(position: Tween(
            begin:const Offset(0,0.5),
            end:const Offset(0,0))
          .animate(CurvedAnimation(
            parent: _animationController,
             curve: Curves.bounceInOut)),
             child:child
             );
         }
       ) 
   );
    
     
    
  }
}