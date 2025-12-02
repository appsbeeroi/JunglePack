import SwiftUI

struct AddExpeditionView: View {
    
    @Environment(\.dismiss) var dismiss
    
    @EnvironmentObject var viewModel: JournalViewModel
    
    @State var expedition: Expedition
    
    @State var isDateSelected: Bool
    
    @State private var isShowImagePicker = false
    @State private var isShowDatePicker = false
    
    @FocusState var isFocused: Bool
    
    var body: some View {
        ZStack {
            Image(.Images.baseBG)
                .scaleAndClip()
            
            VStack {
                navigation
                
                VStack {
                    ScrollView(showsIndicators: false) {
                        VStack(spacing: 8) {
                            imageInput
                            nameInput
                            dateInput
                            placeInput
                            impressionsInput
                            notesInput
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
        .animation(.smooth, value: isShowDatePicker)
        .onChange(of: expedition.date) { _ in
            isDateSelected = true
        }
        .sheet(isPresented: $isShowImagePicker) {
            ImagePicker(selectedImage: $expedition.image)
        }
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
    
    private var imageInput: some View {
        Button {
            isShowImagePicker.toggle()
        } label: {
            ZStack {
                if let image = expedition.image {
                    Image(uiImage: image)
                        .resizable()
                        .scaledToFill()
                } else {
                    RoundedRectangle(cornerRadius: 20)
                        .foregroundStyle(.jpLightBrown)
                }
                
                Image(systemName: "photo")
                    .font(.system(size: 50, weight: .bold))
                    .foregroundStyle(.white.opacity(0.5))
            }
            .frame(width: 150, height: 150)
            .cornerRadius(20)
        }
    }
    private var nameInput: some View {
        InputTextField(placeholder: "Expedition", text: $expedition.name, isFocused: $isFocused)
    }
    
    private var placeInput: some View {
        InputTextField(placeholder: "Place", text: $expedition.place, isFocused: $isFocused)
    }
    
    private var dateInput: some View {
        Button {
            isShowDatePicker = true
        } label: {
            HStack {
                let date = expedition.date.formatted(.dateTime.year().month(.twoDigits).day())
                
                Text(isDateSelected ? date : "Date")
                    .frame(maxWidth: .infinity, alignment: .leading)
                    .font(.rametto(size: 20))
                    .foregroundStyle(.white.opacity(isDateSelected ? 1 : 0.5))
                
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
    
    private var impressionsInput: some View {
        InputTextField(placeholder: "Impressions", text: $expedition.impression, isFocused: $isFocused)
    }
    
    private var notesInput: some View {
        InputTextField(placeholder: "Notes", text: $expedition.notes, isFocused: $isFocused)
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
                    selection: $expedition.date,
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
    
    private var doneButton: some View {
        Button {
            viewModel.save(expedition)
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
                .opacity(expedition.isUnlock ? 1 : 0.5)
        }
        .disabled(!expedition.isUnlock)
    }
}

#Preview {
    AddExpeditionView(expedition: Expedition(isTrue: false), isDateSelected: true)
}

#Preview {
    AddExpeditionView(expedition: Expedition(isTrue: true), isDateSelected: false)
}
