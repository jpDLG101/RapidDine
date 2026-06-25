import SwiftUI

struct ItemRow_AP: View {
    let colors: [String: Color] = ["D": .purple, "G": .black, "N": .red, "S": .blue, "V": .green]

    let item: MenuItem_AP

    var body: some View {
        HStack {
            Image(item.thumbnailImage)
                .clipShape(Circle())
                .overlay(Circle().stroke(Color.gray, lineWidth: 2))

            VStack(alignment: .leading) {
                Text(item.name)
                    .font(.headline)
                Text("$\(item.price)")
            }

            Spacer()


        }
    }
}

struct ItemRow_AP_Previews: PreviewProvider {
    static var previews: some View {
        ItemRow_AP(item: MenuItem_AP.example)
    }
}
