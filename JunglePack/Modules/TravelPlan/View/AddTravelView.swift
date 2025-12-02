import SwiftUI

struct AddTravelView: View {
    
    @Environment(\.dismiss) var dismiss
    
    @EnvironmentObject var viewModel: TravelViewModel
    
    @State var travel: Travel
    
    @State var startDateSelected: Bool
    @State var endDateSelected: Bool
    
    @State private var newParticipant = ""
    @State private var isShowDatePicker = false
    @State private var isStartDateShowing = false
    
    @FocusState var isFocused: Bool
    
    var body: some View {
        ZStack {
            Image(.Images.baseBG)
                .scaleAndClip()
            
            VStack {
                navigation
                
                VStack {
                    ScrollView(showsIndicators: false) {
                        VStack(spacing: 32) {
                            VStack(spacing: 8) {
                                if startDateSelected, endDateSelected {
                                    duration
                                }
                                
                                nameInput
                                startDateInput
                                endDateInput
                                destinationInput
                            }
                            
                            participants
                        }
                        .padding(.vertical, 20)
                        .padding(.horizontal, 20)
                        .background(.jpBrown)
                        .cornerRadius(21)
                        .padding(.horizontal, 20)
                    }
                    
                    doneButton
                }
            }
            .frame(maxHeight: .infinity, alignment: .top)
            .padding(.top, 20)
            
            if isShowDatePicker {
                datePicker
            }
        }
        .navigationBarBackButtonHidden()
        .animation(.smooth, value: travel)
        .animation(.smooth, value: isShowDatePicker)
    }
    
    private var navigation: some View {
        HStack {
            Button {
                dismiss()
            } label: {
                Image(.Images.Buttons.back)
                    .resizable()
                    .scaledToFit()
                    .frame(width: 97, height: 74)
            }
        }
        .frame(maxWidth: .infinity, alignment: .leading)
        .padding(.horizontal, 20)
    }
    
    private var duration: some View {
        VStack {
            Text("Duration (days)")
                .font(.rametto(size: 15))
            
            Text(travel.duration)
                .font(.rametto(size: 40))
        }
        .padding(.vertical, 15)
        .padding(.horizontal, 30)
        .foregroundStyle(.white)
        .background(.jpLightBrown)
        .cornerRadius(20)
    }
    
    private var nameInput: some View {
        InputTextField(placeholder: "Plan name", text: $travel.name, isFocused: $isFocused)
    }
    
    private var destinationInput: some View {
        InputTextField(placeholder: "Destination", text: $travel.destination, isFocused: $isFocused)
    }
    
    private var startDateInput: some View {
        Button {
            isStartDateShowing = true
            startDateSelected = true
            isShowDatePicker = true
        } label: {
            HStack {
                let startDate = travel.startDate.formatted(.dateTime.year().month(.twoDigits).day())
                
                Text(startDateSelected ? startDate : "Start date")
                    .frame(maxWidth: .infinity, alignment: .leading)
                    .font(.rametto(size: 20))
                    .foregroundStyle(.white.opacity(startDateSelected ? 1 : 0.5))
                
                Image(.Images.Buttons.calendar)
                    .resizable()
                    .scaledToFit()
                    .frame(width: 48, height: 48)
            }
            .frame(height: 77)
            .padding(.horizontal, 12)
            .background(.jpLightBrown)
            .cornerRadius(20)
        }
    }
    
    private var endDateInput: some View {
        Button {
            isStartDateShowing = false
            endDateSelected = true
            isShowDatePicker = true
        } label: {
            HStack {
                let endDate = travel.endDate.formatted(.dateTime.year().month(.twoDigits).day())
                
                Text(endDateSelected ? endDate : "End date")
                    .frame(maxWidth: .infinity, alignment: .leading)
                    .font(.rametto(size: 20))
                    .foregroundStyle(.white.opacity(startDateSelected ? 1 : 0.5))
                
                Image(.Images.Buttons.calendar)
                    .resizable()
                    .scaledToFit()
                    .frame(width: 48, height: 48)
            }
            .frame(height: 77)
            .padding(.horizontal, 12)
            .background(.jpLightBrown)
            .cornerRadius(20)
        }
    }
    
    private var datePicker: some View {
        ZStack {
            Color.black.opacity(0.4)
                .ignoresSafeArea()
            
            VStack {
                Button("Done") {
                    isShowDatePicker = false
                }
                .frame(maxWidth: .infinity, alignment: .trailing)
                DatePicker(
                    "",
                    selection: isStartDateShowing ? $travel.startDate : $travel.endDate,
                    displayedComponents: [.date]
                )
                .labelsHidden()
                .datePickerStyle(.graphical)
            }
            .padding()
            .background(.white)
            .cornerRadius(20)
            .padding(.horizontal, 20)
        }
    }
    
    private var participants: some View {
        VStack(spacing: 8) {
            Text("Participants")
                .frame(maxWidth: .infinity, alignment: .leading)
                .font(.rametto(size: 20))
                .foregroundStyle(.white)
            
            LazyVStack(spacing: 8) {
                ForEach(travel.participants, id: \.self) { name in
                    HStack {
                        Text(name)
                            .frame(maxWidth: .infinity, alignment: .leading)
                            .font(.rametto(size: 20))
                            .foregroundStyle(.white)
                        
                        Button {
                            guard let index = travel.participants.firstIndex(where: { $0 == name }) else { return }
                            travel.participants.remove(at: index)
                        } label: {
                            Image(systemName: "multiply")
                                .font(.system(size: 20, weight: .bold))
                                .foregroundStyle(.white.opacity(0.5))
                        }
                    }
                    .frame(height: 77)
                    .padding(.horizontal, 12)
                    .background(.jpLightBrown)
                    .cornerRadius(20)
                }
            }
            
            InputTextField(placeholder: "Name", text: $newParticipant, isFocused: $isFocused)
                .onSubmit {
                    travel.participants.append(newParticipant)
                    newParticipant = ""
                }
        }
    }
    
    private var doneButton: some View {
        Button {
            viewModel.save(travel)
        } label: {
            Image(.Images.shortTable)
                .resizable()
                .scaledToFit()
                .frame(width: 300, height: 120)
                .overlay {
                    Text("Done")
                        .font(.rametto(size: 28))
                        .foregroundStyle(.white)
                        .offset(y: 5)
                }
                .opacity(travel.isUnlock ? 1 : 0.5)
        }
        .disabled(!travel.isUnlock)
    }
}

#Preview {
    AddTravelView(
        travel: Travel(
            isTrue: false
        ),
        startDateSelected: false,
        endDateSelected: false
    )
}

