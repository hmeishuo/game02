import Combine
import SwiftUI

struct MenuView: View {
    @ObservedObject var viewModel: GameViewModel

    var body: some View {
        VStack(spacing: 18) {
            Spacer()

            Text(viewModel.localized("title"))
                .font(.system(size: 40, weight: .black, design: .rounded))
                .foregroundStyle(Color(red: 0.16, green: 0.25, blue: 0.36))

            Text(viewModel.localized("pick_hero"))
                .font(.headline)
                .foregroundStyle(Color(red: 0.24, green: 0.34, blue: 0.45))

            HStack(spacing: 16) {
                ForEach(PlayerCharacter.allCases, id: \.self) { character in
                    Button {
                        viewModel.selectedCharacter = character
                    } label: {
                        VStack(spacing: 8) {
                            Text(character == .cat ? "🐱" : "🐶")
                                .font(.system(size: 42))
                            Text(character == .cat ? viewModel.localized("cat") : viewModel.localized("dog"))
                                .font(.subheadline.weight(.bold))
                                .foregroundStyle(Color(red: 0.24, green: 0.34, blue: 0.45))
                        }
                        .frame(width: 124, height: 124)
                        .background(
                            viewModel.selectedCharacter == character
                                ? Color(red: 1.0, green: 0.89, blue: 0.48)
                                : Color.white.opacity(0.72)
                        )
                        .overlay(
                            RoundedRectangle(cornerRadius: 20)
                                .stroke(Color.white.opacity(0.85), lineWidth: 2)
                        )
                        .clipShape(RoundedRectangle(cornerRadius: 20))
                    }
                    .buttonStyle(.plain)
                }
            }

            VStack(spacing: 12) {
                Picker(viewModel.localized("language"), selection: $viewModel.language) {
                    ForEach(AppLanguage.allCases, id: \.self) { language in
                        Text(language.displayName).tag(language)
                    }
                }
                .pickerStyle(.segmented)
                .onChange(of: viewModel.language) { _, newLanguage in
                    viewModel.setLanguage(newLanguage)
                }

                Toggle(isOn: $viewModel.isMusicEnabled) {
                    Text(viewModel.localized("music"))
                        .font(.headline)
                        .foregroundStyle(Color(red: 0.24, green: 0.34, blue: 0.45))
                }
                .onChange(of: viewModel.isMusicEnabled) { _, enabled in
                    viewModel.setMusicEnabled(enabled)
                }
                .tint(Color(red: 0.49, green: 0.85, blue: 0.48))
            }
            .padding(.horizontal, 24)

            Button {
                viewModel.startGame()
            } label: {
                Text(viewModel.localized("start"))
                    .font(.title3.weight(.heavy))
                    .foregroundStyle(.white)
                    .frame(maxWidth: .infinity)
                    .padding(.vertical, 14)
                    .background(Color(red: 1.0, green: 0.70, blue: 0.42))
                    .clipShape(Capsule())
                    .padding(.horizontal, 40)
            }

            Spacer()
        }
    }
}
