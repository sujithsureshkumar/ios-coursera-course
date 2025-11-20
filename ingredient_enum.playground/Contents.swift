enum Ingredient: String {
    case Tomatoes = "tomatoes"
    case romaineLettuce = "romain lettuce"
    case olives = "olives"
    
}

let ingredient = Ingredient.Tomatoes

switch ingredient {
case .Tomatoes :
    print("We use \(ingredient.rawValue) that has the richest flavor from all the lettuces")
    
    
case .romaineLettuce:
    print("We use \(ingredient.rawValue) that has the richest flavor from all the lettuces")
case .olives:
    print("We use \(ingredient.rawValue) that has the richest flavor from all the lettuces")
}


enum RecipeInformation {
    case allergens(information : String)
}

let recipeInformation = RecipeInformation.allergens(information: "roasted nut")

switch recipeInformation {
    
case .allergens(let information): print("The meal includes the following allergens: \(information)")
}
