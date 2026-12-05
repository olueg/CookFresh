//
//  DummyDetailView.swift
//  CookFresh
//
//  Created by Olaf Lueg on 05.12.26.
//

import SwiftUI

struct DummyDetailView: View {
    @Environment(AppStore.self) private var appStore
    
    let dummy: Dummy
    var body: some View {
        Text(/*@START_MENU_TOKEN@*/"Hello, World!"/*@END_MENU_TOKEN@*/)
    }
}

#Preview {
@Previewable @State var appStore = AppStore()
    let dummy = Dummy()
    DummyDetailView(dummy: dummy)
        .environment(appStore)
}
