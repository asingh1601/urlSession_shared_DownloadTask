//
//  DownloadManager.swift
//  DownLoadTaskPractice
//
//  Created by Aditya Machhaiya on 26/03/26.
//


import Foundation

class DownloadManager: NSObject {
    
    static let shared = DownloadManager()
    
    private var downloadTask: URLSessionDownloadTask?
    private var resumeData: Data?
    
    // Closures to send data back to the UI
    var onProgress: ((Float) -> Void)?
    var onCompleted: ((URL) -> Void)?
    
    private lazy var urlSession: URLSession = {
        let config = URLSessionConfiguration.default
        config.waitsForConnectivity = true // Helps with -1200 errors
        return URLSession(configuration: config, delegate: self, delegateQueue: .main)
    }()
    
    private override init() {
        super.init()
       
    }
    
    func startDownload(url: URL) {
        downloadTask = urlSession.downloadTask(with: url)
        downloadTask?.resume()
    }
    
  
}

// MARK: - URLSessionDownloadDelegate
extension DownloadManager: URLSessionDownloadDelegate {
    
    func urlSession(_ session: URLSession, downloadTask: URLSessionDownloadTask, didFinishDownloadingTo location: URL) {
        
        // 1. Define a permanent home
        let fileManager = FileManager.default
        guard let docs = fileManager.urls(for: .documentDirectory, in: .userDomainMask).first else { return }
        let destination = docs.appendingPathComponent("FinalDownload.zip")
        
        try? fileManager.removeItem(at: destination) // Remove old if exists
        
        do {
            // 2. MOVE it from 'location' (tmp) to 'destination' (Documents)
            try fileManager.moveItem(at: location, to: destination)
            
            // 3. Notify the UI with the PERMANENT path
            DispatchQueue.main.async {
                self.onCompleted?(destination)
                print("✅ File moved from tmp to: \(destination.path)")
            }
        } catch {
            print("❌ File Move Error: \(error.localizedDescription)")
        }
    }

    
    func urlSession(_ session: URLSession, downloadTask: URLSessionDownloadTask, didWriteData bytesWritten: Int64, totalBytesWritten: Int64, totalBytesExpectedToWrite: Int64) {
        let progress = Float(totalBytesWritten) / Float(totalBytesExpectedToWrite)
        onProgress?(progress)
    }
    
}
