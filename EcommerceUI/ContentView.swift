//
//  ContentView.swift
//  EcommerceUI
//
//  Created by Ajay teja on 01/03/26.
//

import SwiftUI

struct ContentView: View {
    @State var textField: String = ""
    @State var selected = 0
    var categories = ["Denim","AllenSolly","Jockey", "US Polo"]
    var body: some View {
        GeometryReader { geometry in
            NavigationStack {
                ZStack {
                    Color("background").ignoresSafeArea()
                    
                    ScrollView(showsIndicators: false) {
                        VStack(alignment: .leading) {
                            TopBarView().padding()
                            SloganView().padding()
                            SearchView(text: $textField)
                            ScrollView(.horizontal, showsIndicators: false) {
                                HStack {
                                    ForEach(0..<categories.count) { i in
                                        Button {
                                            self.selected = i
                                        } label: {
                                            CategoriesView(isActive: selected == i, category: categories[i])
                                        }
                                    }
                                }
                            }
                            Text("Trending")
                                .font(.title)
                                .fontWeight(.semibold)
                                .padding(.horizontal,10)
                            ScrollView(.horizontal, showsIndicators: false) {
                                HStack {
                                    ForEach(0..<4) { i in
                                        ProductView(image: "shirt\(i+1)")
                                    }
                                }
                            }
                            
                            
                        }
                    }
                    
                }
                
            }
        }
    }
}
    
    #Preview {
        ContentView()
    }
    
    struct TopBarView: View {
        var body: some View {
            HStack {
                Button {
                    
                } label: {
                    Image(systemName: "square.and.arrow.up.fill")
                        .padding(.all,10)
                        .background(Color.white)
                        .cornerRadius(10)
                        .foregroundColor(Color("primary"))
                        .font((.system(size: 20)))
                }
                Spacer()
                Button {
                    
                } label: {
                    Image(systemName: "person.fill")
                        .resizable()
                        .frame(width: 25,height: 30)
                        .padding(.all,5)
                        .foregroundColor(Color("primary"))
                        .background(Color.white)
                }

                
            }.padding(.horizontal)
        }
    }

struct SloganView: View {
    var body: some View {
        VStack {
            Text("Discover\nYour")
                .font((.system(size: 28)))
                .fontWeight(.regular)
                .foregroundColor(Color("primary"))
            + Text(" Next Style!")
                .font((.system(size: 38)))
                .fontWeight(.bold)
                .foregroundColor(Color("primary"))
            
        }
    }
}

struct SearchView: View {
    @Binding var text: String
    var body: some View {
        HStack {
            Image(systemName: "magnifyingglass")
                .padding(.trailing, 8)
                .foregroundColor(Color("primary"))
            TextField("Search something", text: $text)
                
        }
        .padding(.all, 15)
        .background(Color.white)
        .cornerRadius(15)
        .padding(.horizontal)
        
    }
}

struct CategoriesView: View {
     var isActive: Bool
     var category: String = "Ajay"
    var body: some View {
        VStack {
            Text("\(category)")
                .font((.system(size: 20)))
                .foregroundColor(isActive ? Color("secondary") : Color.black)
                .fontWeight(.regular)
                .frame(minWidth: 100, minHeight: 50)
                .background(isActive ? Color.black : Color.white)
                .cornerRadius(15)
        }
        .padding(.all, 5)
    }
}

struct ProductView: View {
    var image: String
    var body: some View {
        VStack {
            Image("\(image)")
                .resizable()
                .scaledToFit()
                .frame(width: 160, height: 200)
                .padding(.horizontal,5)
            Text("cashual shirts")
                .font(.subheadline)
            
            Text("$ 99.0")
                .bold()
        }
        .background(Color.white)
        .cornerRadius(15)
        .cornerRadius(radius: 60, corner: .bottomRight)
        .padding(.horizontal, 10)
        
    }
}

extension View {
    func cornerRadius(radius: CGFloat, corner: UIRectCorner) -> some View {
        clipShape(RonderCorner(radius: 50, allcorners: [.bottomRight]))
    }
}

struct RonderCorner: Shape {
    
    var radius: CGFloat = .infinity
    var allcorners: UIRectCorner = .allCorners
    
    func path(in rect: CGRect) -> Path {
        let path = UIBezierPath(roundedRect: rect, byRoundingCorners: allcorners, cornerRadii: CGSize(width: radius, height: radius))
        return Path(path.cgPath)
    }
}
