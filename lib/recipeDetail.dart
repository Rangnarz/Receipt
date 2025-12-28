import 'package:flutter/material.dart';
import 'package:moblieapp/Model/recipe.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

 
class RecipeDetail extends StatefulWidget {
  final Recipe recipe;
  RecipeDetail({super.key, required this.recipe});
  
  
  @override
  State<StatefulWidget> createState() {
    return RecipeDetailState();
  }
}
class RecipeDetailState extends State<RecipeDetail> {
  int _sliderVal = 1;
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Recipe Detail'),
      ),
      body: Center(
        child: Column(
          children: <Widget> [
            Image(image: AssetImage(widget.recipe.imageUrl)),
            const SizedBox(height: 20.0),
            Text(
              widget.recipe.imgLabel,
              style: GoogleFonts.patrickHand(
                fontSize: 36.0,
                
              ),
            ),
            const SizedBox(height: 10.0),
            Text(widget.recipe.description,style: GoogleFonts.patrickHand( 
                    textStyle: TextStyle(fontSize: 20),
                ),),
 
            Expanded(child: Padding(padding: const EdgeInsets.all(8.0),
            child: ListView.builder(
              itemBuilder: (BuildContext context, int index) {
                // 2 tps salt
                final Ingredient = widget.recipe.ingredients[index];
                final adjustedQuantity = widget.recipe.ingredients[index].quantity;
                return Text('${adjustedQuantity * _sliderVal} ${Ingredient.unit} ${Ingredient.name}',
                  style: GoogleFonts.caveat( 
                    textStyle: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
                ),    
                );
              },
              itemCount: widget.recipe.ingredients.length,))),
 
            Slider(
              min: 1,
              max: 10,
              divisions: 10,
              label: '${(_sliderVal)} servings',
              value: _sliderVal.toDouble(),
              onChanged: (newValue) {
                setState(() {
                  _sliderVal = newValue.round();
                });
              }
            )
          ],
        ),
      ),
    );
  }
  
}
 