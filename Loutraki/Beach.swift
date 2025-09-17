
import Foundation

struct Beach: Identifiable, Codable {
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

extension Beach {
    static let sampleData: [Beach] = [
        Beach(
            name: "Loutraki Central Beach",
            address: "Loutraki Promenade, 20300 Loutraki, Greece",
            description: "Loutraki Central Beach is the most popular beach in the city, stretching along the lively promenade. The beach is awarded the Blue Flag for cleanliness and water quality. Its surface is mostly pebbles with crystal-clear waters ideal for swimming. Sunbeds, umbrellas, and beach bars are available throughout the season. Lifeguards are on duty during the summer, ensuring safe conditions for families. Cafés and tavernas line the promenade, offering fresh seafood and refreshments. The beach becomes especially magical at sunset, when the sea glows with golden light. Water sports like paddle boats and snorkeling are available. The promenade makes it perfect for evening strolls. Central Beach represents the heart of Loutraki's seaside lifestyle.",
            isFavorite: false,
            rate: 4.5,
            latitude: 38.0750,
            longitude: 22.9750
        ),
        Beach(
            name: "Skaloma Beach",
            address: "Skaloma area, 10 km west of Loutraki, Greece",
            description: "Skaloma Beach is a quieter alternative to the busy central shore. It is located in a picturesque bay surrounded by hills and pine trees. The beach has clean pebbles and calm turquoise waters. It is less crowded, making it ideal for couples and families seeking tranquility. A few traditional tavernas nearby serve grilled fish and local wine. The sea is shallow near the coast, safe for children to swim. Visitors enjoy snorkeling around the rocky edges of the bay. The beach is accessible by car and has parking areas. Its natural beauty and serenity make it a hidden gem. Skaloma is perfect for escaping the crowds while staying close to Loutraki.",
            isFavorite: false,
            rate: 4.2,
            latitude: 38.0800,
            longitude: 22.9200
        ),
        Beach(
            name: "Perachora Beach",
            address: "Perachora village, 15 km northwest of Loutraki, Greece",
            description: "Perachora Beach lies near the picturesque village of the same name. It combines sandy and pebbly sections with clear blue waters. Surrounded by mountains, it offers breathtaking views of the Corinthian Gulf. The beach is not heavily commercialized, keeping its natural charm. Visitors can bring their own umbrellas and enjoy a picnic. Local fishermen sometimes dock their boats nearby, adding to the authentic feel. The water is perfect for swimming and kayaking. Hiking trails connect the beach with surrounding hills. Nearby, small cafés serve traditional Greek coffee and pastries. Perachora Beach is perfect for those who love nature and authenticity.",
            isFavorite: false,
            rate: 4.3,
            latitude: 38.1200,
            longitude: 22.9200
        ),
        Beach(
            name: "Heraion Lagoon (Vouliagmeni Lake Beach)",
            address: "Vouliagmeni Lake, near Perachora, Loutraki region, Greece",
            description: "Heraion Lagoon is a stunning beach area by the saltwater Vouliagmeni Lake. Its calm, shallow waters are ideal for families with children. The lagoon is surrounded by tavernas offering fresh seafood and local delicacies. Sunbeds and umbrellas are available, but there is also plenty of open space. The area is popular for stand-up paddleboarding and kayaking. The lake's water has a unique turquoise color that changes with the sunlight. Visitors can explore nearby hiking paths with panoramic views. Ancient ruins of the Temple of Hera are located close to the lagoon. The combination of nature, history, and relaxation makes it special. Heraion Lagoon is one of the most beautiful seaside spots near Loutraki.",
            isFavorite: false,
            rate: 4.7,
            latitude: 38.1300,
            longitude: 22.9100
        ),
        Beach(
            name: "Milokopi Beach",
            address: "Forested coast west of Loutraki, Corinthia region, Greece",
            description: "Milokopi Beach is a wild and untouched destination accessible by car through pine forests. It has two sections: one sandy and one pebbly. The crystal-clear waters are perfect for snorkeling and diving. The surrounding rocks and cliffs add dramatic beauty to the landscape. There are no organized facilities, so visitors bring their own umbrellas and water. Its natural isolation attracts adventurous travelers. The beach is also popular for camping under the stars. The sea here is calm and refreshing, ideal for summer swims. The scent of pine trees blends with the sea breeze. Milokopi Beach is a paradise for those who love unspoiled nature.",
            isFavorite: false,
            rate: 4.1,
            latitude: 38.0700,
            longitude: 22.9000
        ),
        Beach(
            name: "Strava Beach",
            address: "Between Loutraki and Perachora, Corinthia region, Greece",
            description: "Strava Beach is a small, quiet bay hidden between cliffs. Its waters are deep and clear, making it popular with divers. The rocky landscape creates natural shade during the afternoon. It is not an organized beach, so visitors enjoy its raw beauty. Local fishermen often visit the bay, adding authenticity. The beach is accessible by a short hike, which adds to its charm. Picnicking under the trees is common. The area is peaceful and rarely crowded, even in high season. The views from the cliffs are excellent for photography. Strava is a secret jewel for those seeking solitude.",
            isFavorite: false,
            rate: 4.0,
            latitude: 38.1000,
            longitude: 22.9400
        ),
        Beach(
            name: "Neraida Beach",
            address: "East Loutraki coastline, 20300 Loutraki, Greece",
            description: "Neraida Beach is a small, romantic spot named after the word \"fairy.\" Its calm waters and pebble shore make it a relaxing escape. The beach is close to the city yet feels secluded. Visitors appreciate the quiet atmosphere away from the central promenade. The water is clean and suitable for swimming. Local legends connect the beach with mythological fairies. A small café nearby provides drinks and snacks. It is especially popular with couples in the evening. Sunsets here are colorful and unforgettable. Neraida Beach is a fairy-tale retreat by the sea.",
            isFavorite: false,
            rate: 4.4,
            latitude: 38.0800,
            longitude: 22.9900
        ),
        Beach(
            name: "Limni Beach (Vouliagmeni Gulf)",
            address: "Near Vouliagmeni Lake, Loutraki region, Greece",
            description: "Limni Beach is located next to the famous lake of Vouliagmeni. It offers both sandy and pebbly areas for swimming. The water is crystal-clear and calm, making it family-friendly. Taverns and beach bars surround the area, providing food and drinks. Visitors enjoy walking between the lake and the sea within minutes. The area is popular for water sports like kayaking and paddleboarding. The surrounding hills are great for hiking. Parking is available nearby, making it easy to access. The beach is lively but not overcrowded. Limni Beach is ideal for combining relaxation and local culture.",
            isFavorite: false,
            rate: 4.3,
            latitude: 38.1250,
            longitude: 22.9150
        ),
        Beach(
            name: "Pefkaki Beach",
            address: "Southern entrance of Loutraki, 20300 Loutraki, Greece",
            description: "Pefkaki Beach is located just outside Loutraki, surrounded by pine trees. The beach is organized with sunbeds, umbrellas, and a beach bar. Its golden sand contrasts with the clear blue sea. The scent of pine trees creates a refreshing environment. Families appreciate the shallow waters for children. The beach bar offers cocktails, snacks, and music. It is easily accessible by car or even on foot from the city. Evening events with live music are sometimes organized here. The combination of nature and comfort makes it very popular. Pefkaki Beach is a great option close to the city center.",
            isFavorite: false,
            rate: 4.2,
            latitude: 38.0650,
            longitude: 22.9800
        ),
        Beach(
            name: "Agioi Theodoroi Beach",
            address: "Agioi Theodoroi, 10 km east of Loutraki, Greece",
            description: "Agioi Theodoroi Beach is located in a neighboring town, but it is popular among Loutraki visitors. It features a long stretch of sand and pebbles. The beach is organized with umbrellas, cafés, and restaurants. Its shallow waters are safe for families and children. The promenade is lively with shops and seaside tavernas. Many Athenians visit here on weekends due to its proximity to the capital. The area also offers cultural events and beach festivals. Water sports and boat rentals are available. The atmosphere is vibrant but welcoming. Agioi Theodoroi Beach is a lively seaside retreat near Loutraki.",
            isFavorite: false,
            rate: 4.1,
            latitude: 38.0800,
            longitude: 23.0200
        )
    ]
}

