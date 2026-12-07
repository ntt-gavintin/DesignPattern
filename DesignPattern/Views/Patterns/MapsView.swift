import SwiftUI
import MapKit

/// Demonstrates the "Maps" component using the SwiftUI `Map` with markers,
/// built-in map controls, camera position state, and marker selection.
struct MapsView: View {
    private struct Place: Identifiable, Hashable {
        let id = UUID()
        let name: String
        let symbol: String
        let latitude: Double
        let longitude: Double
        var coordinate: CLLocationCoordinate2D {
            CLLocationCoordinate2D(latitude: latitude, longitude: longitude)
        }
        static func == (lhs: Place, rhs: Place) -> Bool { lhs.id == rhs.id }
        func hash(into hasher: inout Hasher) { hasher.combine(id) }
    }

    private let places: [Place] = [
        .init(name: "Apple Park", symbol: "apple.logo", latitude: 37.3349, longitude: -122.0090),
        .init(name: "Golden Gate Bridge", symbol: "building.2", latitude: 37.8199, longitude: -122.4783),
        .init(name: "Ferry Building", symbol: "storefront", latitude: 37.7955, longitude: -122.3937),
    ]

    @State private var position: MapCameraPosition = .region(
        MKCoordinateRegion(
            center: .init(latitude: 37.7749, longitude: -122.4194),
            span: .init(latitudeDelta: 0.2, longitudeDelta: 0.2)
        )
    )
    @State private var selected: Place?

    var body: some View {
        Map(position: $position, selection: $selected) {
            UserAnnotation()
            ForEach(places) { place in
                Marker(place.name, systemImage: place.symbol, coordinate: place.coordinate)
                    .tag(place)
            }
        }
        .mapControls {
            MapUserLocationButton()
            MapCompass()
            MapScaleView()
            MapPitchToggle()
        }
        .safeAreaInset(edge: .bottom) {
            if let selected {
                Label(selected.name, systemImage: selected.symbol)
                    .font(.headline)
                    .padding()
                    .frame(maxWidth: .infinity)
                    .glassEffect(.regular, in: .rect(cornerRadius: 16))
                    .padding()
                    .transition(.move(edge: .bottom).combined(with: .opacity))
            }
        }
        .animation(.snappy, value: selected?.id)
        .mapStyle(.standard(elevation: .realistic))
    }
}

#Preview {
    NavigationStack { MapsView() }
}
