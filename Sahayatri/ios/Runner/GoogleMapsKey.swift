import Foundation
import GoogleMaps

func configureGoogleMaps() {
    if let apiKey = Bundle.main.object(forInfoDictionaryKey: "GMSApiKey") as? String,
       !apiKey.isEmpty {
        GMSServices.provideAPIKey(apiKey)
    } else {
        print("Google Maps API key is missing. Please add GMSApiKey to Info.plist")
    }
}
