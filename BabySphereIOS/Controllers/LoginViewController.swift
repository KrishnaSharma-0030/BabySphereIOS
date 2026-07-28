//
//  LoginViewController.swift
//  BabySphereIOS
//
//  Created by Krishna Sharma.
//  This class controls the login screen of the BabySphere application.
//

import UIKit

/// Controls the screen where an existing user enters their login information.
class LoginViewController: UIViewController {

    /// Accepts the email address entered by the user.
    @IBOutlet weak var txtEmail: UITextField!

    /// Accepts the password entered by the user.
    @IBOutlet weak var txtPassword: UITextField!

    /// Executes after the Login screen has loaded.
    override func viewDidLoad() {
        super.viewDidLoad()
    }

    /// Checks that the user entered both an email address and password.
    @IBAction func loginPressed(_ sender: UIButton) {

        if txtEmail.text?.isEmpty == true ||
            txtPassword.text?.isEmpty == true {

            showAlert(
                title: "Missing Information",
                message: "Please enter your email and password."
            )
        } else {
            showAlert(
                title: "Login Successful",
                message: "Your login information was entered successfully."
            )
        }
    }

    /// Responds when the user selects the Create an Account button.
    @IBAction func registerPressed(_ sender: UIButton) {
        // The Registration screen will be opened from this action later.
    }

    /// Displays an alert message on the Login screen.
    func showAlert(title: String, message: String) {

        let alertController = UIAlertController(
            title: title,
            message: message,
            preferredStyle: .alert
        )

        let okayAction = UIAlertAction(
            title: "OK",
            style: .default
        )

        alertController.addAction(okayAction)
        present(alertController, animated: true)
    }
}
