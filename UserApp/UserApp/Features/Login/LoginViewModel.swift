//
//  LoginViewModel.swift
//  UserApp
//
//  Created by Braulio Hernández on 20/02/26.
//

import Foundation
import Combine

@MainActor
final class LoginViewModel: ObservableObject {
    // Published se encarga de actualizar la vista
    
    @Published var userText = "" {
        didSet { validateFields() }
    }
    @Published var passwordText = "" {
        didSet { validateFields() }
    }
    
    // (set) -> se actualiza conforme 1 caracter o más se registre en los textfields
    @Published private(set) var isValidFields: Bool = false
    
    private var loginService = LoginService()
    
    
    func validateFields() {
        isValidFields = !userText.isEmpty && !passwordText.isEmpty
    }
    
    
    func login() async {
        let user = LoginModel(user: userText, password: passwordText)
        let response = await loginService.fetchUser(with: user)
        print(response)
    }
}
