
import Foundation

struct ThermalSpring: Identifiable, Codable {
    let id = UUID()
    let name: String
    let address: String
    let description: String
    var isFavorite: Bool
    var rate: Double
    let latitude: Double
    let longitude: Double
    
    init(name: String, address: String, description: String, isFavorite: Bool = false, rate: Double = 0.0, latitude: Double = 0.0, longitude: Double = 0.0) {
        self.name = name
        self.address = address
        self.description = description
        self.isFavorite = isFavorite
        self.rate = rate
        self.latitude = latitude
        self.longitude = longitude
    }
}

extension ThermalSpring {
    static let sampleData: [ThermalSpring] = [
        ThermalSpring(
            name: "Loutraki Thermal Spa",
            address: "24 G. Lekkas Str., 20300 Loutraki, Greece",
            description: "Loutraki Thermal Spa is the most famous wellness destination in the city, combining history and modern facilities. The spa is supplied by natural thermal springs, known for their therapeutic benefits since antiquity. Its mineral-rich water is particularly valued for treating arthritis, respiratory issues, and skin conditions. Visitors can enjoy indoor hydrotherapy pools, an outdoor pool with water jets, saunas, and hammams. The spa also offers drinking therapy, allowing guests to experience the healing properties of the water internally. The design blends the historic \"Luxury Baths\" building of 1934 with contemporary architecture. Professional therapists provide massages, mud therapy, and cosmetic treatments. The tranquil atmosphere enhances both relaxation and healing. Families, couples, and individual visitors will all find tailored programs to suit their needs. Just 80 km from Athens, it is a convenient wellness escape for both Greeks and international travelers.",
            isFavorite: false,
            rate: 4.9,
            latitude: 38.0781,
            longitude: 22.9781
        ),
        ThermalSpring(
            name: "Historic \"Iamatikon\" Spring in City Park",
            address: "Central Park, Loutraki 20300, Greece",
            description: "The \"Iamatikon\" spring, located in Loutraki's city park, is a beloved public fountain with a long history. Its water has been flowing for centuries, providing both locals and travelers with refreshment and healing. The mineral composition is said to help with digestion and overall vitality. Unlike commercial spas, this spring is freely accessible and part of the town's cultural heritage. The fountain is framed by greenery and benches, inviting visitors to linger. Elderly residents often come here daily to fill bottles and enjoy the social atmosphere. Informational plaques explain the history and significance of the spring. The park's calm setting makes it a perfect spot for a quiet afternoon break. Children enjoy playing near the fountain while their parents relax nearby. It is one of the simplest yet most authentic wellness experiences in Loutraki.",
            isFavorite: false,
            rate: 4.3,
            latitude: 38.0795,
            longitude: 22.9800
        ),
        ThermalSpring(
            name: "The Luxury Baths Building",
            address: "24 G. Lekkas Str., Loutraki 20300, Greece",
            description: "The Luxury Baths building is a heritage site that represents the golden age of Loutraki's thermal culture. Built in 1934, it quickly became one of the most prestigious therapeutic bathhouses in Greece. Statesmen, artists, and elite guests once visited this elegant facility for healing treatments. Its architecture combines neoclassical design with functional spaces for thermal baths. The building was carefully restored and now forms part of the modern Loutraki Thermal Spa complex. Visitors can still sense the atmosphere of a bygone era while enjoying contemporary wellness services. The marble halls and vintage details give a glimpse into the past. Guided tours highlight the historical role of Loutraki as a healing hub. It is an excellent destination for history lovers as well as wellness enthusiasts. The Luxury Baths building is a true symbol of Loutraki's spa tradition.",
            isFavorite: false,
            rate: 4.7,
            latitude: 38.0780,
            longitude: 22.9780
        ),
        ThermalSpring(
            name: "Seaside Mineral Fountain",
            address: "Promenade near Loutraki Marina, 20300 Loutraki, Greece",
            description: "Along Loutraki's lively seaside promenade stands a public mineral fountain connected to the underground springs. Passersby can stop for a refreshing drink while enjoying the sea breeze. The water is slightly effervescent and rich in minerals, giving it a unique taste. Locals believe it aids digestion and boosts energy during hot summer days. The fountain is well-maintained and surrounded by cafés and restaurants. Its location makes it a convenient wellness stop between beach activities. Visitors often carry small bottles to collect the water for later use. At night, the fountain is illuminated, adding to the promenade's charm. Children enjoy splashing their hands in the cool stream. This small but charming feature connects the natural healing resources of Loutraki directly with everyday city life.",
            isFavorite: false,
            rate: 4.0,
            latitude: 38.0770,
            longitude: 22.9750
        ),
        ThermalSpring(
            name: "Monastery Spring",
            address: "Trail to Saint Patapios Monastery, Loutraki hills, Greece",
            description: "Hidden in the hills above Loutraki, near the Monastery of Saint Patapios, flows a modest spring. Pilgrims and hikers often pause here to refresh themselves after the climb. The water is cold, clear, and naturally mineralized. Monks traditionally maintain the stone trough that collects the spring. Many visitors describe the spring as spiritually uplifting, combining physical refreshment with a sense of peace. The site offers breathtaking views of the Gulf of Corinth. Birds and wildflowers add to the natural charm. The spring is believed to promote endurance and spiritual clarity. Simple benches nearby allow quiet reflection. It is an ideal destination for those seeking both nature and healing traditions.",
            isFavorite: false,
            rate: 4.5,
            latitude: 38.0850,
            longitude: 22.9850
        ),
        ThermalSpring(
            name: "Village Healing Well",
            address: "Central square, Perachora village, near Loutraki, Greece",
            description: "In the nearby village of Perachora stands a stone well fed by underground mineral springs. Locals use it daily, believing the water supports healthy joints and glowing skin. The well is framed by olive trees and traditional houses. Visitors often stop to taste the cool water during their countryside excursions. The surrounding square is peaceful, with a small café offering snacks and coffee. The atmosphere is rustic and authentic, far from tourist crowds. Many families still follow the tradition of collecting water here every Sunday. The well has become a symbol of the village's close connection with nature. Its charm lies in its simplicity and authenticity. Travelers looking for off-the-beaten-path wellness experiences will find this spot rewarding.",
            isFavorite: false,
            rate: 4.2,
            latitude: 38.1200,
            longitude: 22.9200
        ),
        ThermalSpring(
            name: "Hillside Spring Retreat",
            address: "Pine forest trail, southern Loutraki, Greece",
            description: "This hillside spring is located along a shaded hiking path in a pine forest. It is less known to tourists, making it a peaceful retreat. The spring emerges from rocks, forming a small natural basin. The water is cool and slightly sparkling due to natural carbonation. Local hikers claim it helps with rheumatism and fatigue. The surrounding forest provides a fresh, aromatic environment. Wooden signs guide the way to this hidden spot. Simple stone benches allow visitors to rest and enjoy the serenity. Birds and cicadas create a calming natural soundtrack. This spring is perfect for combining outdoor activity with wellness traditions.",
            isFavorite: false,
            rate: 4.1,
            latitude: 38.0600,
            longitude: 22.9800
        ),
        ThermalSpring(
            name: "Old Town Fountain",
            address: "Platia Agora, Old District, Loutraki 20300, Greece",
            description: "In the heart of Loutraki's old district lies a historic fountain with mineral water. Its stone structure reflects traditional Greek design, with carved details and a tiled roof. The fountain has been part of the community for generations. Elderly residents still gather here to collect daily drinking water. The mineral taste is distinct and refreshing, slightly salty yet invigorating. Photographers enjoy capturing the rustic charm of this corner. Street vendors nearby offer fruit and sweets, making the spot lively. Children often play while parents chat around the fountain. Tourists are welcomed by locals to taste the water. This fountain symbolizes the deep-rooted culture of wellness in everyday Loutraki life.",
            isFavorite: false,
            rate: 4.0,
            latitude: 38.0800,
            longitude: 22.9850
        ),
        ThermalSpring(
            name: "Corinth Canal Spring",
            address: "Pathway along Corinth Canal, near Loutraki, Greece",
            description: "A small spring can be found on a pathway overlooking the Corinth Canal. It is not as famous as Loutraki's central spa, but locals appreciate its refreshing qualities. The water is clear, cold, and perfect for hikers exploring the canal area. The setting is dramatic, with steep cliffs and passing ships below. The spring provides a quiet contrast to the canal's engineering marvel. Visitors enjoy pausing here to fill a bottle and admire the view. The spring is easy to miss, so guides often mention it as a hidden secret. Its water is said to relieve thirst quickly due to its mineral balance. A small stone plaque notes its natural origin. It adds a natural wellness element to a historic sightseeing tour.",
            isFavorite: false,
            rate: 3.9,
            latitude: 38.0100,
            longitude: 22.9500
        ),
        ThermalSpring(
            name: "Forest Grove Spring",
            address: "Eastern forest path, outskirts of Loutraki, Greece",
            description: "This spring is located deep within a forest grove on the edge of Loutraki. It requires a short walk through shaded trails, making the journey part of the experience. The water flows into a natural stone basin, cool and rich in minerals. Locals sometimes recommend it for skin health and hydration. The grove is quiet, with the sound of water blending into birdsong. Picnic tables nearby allow visitors to relax and enjoy the scenery. The area is particularly beautiful in spring when wildflowers bloom. Families often spend weekends here combining nature walks with wellness. The spring is modest in size but beloved for its purity. It highlights Loutraki's abundance of natural healing resources.",
            isFavorite: false,
            rate: 4.1,
            latitude: 38.0900,
            longitude: 23.0100
        )
    ]
}

