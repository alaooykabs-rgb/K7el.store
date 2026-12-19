
import SwiftUI

@main
struct K7EL_STOREApp: App {
    var body: some Scene {
        WindowGroup {
            ActivationView()
                .preferredColorScheme(.dark)
        }
    }
}

struct ActivationView: View {
    @AppStorage("k7el_is_activated") private var isActivated = false
    @State private var activationCode = ""
    @State private var message = ""
    @State private var isError = false

    private let gold = Color(red: 0.86, green: 0.70, blue: 0.39)

    private let validCodes: Set<String> = [
        "K7EL-STORE-2026",
        "K7EL-VIP-2026",
        "K7EL-GOLD-2026"
    ]

    var body: some View {
        ZStack {
            Color(red: 0.025, green: 0.025, blue: 0.025)
                .ignoresSafeArea()

            RadialGradient(
                colors: [gold.opacity(0.20), .clear],
                center: .top,
                startRadius: 10,
                endRadius: 420
            )
            .ignoresSafeArea()

            VStack(spacing: 0) {
                Spacer()

                VStack(spacing: 12) {
                    ZStack {
                        Circle()
                            .stroke(gold.opacity(0.75), lineWidth: 1)
                            .frame(width: 76, height: 76)

                        Image(systemName: "crown.fill")
                            .font(.system(size: 28))
                            .foregroundStyle(gold)
                    }

                    Text("K7EL STORE")
                        .font(.system(size: 27, weight: .semibold, design: .serif))
                        .tracking(4)
                        .foregroundStyle(Color(red: 0.91, green: 0.78, blue: 0.51))

                    Text("كـحـيـل سـتـور")
                        .font(.system(size: 14, weight: .medium))
                        .tracking(2)
                        .foregroundStyle(.white.opacity(0.68))
                }

                Spacer().frame(height: 58)

                VStack(spacing: 14) {
                    Text(isActivated ? "تم تفعيل التطبيق" : "تفعيل التطبيق")
                        .font(.system(size: 25, weight: .bold))
                        .foregroundStyle(.white)

                    Text(isActivated
                         ? "أهلاً بك في K7EL STORE"
                         : "أدخل رمز التفعيل للمتابعة والاستمتاع بالخدمة")
                        .font(.system(size: 14))
                        .foregroundStyle(.white.opacity(0.55))
                        .multilineTextAlignment(.center)

                    if !isActivated {
                        TextField("أدخل كود التفعيل", text: $activationCode)
                            .textInputAutocapitalization(.characters)
                            .autocorrectionDisabled()
                            .multilineTextAlignment(.center)
                            .font(.system(size: 16, weight: .medium, design: .monospaced))
                            .padding(.horizontal, 18)
                            .frame(height: 56)
                            .background(.white.opacity(0.055))
                            .overlay(
                                RoundedRectangle(cornerRadius: 13)
                                    .stroke(gold.opacity(0.55), lineWidth: 1)
                            )
                            .clipShape(RoundedRectangle(cornerRadius: 13))
                            .foregroundStyle(.white)
                            .padding(.top, 12)

                        Button(action: activate) {
                            Text("تفعيل الآن")
                                .font(.system(size: 16, weight: .bold))
                                .foregroundStyle(.black.opacity(0.9))
                                .frame(maxWidth: .infinity)
                                .frame(height: 54)
                                .background(
                                    LinearGradient(
                                        colors: [
                                            Color(red: 0.91, green: 0.77, blue: 0.48),
                                            Color(red: 0.66, green: 0.48, blue: 0.20)
                                        ],
                                        startPoint: .topLeading,
                                        endPoint: .bottomTrailing
                                    )
                                )
                                .clipShape(RoundedRectangle(cornerRadius: 13))
                        }
                        .padding(.top, 4)

                        if !message.isEmpty {
                            Text(message)
                                .font(.system(size: 13, weight: .medium))
                                .foregroundStyle(isError ? .red : gold)
                        }
                    } else {
                        Label("التفعيل مكتمل", systemImage: "checkmark.seal.fill")
                            .foregroundStyle(gold)
                            .padding(.top, 18)
                    }
                }
                .padding(25)
                .background(.white.opacity(0.035))
                .overlay(
                    RoundedRectangle(cornerRadius: 22)
                        .stroke(.white.opacity(0.09), lineWidth: 1)
                )
                .clipShape(RoundedRectangle(cornerRadius: 22))
                .padding(.horizontal, 25)

                Spacer()

                Text("K7EL STORE  •  YOUR DIGITAL WORLD")
                    .font(.system(size: 9, weight: .medium, design: .monospaced))
                    .tracking(1.5)
                    .foregroundStyle(.white.opacity(0.28))
                    .padding(.bottom, 22)
            }
        }
    }

    private func activate() {
        let cleaned = activationCode
            .trimmingCharacters(in: .whitespacesAndNewlines)
            .uppercased()

        if validCodes.contains(cleaned) {
            isActivated = true
            message = "تم التفعيل بنجاح"
            isError = false
        } else {
            message = "رمز التفعيل غير صحيح"
            isError = true
        }
    }
}
