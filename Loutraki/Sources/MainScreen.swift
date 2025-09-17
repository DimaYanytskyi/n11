
import SwiftUI

protocol PlaceItem: Identifiable, Codable {
    var name: String { get }
    var address: String { get }
    var description: String { get }
    var isFavorite: Bool { get set }
    var rate: Double { get }
    var latitude: Double { get }
    var longitude: Double { get }
}

extension Beach: PlaceItem {}
extension Hotel: PlaceItem {}
extension Spa: PlaceItem {}
extension ThermalSpring: PlaceItem {}

struct MainScreen: View {
    @EnvironmentObject var authManager: AuthMain
    @State private var selection = "Option 1"
    @State private var search: String = ""
    @State private var selectedCategory: String = "Thermal Springs"
    @State private var currentItems: [any PlaceItem] = []
    @State private var allItems: [any PlaceItem] = []
    @State private var selectedIcon: String = "man"
    private var currentDate: String {
        let formatter = DateFormatter()
        formatter.dateFormat = "dd MMM, EEE"
        formatter.locale = Locale(identifier: "en_US")
        return formatter.string(from: Date())
    }

    let categories = ["Thermal Springs", "Hotels", "Spa", "Beaches"]
    
    private func loadDataForCategory(_ category: String) {
        switch category {
        case "Thermal Springs":
            allItems = ThermalSpring.sampleData
        case "Hotels":
            allItems = Hotel.sampleData
        case "Spa":
            allItems = Spa.sampleData
        case "Beaches":
            allItems = Beach.sampleData
        default:
            allItems = []
        }
        filterItems()
    }
    
    private func filterItems() {
        if search.isEmpty {
            currentItems = allItems
        } else {
            currentItems = allItems.filter { item in
                item.name.localizedCaseInsensitiveContains(search) ||
                item.address.localizedCaseInsensitiveContains(search)
            }
        }
    }
    
    var body: some View {
        VStack(spacing: 0) {
            HStack(spacing: 10) {
                Image(selectedIcon)
                    .resizable()
                    .scaledToFit()
                    .frame(width: 48, height: 48)
                
                VStack(spacing: 10) {
                    Text(authManager.currentuser?.name ?? "Username")
                        .frame(maxWidth: .infinity, alignment: .leading)
                        .foregroundStyle(.white)
                        .appFont(size: 18, style: .bold)
                    
                    Text(currentDate)
                        .frame(maxWidth: .infinity, alignment: .leading)
                        .foregroundStyle(.white.opacity(0.5))
                        .appFont(size: 12, style: .semiBold)
                }
                .padding(.horizontal, 10)
                Spacer()
                
                NavigationLink(destination: NotificaionsScreen()) {
                    Image(.notificationImg)
                        .resizable()
                        .scaledToFit()
                }
                .frame(width: 48, height: 48)
                
                NavigationLink(destination: SettingsScreen()) {
                    Image(.settingsImg)
                        .resizable()
                        .scaledToFit()
                }
                .frame(width: 48, height: 48)
                
            }
            .padding(.top, 20)
            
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
            
            Text("Categories")
                .frame(maxWidth: .infinity, alignment: .leading)
                .foregroundStyle(.white)
                .appFont(size: 30, style: .bold)
                .padding(.top, 30)
            
            TagLayout(categories) { category in
                Button {
                    selectedCategory = category
                    loadDataForCategory(category)
                } label: {
                    Text(category)
                        .appFont(size: 16, style: .semiBold)
                        .padding(.horizontal, 16)
                        .padding(.vertical, 14)
                        .background(
                            selectedCategory == category
                            ? Color.init(r: 48, g: 76, b: 128)
                            : Color.white.opacity(0.1)
                        )
                        .foregroundColor(.white)
                        .clipShape(Capsule())
                }
            }
            .padding(.top, 15)
            
            ScrollView(showsIndicators: false) {
                VStack(spacing: 10) {
                    ForEach(Array(currentItems.enumerated()), id: \.offset) { index, item in
                        NavigationLink(destination: DetailsScreen(item: item)) {
                            PlaceItemRowView(title: item.name)
                        }
                        .buttonStyle(PlainButtonStyle())
                    }
                }
                .padding(.vertical, 17)
            }
            
            Spacer()
            
        }
        .padding(.horizontal, 20)
        .padding(.bottom, 54)
        .frame(maxWidth: .infinity, maxHeight: .infinity)
        .background(Color.init(r: 21, g: 21, b: 21))
        .onAppear {
            loadUserData()
            loadDataForCategory(selectedCategory)
        }
    }
    
    private func loadUserData() {
        selectedIcon = UserDefaults.standard.string(forKey: "selectedIcon") ?? "man"
    }
}

#Preview {
    MainScreen()
}

struct PlaceItemRowView: View {
    let title: String
    
    var body: some View {
        HStack {
            Text(title)
                .frame(maxWidth: .infinity, alignment: .leading)
                .foregroundStyle(.white)
                .appFont(size: 16, style: .bold)
                .padding(.trailing, 24)
            
            Image(.rightArrow)
                .resizable()
                .scaledToFit()
                .frame(width: 24, height: 24)
        }
        .padding(14)
        .background(Color(r: 30, g: 30, b: 30))
        .cornerRadius(12)
    }
}

struct TagLayout<Data: RandomAccessCollection, Content: View>: View where Data.Element: Hashable {
    let data: Data
    let content: (Data.Element) -> Content
    
    init(_ data: Data, @ViewBuilder content: @escaping (Data.Element) -> Content) {
        self.data = data
        self.content = content
    }
    
    var body: some View {
        VStack(alignment: .leading, spacing: 10) {
            ForEach(Array(rows), id: \.self) { row in
                HStack(spacing: 10) {
                    ForEach(row, id: \.self) { item in
                        content(item)
                    }
                    Spacer()
                }
            }
        }
    }
    
    private var rows: [[Data.Element]] {
        var result: [[Data.Element]] = []
        var currentRow: [Data.Element] = []
        var currentRowWidth: CGFloat = 0
        
        for item in data {
            let itemWidth = estimateWidth(for: item)
            
            if currentRowWidth + itemWidth > UIScreen.main.bounds.width - 40 {
                if !currentRow.isEmpty {
                    result.append(currentRow)
                    currentRow = []
                    currentRowWidth = 0
                }
            }
            
            currentRow.append(item)
            currentRowWidth += itemWidth + 8
        }
        
        if !currentRow.isEmpty {
            result.append(currentRow)
        }
        
        return result
    }
    
    private func estimateWidth(for item: Data.Element) -> CGFloat {
        let text = String(describing: item)
        return CGFloat(text.count * 8) + 32
    }
}
