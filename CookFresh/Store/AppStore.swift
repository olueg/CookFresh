//
//  AppStore.swift
//  CookFresh
//
//  Created by Olaf Lueg on 05.12.26.
//

import Foundation
import SwiftUI

@Observable
final class AppStore {
    
    var path: NavigationPath = NavigationPath()
    
    var isPresented: Bool = false
}
