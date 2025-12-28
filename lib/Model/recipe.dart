class Recipe {
  String imgLabel;
  String imageUrl;
  Recipe(this.imgLabel, this.imageUrl);

  static List<Recipe> samples = 
      [
        Recipe('assets/images/GreenThaiFishCurry.webp','Thai Green Fish Curry'),
        Recipe('assets/images/northernlarb.webp','Northern Larb'),
        Recipe('assets/images/PadThai.webp','Pad Thai'),
        Recipe('assets/images/ThaiFishcakes.webp','Thai Fishcakes'),
        Recipe('assets/images/tigersalad.webp','Tiger Salad'),      ];
}