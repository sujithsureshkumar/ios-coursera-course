//
//  MenuItemsDetailsView.swift
//  little_lemon_dinner_menu
//
//  Created by Sujith S on 05/12/23.
//

import SwiftUI

struct MenuItemsDetailsView: View {
    var body: some View {
        VStack() {
            HStack {
                
                Text("Food 5").font(.system(size: 28)).fontWeight(.bold).foregroundColor(.black).padding(.bottom,5)
                Spacer()
            }
            Image("Little Lemon logo").resizable().padding()
            
           
                Text("Price:").font(.system(size: 20)).fontWeight(.bold)
                Text("10.99").font(.system(size: 20)).padding(.bottom,10)
            
            
            
            Text("Ordered:").font(.system(size: 20)).fontWeight(.bold)
            Text("1,000").font(.system(size: 20)).padding(.bottom,10)
            
            Text("Ingredient:").font(.system(size: 20)).fontWeight(.bold)
            Text("spinach").font(.system(size: 20))
            Text("broccoli").font(.system(size: 20))
            Text("carrot").font(.system(size: 20))
            Text("pasta").font(.system(size: 20))
            
          
        }
        .padding()
    }
}

#Preview {
    MenuItemsDetailsView()
}
