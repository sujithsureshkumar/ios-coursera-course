//
//  DessertMenuItems.swift
//  little_lemon_dinner_menu
//
//  Created by Sujith S on 14/12/23.
//

import Foundation
var dessertMenuItems : [MenuItem] = [
    MenuItem(id : UUID() ,title: "Tiramisu", ingredient: [ "Tiramisu"],  price: 20.0 ,menuCategory:MenuCategory.Dessert , orders: 4),
    MenuItem(id : UUID() ,title: "Chocolate mousse", ingredient: [ "Chocolate","Sugar"],  price: 20.0 ,menuCategory:MenuCategory.Dessert , orders: 4),
    MenuItem(id : UUID() ,title: "Angel food cake", ingredient: [ "Chocolate"],  price: 20.0 ,menuCategory:MenuCategory.Dessert , orders: 4),
    MenuItem(id : UUID() ,title: "Roasted strawberry crumble", ingredient: [ "Roasted strawberry crumble"],  price: 20.0 ,menuCategory:MenuCategory.Dessert , orders: 4)
    
]
