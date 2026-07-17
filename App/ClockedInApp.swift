import SwiftUI

@main
struct ClockedInApp: App {
    @UIApplicationDelegateAdaptor(AppDelegate.self) private var appDelegate
    @StateObject private var store = ActivityStore()

    var body: some Scene {
        WindowGroup {
            AppRootView(store: store)
                .preferredColorScheme(.light)
        }
    }
}
