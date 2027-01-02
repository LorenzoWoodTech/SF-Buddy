//
//  SF_BuddyApp.swift
//  SF Buddy
//
//  Created by Lorenzo Wood on 5/26/25.
//

import SFBuddyKit
import SwiftUI

/// The symbol picker in the menu bar: click the icon, search, click a symbol to copy its name.
/// The picker's own options menu quits the app, which has no Dock icon and no window.
@main
struct SF_BuddyApp: App {
    var body: some Scene {
        MenuBarExtra("SF Buddy", systemImage: "sparkle.magnifyingglass") {
            MenuBarPicker()
        }
        .menuBarExtraStyle(.window)
    }
}

struct MenuBarPicker: View {
    @State private var selectedSymbol: String?

    var body: some View {
        SymbolPickerView(selectedSymbol: $selectedSymbol, mode: .picker)
            .environment(VegasSettings.shared)
            // The category sidebar with its titles, beside the search and control bars, which don't shrink.
            .frame(width: 640, height: 620)
    }
}

#Preview {
    MenuBarPicker()
}
