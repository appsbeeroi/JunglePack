import SwiftUI

struct TravelCellView: View {
    
    let travel: Travel
    let action: () -> Void
    
    var body: some View {
        Button {
            action()
        } label: {
            HStack {
                VStack(spacing: 6) {
                    Text(travel.name)
                        .frame(maxWidth: .infinity, alignment: .leading)
                        .font(.rametto(size: 17))
                        .lineLimit(2)
                        .minimumScaleFactor(0.8)
                        .multilineTextAlignment(.leading)
                    
                    HStack {
                        Image(.Images.Buttons.calendar)
                            .resizable()
                            .scaledToFit()
                            .frame(width: 30, height: 30)
                        
                        let startDate = travel.startDate.formatted(.dateTime.year(.twoDigits).month(.twoDigits).day())
                        Text(startDate)
                            .frame(maxWidth: .infinity, alignment: .leading)
                            .font(.rametto(size: 11))
                    }
                }
                .foregroundStyle(.white)
                
                VStack {
                    Text("Duration (days)")
                        .font(.rametto(size: 11))
                    
                    Text(travel.duration)
                        .font(.rametto(size: 20))
                }
                .padding(8)
                .foregroundStyle(.white)
                .background(.jpLightBrown)
                .cornerRadius(20)
                .frame(maxHeight: .infinity, alignment: .top)
            }
            .padding(11)
            .frame(height: 125)
            .background(Color(hex: "753D07"))
            .cornerRadius(20)
        }
    }
}
