import Foundation

class LocalDatabase: ObservableObject {
    static let shared = LocalDatabase()

    private let userFileName = "users.json"

    private var fileURL: URL? {
        guard let documentsDirectory = FileManager.default.urls(for: .documentDirectory, in: .userDomainMask).first else {
            return nil
        }

        return documentsDirectory.appendingPathComponent(userFileName)
    }


    private var users: [UserData] = []

    private init() {
        loadUserData()
    }

    func saveUserData(user: UserData) {
        users.append(user)
        saveUserDataToFile()
        print("User data saved:", user)
    }

    func getUserData(email: String) -> UserData? {
        return users.first { $0.email == email }
    }

    private func saveUserDataToFile() {
        do {
            guard let fileURL = fileURL else {
                print("File URL is nil")
                return
            }

            let data = try JSONEncoder().encode(users)
            try data.write(to: fileURL)
            print("User data saved to file at \(fileURL.path)")
        } catch {
            print("Error saving user data: \(error.localizedDescription)")
        }
    }

    private func loadUserData() {
        guard let fileURL = fileURL else {
            print("File URL is nil.")
            return
        }

        do {
            let data = try Data(contentsOf: fileURL)
            users = try JSONDecoder().decode([UserData].self, from: data)

            print("Loaded users: \(users)")
            print("File URL: \(fileURL)")
        } catch {
            print("Error loading user data: \(error.localizedDescription)")
        }
    }


}
