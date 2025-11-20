//
//  MenuItemProtocol.swift
//  little_lemon_dinner_menu
//
//  Created by Sujith S on 07/12/23.
//

import Foundation

protocol MenuItemProtocol {
    var title : String  {get}
    var ingredient : [String] {get set}
    
    var id : UUID {get}
    var price : Double {get set}
    var menuCategory : MenuCategory {get}
    var orders : Int {get set}
}
