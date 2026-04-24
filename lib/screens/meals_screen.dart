import 'package:flutter/material.dart';
import 'package:meal_app/data/meals_data.dart';
import 'package:meal_app/models/meals_model.dart';
import 'package:meal_app/screens/meal_details.screen.dart';
import 'package:meal_app/widgets/item_trait.dart';

class MealsScreen extends StatefulWidget{
  final String title;
  final String categoryId;
  const MealsScreen({required this.title,required this.categoryId,super.key});

  @override
  State<MealsScreen> createState() => _MealsScreenState();
}

class _MealsScreenState extends State<MealsScreen> {
double _opacity=0;  
@override
void initState() {
  super.initState();

  WidgetsBinding.instance.addPostFrameCallback((_) {
    setState(() {
      _opacity = 1;
    });
  });
}
  @override
  Widget build(BuildContext context){
   List<MealsModel> filteredMeals= MealsData.meals.where((meal){
        return meal.categories.contains(widget.categoryId);
    }).toList();
    return Scaffold(

      appBar: AppBar(title: Text(widget.title,style:TextStyle(fontSize:26,
      fontWeight: FontWeight.bold,
      color: Colors.white)),
      backgroundColor:Theme.of(context).colorScheme.primary),
      body:ListView.builder(        
        itemCount: filteredMeals.length,
        itemBuilder:(context,index){
              return InkWell(
               onTap:(){
                Navigator.of(context).push(
                  MaterialPageRoute(builder:(context) => MealsDetailScreen(
                    meal:filteredMeals[index]),),
                );
               },
                child: AnimatedOpacity(
                  duration:Duration(milliseconds:500),
                  opacity:_opacity,
                  child: Card(
                    clipBehavior: Clip.hardEdge,
                    elevation: 2,
                    child:Stack(children: [
                    Image.network(
                    filteredMeals[index].imageURL,
                    fit: BoxFit.cover),
                    Positioned(
                      bottom:0,
                      right:0,
                      left:0,
                      child: Container(   
                      color: Colors.black54, 
                      padding: EdgeInsets.symmetric(vertical:6,horizontal: 44),                
                      child: Column(
                        children: [
                          Text(                  
                          filteredMeals[index].title,
                          style: TextStyle(color: Colors.white,
                          fontWeight:FontWeight.bold,
                          fontSize: 20 )),
                          SingleChildScrollView(
                            scrollDirection: Axis.horizontal,
                            
                            child: Row(
                              children: [
                                ItemTrait(
                                text: filteredMeals[index].duration.toString(), 
                                icon: Icons.schedule
                                ),
                                SizedBox(width:5),
                                ItemTrait(
                                text: filteredMeals[index].complexity.name, 
                                icon: Icons.work),
                                SizedBox(width: 5,),
                                ItemTrait(
                                text: filteredMeals[index].affordability.name, 
                                icon: Icons.attach_money
                               ),
                             ],
                                                   ),
                          ),
                  
                        ],
                      ),),
                    )],),
                  ),
                ),
              );
              
      },),
    );
  }
}