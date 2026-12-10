Role.create(name:'Admin')
Role.create(name:'Asistant')
Role.create(name:'Tester')
Role.create(name:'Registered')
Role.create(name:'Unregistered')

User.create(email: "german_sjj4@hotmail.com",password_digest: BCrypt::Password.create('25061996sayan5'), role_id: 1)
User.create(email: "paulinahumaran1@gmail.com",password_digest: BCrypt::Password.create('teAmoBarryAllen'))

u1 = User.find(1)

m1 = Measure.create(name: "Piezas", group: 3, equivalent: 1)
m2 = Measure.create(name: "Gramos", group: 1, equivalent: 1)
m3 = Measure.create(name: "Kilogramos", group: 1, equivalent: 1000)
m4 = Measure.create(name: "Mililitros", group: 2, equivalent: 1)
m5 = Measure.create(name: "Litros", group: 2, equivalent: 1000)
m6 = Measure.create(name: "Cucharadas", group: 2, equivalent: 14.79)
m7 = Measure.create(name: "Tazas", group: 2, equivalent: 236.588)
m8 = Measure.create(name: "Rebanadas", group: 3, equivalent: 1)

d1 = Dish.create(name: "Cochinita Pibil", description: "La cochinita pibil es un plato típico de la región de Yucatán en México. Antiguamente los mayas lo cocinaban en un horno subterráneo, ahora se puede preparar en un horno convencional dejando marinar toda la noche. Se sirve con cebolla encurtida con chile habanero.", recipe: "https://www.kiwilimon.com/receta/carnes-y-aves/cochinita-pibil-yucateca", image: "https://cdn.kiwilimon.com/recetaimagen/495/th5-640x426-2200.jpg", user_id: u1.id)

d7 = Dish.create(name: "Tacos de pollo", description: "Tacos caseros de pollo con cebolla, jitomate y cilantro.", recipe: "Cocina el pollo, deshébralo y sírvelo en tortillas calientes con cebolla, jitomate, cilantro y limón.", user_id: u1.id)
d8 = Dish.create(name: "Arroz rojo", description: "Arroz mexicano cocinado con jitomate, ajo y cebolla.", recipe: "Licúa jitomate, ajo y cebolla. Sofríe el arroz con aceite, agrega la mezcla y cocina tapado hasta que el arroz esté suave.", user_id: u1.id)
d9 = Dish.create(name: "Quesadillas de champiñones", description: "Quesadillas de champiñones salteados con queso derretido.", recipe: "Saltea los champiñones con cebolla y aceite. Rellena las tortillas con champiñones y queso, y caliéntalas hasta que el queso se derrita.", user_id: u1.id)
d10 = Dish.create(name: "Ensalada de aguacate y jitomate", description: "Ensalada fresca con aguacate, jitomate, limón y cilantro.", recipe: "Corta el aguacate, el jitomate y la cebolla. Mezcla con cilantro, jugo de limón y sal.", user_id: u1.id)
d11 = Dish.create(name: "Pasta con tomate y ajo", description: "Pasta sencilla con jitomate, ajo, aceite de oliva y queso.", recipe: "Cuece la pasta. Sofríe el ajo y el jitomate en aceite, mezcla con la pasta y termina con queso.", user_id: u1.id)
d12 = Dish.create(name: "Frijoles de olla", description: "Frijoles negros cocidos lentamente con ajo y cebolla.", recipe: "Enjuaga los frijoles y cuécelos en agua con ajo y cebolla hasta que estén suaves. Agrega sal al gusto.", user_id: u1.id)
d13 = Dish.create(name: "Salsa mexicana", description: "Salsa fresca de jitomate, cebolla, chile serrano y cilantro.", recipe: "Pica el jitomate, la cebolla, el chile y el cilantro. Mezcla con jugo de limón y sal al gusto.", user_id: u1.id)

i1 = Ingredient.create(name:"hoja de plátano", description: "pasado por la flama para ablandarlo", image:"https://cdn.pixabay.com/photo/2014/09/21/06/49/banana-leaves-454713_960_720.jpg", user_id: u1.id)
i2 = Ingredient.create(name:"pierna de cerdo", description: "kilos", image:"https://cdn.pixabay.com/photo/2017/11/05/02/37/meat-2919412_960_720.png", user_id: u1.id)
i3 = Ingredient.create(name:"lomo de cerdo", description: "kilos", image:"https://upload.wikimedia.org/wikipedia/commons/2/2d/Cinta_de_lomo_de_cerdo%2C_corte_de_lomo.jpg", user_id: u1.id)

