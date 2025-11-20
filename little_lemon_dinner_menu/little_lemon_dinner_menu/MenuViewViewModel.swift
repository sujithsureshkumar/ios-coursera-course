//
//  MenuViewViewModel.swift
//  little_lemon_dinner_menu
//
//  Created by Sujith S on 14/12/23.
//

import Foundation
class MenuViewViewModel :ObservableObject{
    var foodMenuItemsList : [MenuItem] = foodMenuItems
    var drinkMenuItemsList : [MenuItem] = drinkMenuItems
    var dessertMenuItemsList : [MenuItem] = dessertMenuItems
    
//    init(foodMenuItems : [MenuItem], drinkdMenuItems : [MenuItem],dessertMenuItems : [MenuItem]) {
//        self.foodMenuItems = foodMenuItems
//        self.drinkdMenuItems = drinkdMenuItems
//        self.dessertMenuItems = drinkdMenuItems
//    }
}
