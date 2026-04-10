//
//  DownloadView.swift
//  DownLoadTaskPractice
//
//  Created by Aditya Machhaiya on 26/03/26.
//


import UIKit

class DownloadView: UIView {
    
    // MARK: - UI Components (Lazy Implementation)
    private lazy var titleLabel: UILabel = {
        let label = UILabel()
        label.textAlignment = .center
        label.font = .systemFont(ofSize: 16, weight: .medium)
        label.numberOfLines = 0
        label.translatesAutoresizingMaskIntoConstraints = false
        label.text = "URLSession download task"
        return label
    }()
    
    private lazy var progressView: UIProgressView = {
        let pv = UIProgressView(progressViewStyle: .default)
        pv.progressTintColor = .systemBlue
        pv.trackTintColor = .systemGray5
        pv.translatesAutoresizingMaskIntoConstraints = false
        return pv
    }()
    
    private lazy var statusLabel: UILabel = {
        let label = UILabel()
        label.textAlignment = .center
        label.font = .systemFont(ofSize: 14)
        label.textColor = .secondaryLabel
        label.translatesAutoresizingMaskIntoConstraints = false
        return label
    }()
    
    lazy var downloadButton: UIButton = {
        var config = UIButton.Configuration.filled()
        config.title = "Download Project Zip"
        config.image = UIImage(systemName: "folder.badge.plus")
        config.imagePadding = 8
        let button = UIButton(configuration: config)
        button.translatesAutoresizingMaskIntoConstraints = false
        return button
    }()
    
 
    // MARK: - Init
    override init(frame: CGRect) {
        super.init(frame: frame)
        backgroundColor = .systemBackground
        setupUI()
    }

    required init?(coder: NSCoder) { fatalError("init(coder:) has not been implemented") }

    // MARK: - Setup Logic
    private func setupUI() {
            setupTitleLabel()
            setupProgressView()
            setupStatusLabel()
            setupDownloadButton()
      
        }

        // MARK: - Component-Specific Setups
        
        private func setupTitleLabel() {
            addSubview(titleLabel)
            NSLayoutConstraint.activate([
                titleLabel.topAnchor.constraint(equalTo: safeAreaLayoutGuide.topAnchor, constant: 40),
                titleLabel.leadingAnchor.constraint(equalTo: leadingAnchor, constant: 20),
                titleLabel.trailingAnchor.constraint(equalTo: trailingAnchor, constant: -20)
            ])
        }

        private func setupProgressView() {
            addSubview(progressView)
            NSLayoutConstraint.activate([
                progressView.centerYAnchor.constraint(equalTo: centerYAnchor),
                progressView.leadingAnchor.constraint(equalTo: leadingAnchor, constant: 40),
                progressView.trailingAnchor.constraint(equalTo: trailingAnchor, constant: -40),
                progressView.heightAnchor.constraint(equalToConstant: 4)
            ])
        }

        private func setupStatusLabel() {
            addSubview(statusLabel)
            NSLayoutConstraint.activate([
                statusLabel.topAnchor.constraint(equalTo: progressView.bottomAnchor, constant: 10),
                statusLabel.centerXAnchor.constraint(equalTo: centerXAnchor)
            ])
        }

        private func setupDownloadButton() {
            addSubview(downloadButton)
            NSLayoutConstraint.activate([
                downloadButton.bottomAnchor.constraint(equalTo: safeAreaLayoutGuide.bottomAnchor, constant: -50),
                downloadButton.centerXAnchor.constraint(equalTo: centerXAnchor),
                downloadButton.widthAnchor.constraint(equalToConstant: 220),
                downloadButton.heightAnchor.constraint(equalToConstant: 50)
            ])
        }
    
  
    // Called by Controller to inject data into the UI
    func updateUI(with model: DownloadMetadata) {
        titleLabel.text = model.title
        statusLabel.text = model.status
        progressView.setProgress(model.progress, animated: true)
        downloadButton.isEnabled = !model.isDownloading
    }
    
    
}