i_cebolla = Ingredient.create(name: "cebolla", description: "cebolla blanca, pelada y picada", user_id: u1.id)
i_ajo = Ingredient.create(name: "ajo", description: "dientes de ajo pelados", user_id: u1.id)
i_jitomate = Ingredient.create(name: "jitomate", description: "jitomate maduro", user_id: u1.id)
i_chile = Ingredient.create(name: "chile serrano", description: "chile fresco al gusto", user_id: u1.id)
i_aguacate = Ingredient.create(name: "aguacate", description: "aguacate maduro", user_id: u1.id)
i_limon = Ingredient.create(name: "limón", description: "limón fresco", user_id: u1.id)
i_cilantro = Ingredient.create(name: "cilantro", description: "hojas de cilantro fresco", user_id: u1.id)
i_arroz = Ingredient.create(name: "arroz", description: "arroz blanco crudo", user_id: u1.id)
i_frijoles = Ingredient.create(name: "frijoles negros", description: "frijoles negros secos", user_id: u1.id)
i_queso = Ingredient.create(name: "queso", description: "queso para fundir", user_id: u1.id)
i_tortillas = Ingredient.create(name: "tortillas de maíz", description: "tortillas de maíz", user_id: u1.id)
i_pollo = Ingredient.create(name: "pechuga de pollo", description: "pechuga de pollo sin hueso", user_id: u1.id)
i_pasta = Ingredient.create(name: "pasta", description: "pasta seca de tu elección", user_id: u1.id)
i_champinones = Ingredient.create(name: "champiñones", description: "champiñones limpios y rebanados", user_id: u1.id)
i_aceite = Ingredient.create(name: "aceite de oliva", description: "aceite de oliva", user_id: u1.id)
i_sal = Ingredient.create(name: "sal", description: "sal al gusto", user_id: u1.id)

DishIngredient.create(dish: d1, ingredient: i1, quantity: 1.200, measure_id: 1)
DishIngredient.create(dish: d1, ingredient: i2, quantity: 1.400, measure_id: 7)
DishIngredient.create(dish: d1, ingredient: i3, quantity: 1.600, measure: m2)

DishIngredient.create(dish: d7, ingredient: i_pollo, quantity: 600, measure: m2)
DishIngredient.create(dish: d7, ingredient: i_tortillas, quantity: 12, measure: m1)
DishIngredient.create(dish: d7, ingredient: i_cebolla, quantity: 1, measure: m1)
DishIngredient.create(dish: d7, ingredient: i_jitomate, quantity: 2, measure: m1)
DishIngredient.create(dish: d7, ingredient: i_cilantro, quantity: 20, measure: m2)
DishIngredient.create(dish: d7, ingredient: i_limon, quantity: 2, measure: m1)

DishIngredient.create(dish: d8, ingredient: i_arroz, quantity: 2, measure: m7)
DishIngredient.create(dish: d8, ingredient: i_jitomate, quantity: 3, measure: m1)
DishIngredient.create(dish: d8, ingredient: i_ajo, quantity: 2, measure: m1)
DishIngredient.create(dish: d8, ingredient: i_cebolla, quantity: 0.5, measure: m1)
DishIngredient.create(dish: d8, ingredient: i_aceite, quantity: 2, measure: m6)
DishIngredient.create(dish: d8, ingredient: i_sal, quantity: 1, measure: m6)

DishIngredient.create(dish: d9, ingredient: i_tortillas, quantity: 8, measure: m1)
DishIngredient.create(dish: d9, ingredient: i_queso, quantity: 200, measure: m2)
DishIngredient.create(dish: d9, ingredient: i_champinones, quantity: 250, measure: m2)
DishIngredient.create(dish: d9, ingredient: i_cebolla, quantity: 0.5, measure: m1)
DishIngredient.create(dish: d9, ingredient: i_aceite, quantity: 1, measure: m6)

DishIngredient.create(dish: d10, ingredient: i_aguacate, quantity: 2, measure: m1)
DishIngredient.create(dish: d10, ingredient: i_jitomate, quantity: 2, measure: m1)
DishIngredient.create(dish: d10, ingredient: i_cebolla, quantity: 0.5, measure: m1)
DishIngredient.create(dish: d10, ingredient: i_limon, quantity: 1, measure: m1)
DishIngredient.create(dish: d10, ingredient: i_cilantro, quantity: 15, measure: m2)
DishIngredient.create(dish: d10, ingredient: i_sal, quantity: 1, measure: m6)

