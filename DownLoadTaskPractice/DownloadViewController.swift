//
//  DownloadViewController.swift
//  DownLoadTaskPractice
//
//  Created by Aditya Machhaiya on 26/03/26.
//



import UIKit

class DownloadViewController: UIViewController {
    
    private let contentView = DownloadView()
    private var model = DownloadMetadata()

    override func loadView() { self.view = contentView }

    override func viewDidLoad() {
        super.viewDidLoad()
        setupManagerCallbacks()
        contentView.downloadButton.addTarget(self, action: #selector(handleDownload), for: .touchUpInside)
    }

    private func setupManagerCallbacks() {
        // Listen for progress updates
        DownloadManager.shared.onProgress = { [weak self] progress in
            guard let weakSelf = self else {
                return
            }
            weakSelf.model.progress = progress
            weakSelf.model.status = "Downloading: \(Int(progress * 100))%"
            weakSelf.contentView.updateUI(with: weakSelf.model)
        }
        
        // Listen for completion
        DownloadManager.shared.onCompleted = { [weak self] tempLocation in
            guard let weakSelf = self else {
                return
            }
            weakSelf.model.status = "Download Finished!"
            weakSelf.model.isDownloading = false
            weakSelf.contentView.updateUI(with: weakSelf.model)
            print("Finished at: \(tempLocation)")
        }
        
    }

    @objc private func handleDownload() {
        guard let url = URL(string: "https://github.com/apple/swift-algorithms/archive/refs/heads/main.zip") else {
            return
        }
        model.isDownloading = true
        contentView.updateUI(with: model)
        
        DownloadManager.shared.startDownload(url: url)
    }
    
}
