import SwiftUI

// HomeView ist die Startseite der App.
// Sie zeigt das Coverbild und dient als visuelle Begruessung.
struct HomeView: View {
    var body: some View {
        ZStack {
            Color.black
                .ignoresSafeArea()

            Image("Home_Cover")
                .resizable()
                .scaledToFill()
                .ignoresSafeArea()
        }
    }
}
