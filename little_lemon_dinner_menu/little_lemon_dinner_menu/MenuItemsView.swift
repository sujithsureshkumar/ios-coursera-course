//
//  MenuItemsView.swift
//  little_lemon_dinner_menu
//
//  Created by Sujith S on 05/12/23.
//

import SwiftUI

struct MenuItemsView: View {
    @State var showingBottomSheet = false
    @StateObject var menuViewViewModel = MenuViewViewModel()
    var body: some View {
        NavigationView {
            VStack(alignment: .leading){
//                HStack {
//                    Spacer()
//                    Image(systemName: "globe")
//                        .imageScale(.large).padding(.trailing, 20)
//                        .foregroundStyle(.tint).onTapGesture {
//                            showingBottomSheet.toggle()
//                        }
//                }
//                
//                HStack {
//                    Text("Menu").font(.system(size: 30)).fontWeight(.bold).foregroundColor(.black).padding(.leading, 20)
//                    
//                    Spacer()
//                }
                ScrollView() {
                    VStack(alignment: .leading) {
                        Text("Food").font(.system(size: 25)).foregroundColor(.black).padding(EdgeInsets(top: 2, leading: 20, bottom: 0, trailing: 20))
                        LazyVGrid(columns:[
                            // 3
                            GridItem(.flexible(), spacing: 5),
                            GridItem(.flexible(), spacing: 5),
                            GridItem(.flexible(), spacing: 5)
                            // 4
                        ], spacing: 10) {
                            
                            
                            ForEach(menuViewViewModel.foodMenuItemsList, id: \.id) {item in
                                NavigationLink(destination: MenuItemsDetailsView() ){
                                    GridTileView( title: item.title)
                                }
                                
                            }
                                
                            
                            
                            
                            
                        }.padding([.leading,.trailing],5)
                        
                        
                        Text("Drinks").font(.system(size: 25)).foregroundColor(.black).padding(EdgeInsets(top: 2, leading: 20, bottom: 0, trailing: 20))
                        LazyVGrid(columns:[
                            // 3
                            GridItem(.flexible(minimum: 40), spacing: 0),
                            GridItem(.flexible(minimum: 40), spacing: 0),
                            GridItem(.flexible(minimum: 40), spacing: 0)
                            // 4
                        ],
                                  alignment: .center,
                                  
                                  spacing: 10) {
                            
                            ForEach(menuViewViewModel.drinkMenuItemsList, id: \.id) {item in
                                GridTileView( title: item.title)
                            }
                            
                            
                            
                        }.padding([.leading,.trailing],5)
                        
                        
                        
                        Text("Dessert").font(.system(size: 25)).foregroundColor(.black).padding(EdgeInsets(top: 2, leading: 20, bottom: 0, trailing: 20))
                        LazyVGrid(columns:[
                            // 3
                            GridItem(.flexible(minimum: 40), spacing: 0),
                            GridItem(.flexible(minimum: 40), spacing: 0),
                            GridItem(.flexible(minimum: 40), spacing: 0)
                            // 4
                        ],
                                  alignment: .center,
                                  
                                  spacing: 10) {
                            
                            ForEach(menuViewViewModel.dessertMenuItemsList, id: \.id) {item in
                                GridTileView( title: item.title)
                            }
                            
                            
                            
                        }.padding([.leading,.trailing],5)
                        
                        
                        
                        
                    }
                    
                    
                }
                .environmentObject(menuViewViewModel)
                
                    
                
                
                
            }.navigationBarTitle("Menu")
                //.navigationBarHidden(true)
                .navigationBarTitleDisplayMode(.inline)
                .navigationBarItems(trailing:Image(systemName: "globe")
                    .imageScale(.large).padding(.trailing, 20)
                    .foregroundStyle(.tint).onTapGesture {
                        showingBottomSheet.toggle()
                    })
            .sheet(isPresented:$showingBottomSheet){
                
                BottomSheetView(showingBottomSheet: $showingBottomSheet)
                
            }
        }
        
        
    }
}

#Preview {
    MenuItemsView()
}

struct BottomSheetView: View {
    @Binding var showingBottomSheet : Bool
    var body: some View {
        VStack(alignment: .leading ,spacing: 0 ) {
            Group {
                HStack{
                    Spacer()
                    Text("Done").font(.system(size: 20)).foregroundStyle(.tint).padding().onTapGesture {
                        showingBottomSheet.toggle()
                    }
                }
                
                Text("Filter").font(.system(size: 28)).fontWeight(.bold).foregroundColor(.black).padding(.bottom,20)
                
                FilterTitleView(title: "SELECTED CATEGORIES")
            }.padding(.leading, 20)
            
           
            
         
            Group {
                
                ForEach((1...3), id: \.self){
                    i in  CustomListTileView(title: "Food")
                }
               
            }
          
            FilterTitleView(title: "SORT BY").padding([.leading,.top], 20)
            
            
                
            ForEach((1...3), id: \.self){
                    i in  CustomListTileView(title: "Most Popular")
                }
               
            
           
           
            
            Spacer()
            
        }
        //.padding(20)
        .background(Color(hex: "#f2f2f6"))
    }
}

struct CustomListTileView: View {
    var title: String
    var body: some View {
        Group {
            Text(title).font(.system(size: 20)).fontWeight(.regular).foregroundColor(.black).padding().frame(maxWidth: .infinity , alignment: .leading).background(Color.white)
            Divider()
        }
    }
}

struct FilterTitleView: View {
    var title: String
    var body: some View {
        Text(title).font(.caption)
            .foregroundColor(.gray).padding(.bottom,10)
    }
}

struct GridTileView: View {
    let title : String
    var body: some View {
        VStack(spacing:10) {
            Rectangle().frame(width: 110, height: 80).foregroundColor(Color.black)
            
            Text("\(title) ").font(.system(size: 20)).foregroundColor(.black)
        }
    }
}
