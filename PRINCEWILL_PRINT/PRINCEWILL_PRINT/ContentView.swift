import SwiftUI

struct ContentView: View {

    @State private var printType: PrintType = .photo

    @State private var selectedSize = "4x6"

    @State private var quantity = 1

    @State private var phoneNumber = ""

    @State private var couponCode = ""

    @State private var delivery = false

    @State private var showAlert = false

    @State private var alertMessage = ""

    var quantityRange: ClosedRange<Int> {

        if printType == .photo {
            return 1...10
        } else {
            return 3...10
        }
    }

    var body: some View {

        NavigationStack {

            VStack(spacing: 20) {

                Text("PRINCEWILL_PRINT")
                    .font(.largeTitle)
                    .bold()
                    .foregroundColor(.blue)

                Picker(
                    "Print Type",
                    selection: $printType
                ) {

                    ForEach(
                        PrintType.allCases,
                        id: \.self
                    ) {
                        Text($0.rawValue)
                    }
                }
                .pickerStyle(.segmented)
                .onChange(of: printType) {

                    selectedSize =
                    printType.sizes.first ?? ""

                    if printType == .canvas &&
                        quantity < 3 {

                        quantity = 3
                    }
                }

                Picker("Print Size", selection: $selectedSize) {

                    ForEach(
                        printType.sizes,
                        id: \.self
                    ) {
                        Text($0)
                    }
                }

                Stepper(
                    "Quantity: \(quantity)",
                    value: $quantity,
                    in: quantityRange
                )

                TextField(
                    "Phone Number",
                    text: $phoneNumber
                )
                .keyboardType(.numberPad)
                .textFieldStyle(.roundedBorder)

                TextField(
                    "Discount Code (Optional)",
                    text: $couponCode
                )
                .textFieldStyle(.roundedBorder)

                Toggle(
                    "Delivery Service ($5.99)",
                    isOn: $delivery
                )

                Button("PLACE ORDER") {

                    placeOrder()
                }
                .frame(maxWidth: .infinity)
                .padding()
                .background(Color.blue)
                .foregroundColor(.white)
                .cornerRadius(10)

                Spacer()
            }
            .padding()
            .navigationTitle("Print Order")
            .alert(
                "Order Placed",
                isPresented: $showAlert
            ) {

                Button("OK") {}

            } message: {

                Text(alertMessage)
            }
        } // NAVIGATION STACK ENDS HERE
    }

    func placeOrder() {

        if phoneNumber.isEmpty {

            alertMessage =
            "Phone number is required."

            showAlert = true
            return
        }

        if phoneNumber.count > 10 ||
            !phoneNumber.allSatisfy({ $0.isNumber }) {

            alertMessage =
            "Phone number must contain only digits and be no more than 10 digits."

            showAlert = true
            return
        }

        if !couponCode.isEmpty &&
            !couponCode.uppercased().starts(with: "PRINT") {

            alertMessage =
            "Invalid discount code."

            couponCode = ""

            showAlert = true
            return
        }

        let order = PrintOrder(
            printType: printType,
            printSize: selectedSize,
            quantity: quantity,
            phoneNumber: phoneNumber,
            couponCode: couponCode,
            delivery: delivery
        )

        let result =
        PrintCalculator.calculate(
            order: order
        )
        
        alertMessage =
        """
        Thank you for your order!

        Order Summary:

        - Total Amount: $\(String(format: "%.2f", result.subtotal))
        - Discount Applied: $\(String(format: "%.2f", result.discount))

        - Tax: $\(String(format: "%.2f", result.tax))

        - Final Cost: $\(String(format: "%.2f",
        (result.subtotal - result.discount + result.tax)))

        - Delivery Cost: $\(delivery ? "5.99" : "0.00")

        Grand Total: $\(String(format: "%.2f", result.grandTotal))
        """
        showAlert = true
    }
}

#Preview {
    ContentView()
}
