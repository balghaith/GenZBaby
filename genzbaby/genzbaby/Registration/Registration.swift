//
//  Registration.swift
//  genzbaby
//
//  Created by Bader Al Ghaith on 28/03/2025.
//


import SwiftUI
import FirebaseAuth
import Firebase

struct Registration: App {
    init() {
        FirebaseApp.configure()
    }
    var body: some Scene {
        WindowGroup {
            LoginSignUpView()
        }
    }
}

struct LoginSignUpView: View {
    @State private var notice: String = ""
    @State private var navigate = false
    @AppStorage("user.email") private var email: String = ""
    @AppStorage("user.password") private var password: String = ""
    @State private var isError = false
    @AppStorage("isloggedin") var loggedin = false
    
    var body: some View {
        NavigationStack {
            VStack(spacing: 15) {
                TextField("Email", text: $email)
                    .textFieldStyle(RoundedBorderTextFieldStyle())
                
                TextField("Password", text: $password)
                    .textFieldStyle(RoundedBorderTextFieldStyle())
                
                Text(notice)
                    .foregroundColor(
                        notice == "Missing Fields" || notice  == "Wrong Credentials" || notice == "Account Not Registered / Invalid Credentials" || notice == "Invalid Email" || notice == "Wrong Password" || notice == "Invalid Password" || notice.starts(with: "Failed") || notice == "Email Already in Use" ? .red : .green)
                    .font(.subheadline)
                
                Button("Log In") {
                    print("Log In Tapped")
                    
                    Auth.auth().signIn(withEmail: email, password: password) { result, error in
                        if let error = error {
                            let errorCode = AuthErrorCode(rawValue: error._code)
                            
                            switch errorCode {
                            
                            case .wrongPassword:
                                notice = "Wrong Password"
                                isError = true
                                
                            case .userNotFound:
                                notice = "Account Not Registered"
                                isError = true
                                
                            case .invalidEmail:
                                notice = "Invalid Email"
                                isError = true
                            
                            default:
                                notice = "Account Not Registered / Invalid Credentials"
                                isError = true
                            }
                       } else {
                            print("Success!")
                            notice = "Logged In!"
                            loggedin = true
                           navigate = true
                        }
                    }
                }
                    
                    NavigationLink(destination: NewUser()) {
                        Text("Don't Have An Account? Sign Up!")
                            .foregroundColor(.blue)
                    }
                
                    .navigationDestination(isPresented: $navigate) {
                        BlogFeedView()
                        
                    }
                    .toolbar {
                        ToolbarItem(placement: .navigationBarTrailing) {
                            NavigationLink(destination: BlogFeedView()) {
                                Text("Skip")
                                    .foregroundColor(.blue)
                            }
                        }
                    }
                }
                
            }
            .padding()
        }
    }
    
    
    struct Login: View {
        @AppStorage("isloggedin") var loggedin: Bool = false
        
        var body: some View {
            if loggedin {
                Home()
            } else {
                LoginSignUpView()
            }
        }
    }
    
    struct Home: View {
        var body: some View {
            BlogFeedView()
        }
    }



#Preview {
    LoginSignUpView()
}

