// SPDX-License-Identifier: GPL-3.0-only
// Copyright (C) 2026 Mateo M. Additional terms apply: see ADDITIONAL-TERMS.md.

import SwiftUI

/// First-launch disclaimer shown over the splash screen. The user must
/// acknowledge it before the library appears. It lives with the splash
/// logic in RootView.swift. `AppSettings.needsDisclaimer` drives it.
///
/// The view is pure presentation. It never reads or writes UserDefaults
/// directly. RootView runs the transition and calls
/// `AppSettings.shared.acknowledgeDisclaimer()` when the user taps through.
struct DisclaimerView: View {
    let onAcknowledge: () -> Void

    /// Drives the entry animation (scale + opacity). Starts false.
    /// onAppear flips it to true with a spring, which mirrors the
    /// splash logo's entrance.
    @State private var entered = false

    var body: some View {
        VStack(alignment: .leading, spacing: Spacing._2xl) {
            Text("Welcome to MyRPGPlayer")
                .font(.largeTitle.weight(.bold))
                .fontDesign(.rounded)
                .foregroundStyle(.white)
                .multilineTextAlignment(.center)
                .frame(maxWidth: .infinity)

            VStack(alignment: .leading, spacing: Spacing.xs) {
                Text("Import a game folder or archive from Files.")
                Text("Some games may not run yet.")
            }
            .font(.body.weight(.medium))
            .fontDesign(.rounded)
            .foregroundStyle(.white.opacity(0.9))
            .multilineTextAlignment(.leading)
            .lineSpacing(-4)
            .frame(maxWidth: .infinity, alignment: .leading)
            .fixedSize(horizontal: false, vertical: true)

            Button {
                Haptics.tap()
                onAcknowledge()
            } label: {
                Text("Continue")
                    .frame(maxWidth: .infinity)
            }
            .buttonStyle(DisclaimerButtonStyle())
            .padding(.top, Spacing.lg)
        }
        .padding(.horizontal, Spacing._3xl)
        .scaleEffect(entered ? 1 : 0.97)
        .opacity(entered ? 1 : 0)
        .onAppear {
            withAnimation(Motion.gentle) {
                entered = true
            }
        }
    }
}

/// White capsule button for the splash screen.
private struct DisclaimerButtonStyle: ButtonStyle {
    func makeBody(configuration: Configuration) -> some View {
        configuration.label
            .font(.body.weight(.semibold))
            .fontDesign(.rounded)
            .foregroundStyle(Color.splashBackground)
            .padding(.horizontal, Spacing._2xl)
            .padding(.vertical, Spacing.lg)
            .background(.white, in: Capsule())
            .scaleEffect(configuration.isPressed ? 0.97 : 1)
            .animation(Motion.snappy, value: configuration.isPressed)
    }
}
