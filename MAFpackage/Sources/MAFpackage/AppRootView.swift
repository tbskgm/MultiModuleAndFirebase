//
//  SwiftUIView.swift
//  MAFpackage
//

import SwiftUI
import FirebaseAnalytics
import FirebaseCrashlytics
import FirebaseAuth

public struct AppRootView: View {

    #if DEBUG
    let text = "開発"
    #else
    let text = "本番"
    #endif

    public init() {}

    public var body: some View {
        VStack {
            Image(systemName: "globe")
                .imageScale(.large)
                .foregroundStyle(.tint)
            Text("Hello, world!")

            Text(text)

            Button("Crash") {
              fatalError("Crash was triggered")
            }
            .padding()
        }
        .padding()
        .task {
            #if DEBUG
            Analytics.logEvent("app_root_view_displayed_開発", parameters: nil)
            #else
            Analytics.logEvent("app_root_view_displayed_本番", parameters: nil)
            #endif
        }
    }
}

#Preview {
    AppRootView()
}
