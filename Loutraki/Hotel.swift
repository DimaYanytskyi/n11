
import Foundation

struct Hotel: Identifiable, Codable {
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

extension Hotel {
    static let sampleData: [Hotel] = [
        Hotel(
            name: "Club Hotel Casino Loutraki",
            address: "48 Posidonos Street, 20300 Loutraki, Greece",
            description: "Club Hotel Casino Loutraki is one of the most iconic hotels in the city, combining luxury accommodation with entertainment. The hotel offers spacious rooms and suites, many with balconies overlooking the Corinthian Gulf. Guests can enjoy access to a private beach, multiple swimming pools, and lush gardens. The property also features a world-class casino, considered one of the largest in Europe. Dining options include gourmet restaurants, a buffet, and stylish bars. The hotel's spa provides a full menu of wellness treatments and relaxation areas. Business travelers benefit from large conference halls and meeting spaces. Evening entertainment includes live shows, music, and themed nights. Families appreciate the children's activities and family-friendly services. It is a landmark destination that merges glamour, leisure, and relaxation in Loutraki.",
            isFavorite: false,
            rate: 4.8,
            latitude: 38.0770,
            longitude: 22.9760
        ),
        Hotel(
            name: "Wyndham Loutraki Poseidon Resort",
            address: "Possidonos 5, 20300 Loutraki, Greece",
            description: "Wyndham Loutraki Poseidon Resort is a five-star seafront property offering elegance and tranquility. The resort is set among beautifully landscaped gardens with direct access to the sea. Rooms and villas are modern, bright, and designed for comfort. Guests enjoy multiple swimming pools, tennis courts, and a fitness center. The resort's spa provides hydrotherapy, massages, and personalized wellness programs. Dining options feature Mediterranean cuisine with fresh local ingredients. Conference facilities and banquet halls make it suitable for corporate and social events. Families find plenty of activities for children, including a kids' club and playground. The location near both Loutraki and Corinth makes it convenient for sightseeing. It is a top choice for travelers seeking both relaxation and luxury.",
            isFavorite: false,
            rate: 4.7,
            latitude: 38.0760,
            longitude: 22.9740
        ),
        Hotel(
            name: "Ramada Loutraki Poseidon Resort",
            address: "Poseidonos Avenue, Loutraki 20300, Greece",
            description: "Ramada Loutraki Poseidon Resort offers four-star comfort in a peaceful seaside setting. Guests are welcomed with warm hospitality and elegant interiors. The resort provides comfortable rooms and spacious suites, some with panoramic sea views. Facilities include swimming pools, wellness services, and direct beach access. The on-site restaurants serve Greek and international cuisine. A fully equipped fitness center and tennis courts are available for active guests. The resort is family-friendly, with child-friendly amenities and safe play areas. Business services are also offered, including meeting rooms. The surrounding gardens create a relaxing atmosphere for evening walks. It is a versatile destination suitable for couples, families, and corporate visitors.",
            isFavorite: false,
            rate: 4.5,
            latitude: 38.0750,
            longitude: 22.9750
        ),
        Hotel(
            name: "Hotel Pappas",
            address: "Pezoulia – Peykaki, Loutraki 20300, Greece",
            description: "Hotel Pappas is a family-owned three-star hotel with a cozy atmosphere. Located near the sea, it provides stunning views of the Corinthian Gulf. Rooms are simple yet comfortable, many with balconies. Guests can enjoy a swimming pool, bar, and restaurant with traditional Greek cuisine. The hotel is known for its friendly staff and personal service. A lush garden surrounds the property, creating a peaceful environment. The location is convenient for exploring both the beach and the city center. Cultural and archaeological sites nearby are easily accessible. Hotel Pappas is popular with repeat visitors who appreciate its authenticity. It offers excellent value for a traditional Greek seaside stay.",
            isFavorite: false,
            rate: 4.2,
            latitude: 38.0650,
            longitude: 22.9800
        ),
        Hotel(
            name: "Mantas Hotel",
            address: "Damaskinou 1, Loutraki 20300, Greece",
            description: "Mantas Hotel is a modern hotel situated close to the central beach and promenade. The rooms are stylishly decorated and equipped with modern amenities. A rooftop pool and bar provide stunning city and sea views. The hotel offers a fitness center, sauna, and wellness services. Guests enjoy an international buffet breakfast every morning. The staff is known for being attentive and professional. Business travelers can use meeting rooms and free Wi-Fi throughout the property. Its central location makes it ideal for walking to shops, restaurants, and attractions. Families also find the hotel convenient due to its proximity to the beach. Mantas Hotel combines urban comfort with seaside relaxation.",
            isFavorite: false,
            rate: 4.3,
            latitude: 38.0780,
            longitude: 22.9780
        ),
        Hotel(
            name: "Mantas Seaside Hotel",
            address: "Poseidonos Avenue 12, Loutraki 20300, Greece",
            description: "Mantas Seaside Hotel is a beachfront property that focuses on convenience and comfort. Rooms are bright and equipped with balconies facing the sea. Guests can enjoy breakfast while watching the sunrise over the Corinthian Gulf. The hotel's restaurant offers a mix of Greek and Mediterranean dishes. Its location on the promenade makes it ideal for evening walks. A cozy lounge and bar provide a relaxing place after a day at the beach. The staff helps organize local excursions and activities. Free Wi-Fi and modern facilities cater to both tourists and business guests. The atmosphere is welcoming and friendly, especially for families. It is an excellent choice for travelers who want to stay right on the beach.",
            isFavorite: false,
            rate: 4.4
        ),
        Hotel(
            name: "Grand Olympic Hotel",
            address: "Ethnikis Antistaseos 1, Loutraki 20300, Greece",
            description: "Grand Olympic Hotel is a centrally located four-star hotel ideal for both leisure and business travelers. It offers spacious rooms with elegant décor and comfortable furnishings. Guests appreciate the hotel's hearty breakfast and attentive staff. Conference and meeting rooms make it suitable for professional events. The hotel also provides a fitness center and wellness area. Its location near the main square allows easy access to shops, restaurants, and cultural sites. The beach is just a short walk away. Families find it convenient for exploring the city on foot. Modern amenities and a stylish lobby add to its appeal. It is a reliable option for visitors seeking comfort in the city center.",
            isFavorite: false,
            rate: 4.1
        ),
        Hotel(
            name: "Hotel Segas",
            address: "11 Damaskinou Street, Loutraki 20300, Greece",
            description: "Hotel Segas is a boutique-style family hotel known for its hospitality. It offers clean, comfortable rooms decorated with a personal touch. The owners provide detailed recommendations for local attractions and dining. Guests enjoy a traditional Greek breakfast with homemade products. The hotel is centrally located, just a short walk from the beach. Its small size ensures a friendly and intimate atmosphere. Many repeat visitors consider it their \"home in Loutraki.\" The property emphasizes cleanliness and customer care. Local excursions and tours can be arranged directly at reception. Hotel Segas provides authentic Greek hospitality at an affordable price.",
            isFavorite: false,
            rate: 4.0
        ),
        Hotel(
            name: "Paolo Hotel",
            address: "32 Ethnikis Antistaseos Street, Loutraki 20300, Greece",
            description: "Paolo Hotel is a budget-friendly option with a convenient central location. It offers simple rooms equipped with basic amenities. Guests appreciate its cleanliness and friendly service. The beach is within walking distance, making it ideal for summer holidays. The hotel has a casual café and lounge area. Families and couples looking for affordable accommodation often choose Paolo Hotel. Free Wi-Fi is available throughout the property. Its proximity to shops and tavernas adds to the convenience. The hotel is also a good base for day trips to Corinth and nearby archaeological sites. Paolo Hotel offers comfort without luxury, appealing to travelers on a budget.",
            isFavorite: false,
            rate: 3.8
        ),
        Hotel(
            name: "Siagas Beach Hotel",
            address: "Agioi Theodoroi, near Loutraki 20003, Greece",
            description: "Siagas Beach Hotel is located slightly outside Loutraki in Agioi Theodoroi, offering a tranquil seaside experience. The hotel has direct access to a long sandy beach. Rooms are bright and many face the sea with private balconies. Guests can relax at the outdoor pool or beach bar. The restaurant serves Mediterranean dishes and fresh seafood. It is a popular choice for weddings and social events due to its large spaces. The atmosphere is calm and ideal for couples or families seeking peace. Free parking and Wi-Fi are available. Excursions to Loutraki or Corinth are easy to arrange from here. Siagas Beach Hotel combines coastal serenity with easy access to attractions.",
            isFavorite: false,
            rate: 4.2
        )
    ]
}