DishIngredient.create(dish: d11, ingredient: i_pasta, quantity: 250, measure: m2)
DishIngredient.create(dish: d11, ingredient: i_jitomate, quantity: 3, measure: m1)
DishIngredient.create(dish: d11, ingredient: i_ajo, quantity: 3, measure: m1)
DishIngredient.create(dish: d11, ingredient: i_aceite, quantity: 2, measure: m6)
DishIngredient.create(dish: d11, ingredient: i_queso, quantity: 40, measure: m2)

DishIngredient.create(dish: d12, ingredient: i_frijoles, quantity: 250, measure: m2)
DishIngredient.create(dish: d12, ingredient: i_ajo, quantity: 2, measure: m1)
DishIngredient.create(dish: d12, ingredient: i_cebolla, quantity: 0.5, measure: m1)
DishIngredient.create(dish: d12, ingredient: i_sal, quantity: 1, measure: m6)

DishIngredient.create(dish: d13, ingredient: i_jitomate, quantity: 3, measure: m1)
DishIngredient.create(dish: d13, ingredient: i_cebolla, quantity: 0.5, measure: m1)
DishIngredient.create(dish: d13, ingredient: i_chile, quantity: 1, measure: m1)
DishIngredient.create(dish: d13, ingredient: i_cilantro, quantity: 15, measure: m2)
DishIngredient.create(dish: d13, ingredient: i_limon, quantity: 1, measure: m1)
DishIngredient.create(dish: d13, ingredient: i_sal, quantity: 1, measure: m6)

UserLikesDish.create(user: u1, dish: d1)

IngredientMeasure.create(ingredient_id: 1, measure_id: 1)
IngredientMeasure.create(ingredient_id: 1, measure_id: 6)

IngredientMeasure.create(ingredient_id: 2, measure_id: 7)
IngredientMeasure.create(ingredient_id: 2, measure_id: 2)
IngredientMeasure.create(ingredient_id: 2, measure_id: 5)
IngredientMeasure.create(ingredient_id: 2, measure_id: 6)

IngredientMeasure.create(ingredient: i3, measure: m2)
IngredientMeasure.create(ingredient_id: 3, measure_id: 3)
IngredientMeasure.create(ingredient_id: 3, measure_id: 4)
IngredientMeasure.create(ingredient_id: 3, measure_id: 8)

[[i_cebolla, [m1, m2]], [i_ajo, [m1, m2]], [i_jitomate, [m1, m2]],
 [i_chile, [m1, m2]], [i_aguacate, [m1]], [i_limon, [m1]],
 [i_cilantro, [m2]], [i_arroz, [m2, m7]], [i_frijoles, [m2, m7]],
 [i_queso, [m2]], [i_tortillas, [m1, m8]], [i_pollo, [m2, m3]],
 [i_pasta, [m2, m7]], [i_champinones, [m2]], [i_aceite, [m4, m6]],
 [i_sal, [m2, m6]]].each do |ingredient, measures|
  measures.each do |measure|
    IngredientMeasure.create(ingredient: ingredient, measure: measure)
  end
end

pt1 = PermissionType.create(name: "Dishes")
pt2 = PermissionType.create(name: "Ingredients")
pt3 = PermissionType.create(name: "Users")
pt4= PermissionType.create(name: "Roles")
pt5 = PermissionType.create(name: "Permissions")
pt6 = PermissionType.create(name: "Navigation")
pt7 = PermissionType.create(name:"Measures")

Permission.create(name:"create", description:"permission to create dishes", permission_type_id: pt1.id)
Permission.create(name:"edit", description:"permission to edit dishes", permission_type_id: pt1.id)
Permission.create(name:"delete", description:"permission to delete dishes", permission_type_id: pt1.id)
Permission.create(name:"create", description:"permission to create ingredients", permission_type_id: pt2.id)
Permission.create(name:"edit", description:"permission to edit ingredients", permission_type_id: pt2.id)
Permission.create(name:"delete", description:"permission to delete ingredients", permission_type_id: pt2.id)
Permission.create(name:"create", description:"permission to create measures", permission_type_id: pt7.id)
Permission.create(name:"edit", description:"permission to edit measures", permission_type_id: pt7.id)
Permission.create(name:"delete", description:"permission to delete measures", permission_type_id: pt7.id)
