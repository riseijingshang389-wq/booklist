import Foundation

class APIClient {
    func fetchData<T: Decodable>(from urlString: String, responseType: T.Type) async -> T? {
        do {
            let urlStringWithParams = urlString + "&key=AIzaSyB24K3tJ82HIRpKZitp818IfHoQJ_VIPq0&printType=books"
            guard let encodedUrlString = urlStringWithParams.addingPercentEncoding(withAllowedCharacters: .urlQueryAllowed),
                  let url = URL(string: encodedUrlString) else {
                return nil
            }

            let (data, response) = try await URLSession.shared.data(from: url)
            guard let httpResponse = response as? HTTPURLResponse, httpResponse.statusCode == 200 else {
                return nil
            }

            let decodedData = try JSONDecoder().decode(responseType, from: data)
            return decodedData
        } catch {
            print("Failed to fetch data:", error)
            return nil
        }
    }
}
