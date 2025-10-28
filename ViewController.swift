import UIKit

class MyViewController: UIViewController {
    
    // MARK: - Lifecycle
    override func viewDidLoad() {
        super.viewDidLoad()
        setupView()
    }
    
    override func viewWillAppear(_ animated: Bool) {
        super.viewWillAppear(animated)
        // Additional setup before the view appears
    }
    
    // MARK: - Setup
    private func setupView() {
        view.backgroundColor = .systemBackground
        title = "My View"
        
        // Add any additional UI setup here
        setupConstraints()
    }
    
    private func setupConstraints() {
        // Add Auto Layout constraints here
    }
    
    // MARK: - Actions
    @objc private func handleButtonTap() {
        // Handle button tap action
    }
}