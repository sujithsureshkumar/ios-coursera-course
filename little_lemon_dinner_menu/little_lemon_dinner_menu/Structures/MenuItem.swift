//
//  MenuItem.swift
//  little_lemon_dinner_menu
//
//  Created by Sujith S on 07/12/23.
//

import Foundation

struct MenuItem : MenuItemProtocol {
    let id: UUID
    
    var price: Double
    
    let menuCategory: MenuCategory
    
    var orders: Int
    
    let title: String
    
    var ingredient: [String]
    
    init(id: UUID , title: String, ingredient: [String] ,price: Double ,menuCategory: MenuCategory , orders: Int ) {
        self.id = id
        self.title = title
        self.ingredient = ingredient
        self.price = price
        self.menuCategory = menuCategory
        self.orders = orders
    }
}
