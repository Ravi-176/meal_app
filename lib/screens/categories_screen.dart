import 'package:flutter/material.dart';
import 'package:meal_app/data/category_data.dart';
import 'package:meal_app/screens/meals_screen.dart';


class CategoriesScreen extends StatefulWidget{
  const CategoriesScreen({super.key});
  @override
  State<CategoriesScreen> createState() => _CategoriesScreenState(); 
}
class _CategoriesScreenState extends State<CategoriesScreen> {
  int? selectedIndex;
  @override
  Widget build(BuildContext context){
    return Scaffold( 
        
      appBar: AppBar(title: Text("Category",style: TextStyle(color: Colors.white,
      fontWeight: FontWeight.w700,
      fontSize: 26)),
      backgroundColor: Theme.of(context).colorScheme.primary,),
      
      backgroundColor:Colors.transparent,
      body: GridView(
        padding:EdgeInsets.all(20),
        gridDelegate:SliverGridDelegateWithFixedCrossAxisCount(        
        crossAxisCount:2,
        crossAxisSpacing: 15,
        mainAxisSpacing: 15,
        ),
        children:List.generate(categories.length,(index){
             return InkWell(
              onTap:(){
                setState((){
                  selectedIndex=index;
                });
                Navigator.of(context).push(MaterialPageRoute(builder:(context)=>MealsScreen(
                  categoryId: categories[index].id,
                  title: categories[index].title,),),);
              },
               child: AnimatedContainer(
                duration:const Duration(milliseconds: 1000),
                curve: Curves.easeInOut,
                padding: EdgeInsets.all(selectedIndex==index?20:16),
                
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(16),
                  gradient: LinearGradient(colors:[
                    categories[index].color.withOpacity(selectedIndex==index?0.7:0.4),
                    categories[index].color.withOpacity(selectedIndex==index?1.0:0.8),
                  ],
                  begin:Alignment.topLeft,
                  end:Alignment.bottomRight
                  ),
                  
                ),
                child: Text(categories[index].title,
                style:TextStyle(color: Colors.white,fontSize: 20)
                ),
               ),
             );
          }),
        ),
    );
  }
}