
import 'package:meal_app/models/meals_model.dart';

class MealsData {
  static List<MealsModel> meals = [
  MealsModel(
    id: 'm1',
    categories:  ['c1'],
    title: 'Masala Dosa',
    imageURL:
        'https://vismaifood.com/storage/app/uploads/public/8b4/19e/427/thumb__700_0_0_0_auto.jpg',
    ingredients:  [
      'Dosa batter',
      'Potatoes',
      'Onions',
      'Green chilies',
      'Mustard seeds',
      'Curry leaves',
    ],
    steps:  [
      'Prepare the potato masala.',
      'Heat a pan and spread dosa batter.',
      'Add filling and fold dosa.',
      'Serve hot with chutney and sambar.',
    ],
    duration: 30,
    complexity: Complexity.simple,
    affordability: Affordability.affordable,
    isGlutenFree: true,
    isVegan: true,
    isVegetarian: true,
  ),

   MealsModel(
    id: 'm2',
    categories: ['c2'],
    title: 'Doi Maach',
    imageURL:'https://www.myfridayfoodswings.com/wp-content/uploads/2016/11/doimachh4.jpg',
    ingredients: [
      'Fish Steaks(Rohu or Catla which are carps)',
      'Fine chopped onions',
      'Ginger garlic paste',
      'Yogurt',
      'Turmeric powder',
      'Red Chilli powder',
      'Garam Masala',
      'Coriander and Cumin powder',
      'Whole spices like a couple of bay leaves,2-3 green cardamoms,1-2 cloves and cumin seeds',
      'Mustard oil',
      'Salt to taste and a bit of sugar',
      'Chopped green chillies(slit lengthwise)',
    ],
    steps: [
      'Marinate the fish steaks with 2 tsp turmeric and 1 tsp salt.',
      'Heat 5 tbsp of mustard oil in a pan.',
      'Slide in the fish steaks slowly and fry both sides until golden brown. Keep aside.',
      'In another pan, heat 3 tbsp of oil and throw in the bay leaves, cumin seeds, cloves, cardamom and cinnamon stick.',
      'Allow 2 mins until the oil gets fragrant.',
      'Add in the onion paste and fry for couple of mins.',
      'Add in the ginger, garlic paste and fry for 3-4 minutes over medium flame or until the oil leaves the side of the pan.',
      'Meanwhile, whisk the yogurt along with 1/2 cup of water and the turmeric powder, cumin powder, coriander powder and the red chili powder and add it to the pan.',
      'Stir and mix everything in. Throw in the green chilies and let it cook for 4-5 mins.',
      'Depending on the consistency required you could add 1/4 cup of water at this stage but this is optional.',
      'Add the fried fish steaks to the simmering sauce as it reduces.',
       'Add salt and sugar to taste.',
       'When the consistency of the sauce looks right, remove from the stove.'
       'Add garam masala and mix it in.',
     
    ],
    duration: 40,
    complexity: Complexity.challenging,
    affordability: Affordability.pricey,
    isGlutenFree: true,
    isVegan: false,
    isVegetarian: false,
  ),

   MealsModel(
    id: 'm3',
    categories: ['c3'],
    title: 'Butter Chicken',
    imageURL:'https://masalaandchai.com/wp-content/uploads/2022/03/Butter-Chicken.jpg',
        
    ingredients: [
      'Chicken',
      'Tomatoes',
      'Butter',
      'Cream',
      'Spices',
    ],
    steps: [
      'Marinate chicken.',
      'Grill or roast chicken.',
      'Prepare tomato gravy.',
      'Combine and simmer.',
    ],
    duration: 50,
    complexity: Complexity.hard,
    affordability: Affordability.luxurious,
    isGlutenFree: true,
    isVegan: false,
    isVegetarian: false,
  ),

   MealsModel(
    id: 'm4',
    categories: ['c4'],
    title: 'Dal Baati Churma',
    imageURL:
        'https://www.secondrecipe.com/wp-content/uploads/2020/11/dal-bati-churma-720x620.jpg',
    ingredients: [
      'Wheat flour',
      'Mixed lentils',
      'Ghee',
      'Jaggery',
    ],
    steps: [
      'Prepare baati dough and bake.',
      'Cook dal with spices.',
      'Crush baati with ghee and jaggery.',
      'Serve hot.',
    ],
    duration: 60,
    complexity: Complexity.challenging,
    affordability: Affordability.affordable,
    isGlutenFree: false,
    isVegan: true,
    isVegetarian: true,
  ),

   MealsModel(
    id: 'm5',
    categories: ['c5'],
    title: 'Gujarati Thepla',
    imageURL:
        'https://cdn3.foodviva.com/static-content/food-images/gujarati-recipes/thepla-recipe/thepla-recipe.jpg',
    ingredients: [
      'Whole wheat flour',
      'Fenugreek leaves',
      'Spices',
      'Oil',
    ],
    steps: [
      'Prepare dough.',
      'Roll thin theplas.',
      'Cook on tawa until golden.',
    ],
    duration: 25,
    complexity: Complexity.simple,
    affordability: Affordability.affordable,
    isGlutenFree: false,
    isVegan: true,
    isVegetarian: true,
  ),

   MealsModel(
    id: 'm6',
    categories: ['c7'],
    title: 'Hyderabadi Biryani',
    imageURL:
        'https://hinzcooking.com/wp-content/uploads/2019/08/Hyderabadi-Chicken-Dum-Biryani-Recipe-3.jpg',
    ingredients: [
      'Basmati rice',
      'Chicken',
      'Yogurt',
      'Fried onions',
      'Whole spices',
    ],
    steps: [
      'Marinate chicken.',
      'Parboil rice.',
      'Layer and dum cook.',
    ],
    duration: 70,
    complexity: Complexity.hard,
    affordability: Affordability.luxurious,
    isGlutenFree: true,
    isVegan: false,
    isVegetarian: false,
  ),

  MealsModel(
    id: 'm7',
    categories: ['c8'],
    title: 'Kaju Katli',
    imageURL:
        'https://upload.wikimedia.org/wikipedia/commons/thumb/a/ac/Kaju_katli_sweet.jpg/1280px-Kaju_katli_sweet.jpg',
    ingredients: [
      'Cashew nuts',
      'Sugar',
      'Cardamom',
    ],
    steps: [
      'Grind cashews.',
      'Cook with sugar syrup.',
      'Roll and cut diamonds.',
    ],
    duration: 20,
    complexity: Complexity.simple,
    affordability: Affordability.pricey,
    isGlutenFree: true,
    isVegan: false,
    isVegetarian: true,
  ),
  MealsModel(id: 'm8',categories: ['c3'],title: 'Chole Bhature',
  imageURL: 'https://www.homemakerjob.com/wp-content/uploads/2022/05/Chhole-Bhatura-Recipe-Main-Photo-image-by-homemakerjob.com_.jpg',
  ingredients: [
    'Refined Wheat Flour',
    'Yeast or Yogurt',
    'Salt',
    'Oil',
    'White Chickpeas',
    'Onions',
    'Tomatoes',
    'Garlic Ginger Chilli paste',
    'Garam Masala or Chole Masala'],
    steps: [
      'Boil the chickpeas in pressure cooker',
      'Fry the chopped onions until golden brown',
      'Then add ginger garlic paste and fry until rawness disappears',
      'Add Tomato paste and fry until rawness disappears',
      'Add boiled chickpeas and mix well ',
      'Then add salt and water',
      'Finally add the garam or chole masala and mix well and cook for sometime keeping the vessel covered',
      'Knead the flour with water and yeast to make a dough',
      'Apply oil and cover it.Then allow it to rest for sometime',
      'Make small balls and spread/flatten one by one',
      'Fry in pre heated oil',      
      'Serve with pickles and sliced onions'
    ],
    duration: 60,
    complexity: Complexity.challenging,
    affordability: Affordability.pricey,
    isGlutenFree: false,
    isVegan: true,
    isVegetarian: true),
    MealsModel(id: 'm9', categories:['c6'], title:'Mutton Rogan Josh',
     imageURL: 'https://www.whiskaffair.com/wp-content/uploads/2019/02/Mutton-Rogan-Josh-2-1.jpg', 
     ingredients: ['Tender Mutton',
                    'Aromatic whole and ground spices',
                    'Kashmiri Red Chilli for color' ,
                    'Yogurt for tanginess',
                    'Oil or Ghee for fat',
                    'Saffron and Chopped onions'], 
    steps: ['Soak saffron in hot milk if using. Lightly crush whole spices. In a separate bowl, whisk yogurt with ground spices and salt.', 
            'Heat oil or ghee, add whole spices and other aromatics, letting them crackle. Add lamb pieces and sear until browned.',
             'Reduce heat, stir in the spiced yogurt mixture, cooking until oil separates. Add hot water (or stock) and saffron milk, mixing well.',
             'Cover and simmer on low heat for 45–60 minutes, or until the lamb is very tender and oil floats to the top. Stir and add water as needed.',
             'Adjust salt. Optionally, infuse ghee with ratan jot for vibrant color and pour over the curry. Serve hot. '
              ]
                    , 
    complexity: Complexity.challenging,
    
     affordability: Affordability.pricey,         
     
     duration: 60,
     
     isGlutenFree: true, isVegan: false, isVegetarian: false),
  MealsModel(
  id: 'm10',
  categories: ['c8'], 
  title: 'Sheer Khurma',
  imageURL:'https://foodtrails25.com/wp-content/uploads/2023/04/Sheer-Khurma-featured.jpg',
  ingredients: ['1/2 cup vermicelli (seviyan)',
    '8-10 dates (chopped)',
    '2 tbsp sugar',
    '2 tbsp ghee',
    '10-12 almonds (sliced)',
    '10-12 cashews',
    '1 tbsp raisins',
    '2-3 cardamom pods',
    'A few strands of saffron'
  ],
  steps: [
    'Heat ghee in a pan and roast vermicelli until golden brown.',
    'In another pan, boil the milk and let it simmer.',
    'Add roasted vermicelli to the milk and cook for a few minutes.',
    'Add chopped dates, sugar, and cardamom.',
    'Fry dry fruits in ghee and add to the mixture.',
    'Add saffron and simmer until thickened.',
    'Serve warm or chilled.'
  ],
  complexity: Complexity.simple,
  affordability: Affordability.affordable,
  duration: 30,
  isGlutenFree: false,
  isVegan: false,
  isVegetarian: true,
),
    
];



}


