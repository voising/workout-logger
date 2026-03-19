import Foundation
import Speech
import AVFoundation

@MainActor
@Observable
final class SpeechService {
    enum Status: Sendable {
        case idle
        case requesting
        case listening
        case processing
        case error(String)
        case denied
    }

    private(set) var status: Status = .idle
    private(set) var transcribedText: String = ""
    private(set) var isAuthorized: Bool = false

    private var recognizer: SFSpeechRecognizer?
    private var recognitionRequest: SFSpeechAudioBufferRecognitionRequest?
    private var recognitionTask: SFSpeechRecognitionTask?
    private var audioEngine: AVAudioEngine?

    var onTranscriptionComplete: ((String) -> Void)?

    init() {
        recognizer = SFSpeechRecognizer(locale: Locale.current)
        checkAuthorization()
    }

    func checkAuthorization() {
        switch SFSpeechRecognizer.authorizationStatus() {
        case .authorized:
            isAuthorized = true
        case .notDetermined:
            isAuthorized = false
        case .denied, .restricted:
            isAuthorized = false
            status = .denied
        @unknown default:
            isAuthorized = false
        }
    }

    func requestAuthorization() async -> Bool {
        status = .requesting
        return await withCheckedContinuation { continuation in
            SFSpeechRecognizer.requestAuthorization { [weak self] authStatus in
                DispatchQueue.main.async {
                    switch authStatus {
                    case .authorized:
                        self?.isAuthorized = true
                        self?.status = .idle
                        continuation.resume(returning: true)
                    case .denied, .restricted:
                        self?.isAuthorized = false
                        self?.status = .denied
                        continuation.resume(returning: false)
                    case .notDetermined:
                        self?.isAuthorized = false
                        self?.status = .idle
                        continuation.resume(returning: false)
                    @unknown default:
                        self?.isAuthorized = false
                        self?.status = .idle
                        continuation.resume(returning: false)
                    }
                }
            }
        }
    }

    func startListening() {
        guard recognizer?.isAvailable == true else {
            status = .error("Speech recognition is not available on this device.")
            return
        }

        guard isAuthorized else {
            status = .denied
            return
        }

        stopListening()
        transcribedText = ""

        let audioEngine = AVAudioEngine()
        self.audioEngine = audioEngine

        let request = SFSpeechAudioBufferRecognitionRequest()
        request.shouldReportPartialResults = true
        request.requiresOnDeviceRecognition = true
        self.recognitionRequest = request

        let inputNode = audioEngine.inputNode
        let recordingFormat = inputNode.outputFormat(forBus: 0)

        inputNode.installTap(onBus: 0, bufferSize: 1024, format: recordingFormat) { buffer, _ in
            request.append(buffer)
        }

        do {
            let audioSession = AVAudioSession.sharedInstance()
            try audioSession.setCategory(.record, mode: .measurement, options: .duckOthers)
            try audioSession.setActive(true, options: .notifyOthersOnDeactivation)

            audioEngine.prepare()
            try audioEngine.start()
            status = .listening
        } catch {
            status = .error("Could not start audio engine: \(error.localizedDescription)")
            return
        }

        recognitionTask = recognizer?.recognitionTask(with: request) { [weak self] result, error in
            guard let self else { return }

            if let result {
                self.transcribedText = result.bestTranscription.formattedString

                if result.isFinal {
                    self.finishListening()
                }
            }

            if let error {
                if (error as NSError).code != 1 { // Ignore cancellation errors
                    self.status = .error(error.localizedDescription)
                }
                self.tearDownAudio()
            }
        }
    }

    func stopListening() {
        recognitionRequest?.endAudio()
        status = .processing
    }

    func cancelListening() {
        recognitionTask?.cancel()
        tearDownAudio()
        transcribedText = ""
        status = .idle
    }

    private func finishListening() {
        let text = transcribedText
        tearDownAudio()
        status = .idle
        if !text.isEmpty {
            onTranscriptionComplete?(text)
        }
    }

    private func tearDownAudio() {
        audioEngine?.stop()
        audioEngine?.inputNode.removeTap(onBus: 0)
        audioEngine = nil
        recognitionRequest = nil
        recognitionTask = nil
    }
}
