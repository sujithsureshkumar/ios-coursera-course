//
//  DrinkMenuItems.swift
//  little_lemon_dinner_menu
//
//  Created by Sujith S on 14/12/23.
//

import Foundation

var drinkMenuItems : [MenuItem] = [
    MenuItem(id : UUID() ,title: "Wine", ingredient: [ "Wine"],  price: 20.0 ,menuCategory:MenuCategory.Drink , orders: 7),
    MenuItem(id : UUID() ,title: "Coffee", ingredient: [ "Coffee powder","Sugar"],  price: 20.0 ,menuCategory:MenuCategory.Drink , orders: 7),
    MenuItem(id : UUID() ,title: "Lemonade", ingredient: [ "Lemonade"],  price: 20.0 ,menuCategory:MenuCategory.Drink , orders: 7),
    MenuItem(id : UUID() ,title: "Iced tea", ingredient: [ "Iced tea"],  price: 20.0 ,menuCategory:MenuCategory.Drink , orders: 7),
    MenuItem(id : UUID() ,title: "Hot chocolate", ingredient: [ "Chocolate","sugar"],  price: 20.0 ,menuCategory:MenuCategory.Drink , orders: 7),
    MenuItem(id : UUID() ,title: "Juice", ingredient: [ "Sugar","Lemon"],  price: 20.0 ,menuCategory:MenuCategory.Drink , orders: 7),
    MenuItem(id : UUID() ,title: "Milkshake", ingredient: [ "Milk","Sugar"],  price: 20.0 ,menuCategory:MenuCategory.Drink , orders: 7),
    MenuItem(id : UUID() ,title: "Water", ingredient: [ "water"],  price: 20.0 ,menuCategory:MenuCategory.Drink , orders: 7)
    
]
