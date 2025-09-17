
import SwiftUI
import MapKit

struct MapPlaceAnnotation: Identifiable {
    let id = UUID()
    let place: any PlaceItem
    
    init(_ place: any PlaceItem) {
        self.place = place
    }
}

struct MapScreen: View {
    @State private var search: String = ""
    @State private var selectedCategory: String = "Thermal Springs"
    @State private var allItems: [any PlaceItem] = []
    @State private var filteredItems: [any PlaceItem] = []
    @State private var mapAnnotations: [MapPlaceAnnotation] = []
    @State private var selectedPlace: (any PlaceItem)? = nil
    @State private var region = MKCoordinateRegion(
        center: CLLocationCoordinate2D(latitude: 38.0781, longitude: 22.9781),
        span: MKCoordinateSpan(latitudeDelta: 0.05, longitudeDelta: 0.05)
    )
    
    let categories = ["Thermal Springs", "Hotels", "Spa", "Beaches"]
    
    private func loadAllData() {
        allItems = []
        allItems.append(contentsOf: ThermalSpring.sampleData)
        allItems.append(contentsOf: Hotel.sampleData)
        allItems.append(contentsOf: Spa.sampleData)
        allItems.append(contentsOf: Beach.sampleData)
        filterItems()
    }
    
    private func filterItems() {
        var items = allItems
        
        items = items.filter { item in
            switch selectedCategory {
            case "Thermal Springs":
                return item is ThermalSpring
            case "Hotels":
                return item is Hotel
            case "Spa":
                return item is Spa
            case "Beaches":
                return item is Beach
            default:
                return true
            }
        }
        
        if !search.isEmpty {
            items = items.filter { item in
                item.name.localizedCaseInsensitiveContains(search) ||
                item.address.localizedCaseInsensitiveContains(search)
            }
        }
        
        filteredItems = items
        mapAnnotations = items.map { MapPlaceAnnotation($0) }
    }
    
    var body: some View {
        ZStack {
            Map(coordinateRegion: $region, annotationItems: mapAnnotations) { annotation in
                MapAnnotation(coordinate: CLLocationCoordinate2D(latitude: annotation.place.latitude, longitude: annotation.place.longitude)) {
                    Button(action: {
                        selectedPlace = annotation.place
                    }) {
                        Image(selectedPlace?.latitude == annotation.place.latitude && selectedPlace?.longitude == annotation.place.longitude ? .bluePin : .pin)
                            .resizable()
                            .scaledToFit()
                            .frame(width: 40, height: 40)
                    }
                }
            }
            .ignoresSafeArea()
            
            VStack {
                VStack(spacing: 0) {
                    HStack(spacing: 10) {
                        Text("Find places")
                            .frame(maxWidth: .infinity, alignment: .leading)
                            .foregroundStyle(.white)
                            .appFont(size: 18, style: .bold)
                        
                        Menu {
                            Button("Thermal Springs") { 
                                selectedCategory = "Thermal Springs"
                                filterItems()
                            }
                            Button("Hotels") { 
                                selectedCategory = "Hotels"
                                filterItems()
                            }
                            Button("Spa") { 
                                selectedCategory = "Spa"
                                filterItems()
                            }
                            Button("Beaches") { 
                                selectedCategory = "Beaches"
                                filterItems()
                            }
                        } label: {
                            Text(selectedCategory)
                                .appFont(size: 16, style: .bold)
                                .foregroundStyle(.white)
                                .padding(8)
                                .background(.black.opacity(0.1))
                                .cornerRadius(100)
                        }
                    }
                    
                    HStack {
                        TextField("", text: $search, prompt:
                                    Text("Search by Name")
                            .foregroundColor(.white)
                            .font(.custom("Gilroy-SemiBold", size: 14))
                        )
                        .foregroundColor(.white)
                        .appFont(size: 14, style: .semiBold)
                        .autocorrectionDisabled()
                        .textInputAutocapitalization(.never)
                        .onChange(of: search) { _ in
                            filterItems()
                        }
                        
                        Image(systemName: "magnifyingglass")
                            .foregroundStyle(.white)
                            .frame(width: 24, height: 24)
                    }
                    .padding(16)
                    .background(.white.opacity(0.3))
                    .cornerRadius(100)
                    .padding(.top, 16)
                }
                .padding(20)
                .background(Color.init(r: 56, g: 56, b: 56))
                .cornerRadius(30)
                .padding(.top, 20)
                .padding(.horizontal, 20)
                
                Spacer()
                
                if let place = selectedPlace {
                    PlaceInfoCard(place: place) {
                        selectedPlace = nil
                    }
                    .padding(.horizontal, 20)
                    .padding(.bottom, 74)
                }
            }
        }
        .frame(maxWidth: .infinity, maxHeight: .infinity)
        .background(Color.init(r: 21, g: 21, b: 21))
        .onAppear {
            loadAllData()
        }
    }
}

struct PlaceInfoCard: View {
    let place: any PlaceItem
    let onDismiss: () -> Void
    
    var body: some View {
        NavigationLink(destination: DetailsScreen(item: place)) {
            HStack {
                Text(place.name)
                    .frame(maxWidth: .infinity, alignment: .leading)
                    .foregroundStyle(.white)
                    .appFont(size: 16, style: .bold)
                    .padding(.trailing, 24)
                
                Image(.rightArrow)
                    .resizable()
                    .scaledToFit()
                    .frame(width: 24, height: 24)
            }
            .padding(20)
            .background(Color(r: 30, g: 30, b: 30))
            .cornerRadius(80)
        }
        .buttonStyle(PlainButtonStyle())
    }
}

#Preview {
    MapScreen()
}
