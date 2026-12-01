//
//  AppData.swift
//  CookFresh
//
//  Created by Olaf Lueg on 29.11.26.
//
//
//  Copyright © 2026 Olaf Lueg. All rights reserved.
//  Licensed under the MIT License.

import Foundation
import SwiftUI


/// A class the uses to store and manage data
@Observable @MainActor
class AppData {
    
    var recipeSession: ChatSession? = nil
    var isPresented: Bool = true
    
    var path: NavigationPath = NavigationPath()
    

}
