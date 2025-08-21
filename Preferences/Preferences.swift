import SwiftUI

struct Preferences: View {
    var body: some View {
        TabView {
            Text("All we have to decide is what to do with the time that is given us.")
                .tabItem({
                    Label(title: {Text("Primary")}, icon: {Image(systemName: "1.circle")})
                })
            Text("Even the smallest person can change the course of the future.")
                .tabItem({
                    Label(title: {Text("Seconday")}, icon: {Image(systemName: "2.circle")})
                })
            Text("Not all those who wander are lost.")
                .tabItem({
                    Label(title: {Text("Tertiary")}, icon: {Image(systemName: "3.circle")})
                })
        }
        .padding()
        .frame(width: 400, height: 300)
    }
}

#Preview {
    Preferences()
}
