
import Foundation

struct Spa: Identifiable, Codable {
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

extension Spa {
    static let sampleData: [Spa] = [
        Spa(
            name: "Loutraki Thermal Spa",
            address: "24 G. Lekkas Str., 20300 Loutraki, Greece",
            description: "Loutraki Thermal Spa is the city's flagship wellness facility, renowned for its healing mineral waters. The spa offers hydrotherapy pools, saunas, hammams, and specialized treatment rooms. Guests can choose from a variety of massages, mud therapies, and beauty treatments. Its water is known for helping with arthritis, skin conditions, and respiratory issues. The building combines the historic \"Luxury Baths\" with modern design. Professional therapists provide tailored treatments for individuals, couples, and families. The atmosphere is tranquil, with soothing lighting and gentle music. Visitors can also enjoy yoga classes and wellness programs. The spa café offers healthy snacks and herbal teas. It is a must-visit destination for anyone seeking relaxation and rejuvenation in Loutraki.",
            isFavorite: false,
            rate: 4.9,
            latitude: 38.0781,
            longitude: 22.9781
        ),
        Spa(
            name: "Oasis AquaSpa (Club Hotel Casino Loutraki)",
            address: "48 Posidonos Street, 20300 Loutraki, Greece",
            description: "Oasis AquaSpa is located inside the luxurious Club Hotel Casino Loutraki. It offers an impressive variety of spa treatments and wellness services. The spa includes indoor heated pools, hydrotherapy stations, and a relaxation lounge. Guests can choose massages ranging from aromatherapy to hot stone therapy. Beauty treatments and body wraps are also available. Professional staff provide personalized wellness programs. The spa is perfect for guests who combine leisure with wellness. Couples enjoy private treatment rooms for shared experiences. Business travelers appreciate the chance to unwind after conferences. Oasis AquaSpa blends glamour, comfort, and holistic care.",
            isFavorite: false,
            rate: 4.7,
            latitude: 38.0770,
            longitude: 22.9760
        ),
        Spa(
            name: "Ramada Loutraki Poseidon Resort Spa",
            address: "Poseidonos Avenue, Loutraki 20300, Greece",
            description: "The spa at Ramada Loutraki Poseidon Resort focuses on relaxation and body balance. Guests can enjoy a large pool area with views of the sea. The wellness center offers hydrotherapy, massage therapies, and aromatherapy sessions. A professional team designs customized programs for stress relief. Modern equipment ensures comfort and safety during treatments. Guests often combine spa visits with fitness classes in the resort's gym. Couples' packages are available, offering romantic relaxation. The calm environment is enhanced by natural décor and soft lighting. Children's facilities allow parents to enjoy treatments without worry. This spa offers both holiday pleasure and genuine wellness benefits.",
            isFavorite: false,
            rate: 4.5,
            latitude: 38.0750,
            longitude: 22.9750
        ),
        Spa(
            name: "Wyndham Loutraki Wellness Center",
            address: "Possidonos 5, Loutraki 20300, Greece",
            description: "Wyndham Loutraki Wellness Center is a modern spa facility within the Wyndham resort. It features indoor and outdoor pools, saunas, and steam baths. Guests can choose from an extensive menu of treatments including facials, body scrubs, and hydrotherapy. The spa emphasizes holistic well-being with yoga and Pilates classes. Many visitors praise the professional staff and luxurious atmosphere. The design combines natural stone, wood, and soft colors. Couples enjoy exclusive packages with champagne and private whirlpools. The wellness center is open year-round, making it ideal in every season. It also includes a beauty salon for hair and nail treatments. The Wyndham spa is a symbol of relaxation and luxury in Loutraki.",
            isFavorite: false,
            rate: 4.6,
            latitude: 38.0760,
            longitude: 22.9740
        ),
        Spa(
            name: "Mantas Hotel Spa & Wellness",
            address: "Damaskinou 1, Loutraki 20300, Greece",
            description: "The spa inside Mantas Hotel offers intimate wellness experiences in the city center. Guests enjoy a rooftop pool and wellness corner with saunas. Massage therapies and facials are tailored to individual needs. The spa is compact but highly professional. Its central location makes it easy to visit between sightseeing or business meetings. Visitors appreciate the friendly and attentive staff. The rooftop setting provides relaxing views of the city and sea. Couples often book evening treatments followed by cocktails on the terrace. The hotel combines urban convenience with spa comfort. This is a hidden gem for those seeking a smaller, cozy wellness space.",
            isFavorite: false,
            rate: 4.3,
            latitude: 38.0780,
            longitude: 22.9780
        ),
        Spa(
            name: "Healing Touch Spa",
            address: "Central Loutraki, near main square, 20300 Loutraki, Greece",
            description: "Healing Touch Spa specializes in personalized massage and therapy services. Its focus is on holistic healing through touch, energy, and relaxation. Visitors can choose from Thai massage, reflexology, and deep tissue treatments. The interior design is warm and calming, with natural colors and gentle music. Herbal teas are served after each session. The therapists are experienced in combining traditional techniques with modern wellness practices. Couples often book side-by-side massage sessions. Locals also come regularly, making it a community favorite. The spa offers special packages for long-term treatments. It is a great choice for travelers seeking authentic relaxation.",
            isFavorite: false,
            rate: 4.4
        ),
        Spa(
            name: "Green Oasis Spa",
            address: "Outskirts of Loutraki, Greece",
            description: "Green Oasis Spa is inspired by nature and located in a peaceful setting outside the city center. It emphasizes organic treatments using natural oils and herbs. Guests enjoy massages, body wraps, and aromatherapy sessions. The spa includes an outdoor relaxation garden surrounded by olive trees. The environment is serene and perfect for disconnecting from daily stress. Visitors can also book meditation and breathing workshops. Herbal baths with mineral water are available for skin care. Families enjoy the open-air atmosphere, while couples seek privacy in secluded cabanas. The staff promotes sustainability and eco-friendly practices. Green Oasis Spa is an ideal escape into nature's embrace.",
            isFavorite: false,
            rate: 4.2
        ),
        Spa(
            name: "Beachfront Massage Pavilion",
            address: "Loutraki Central Beach, Promenade, 20300 Loutraki, Greece",
            description: "This open-air pavilion offers unique wellness experiences directly on the beach. Guests can book relaxing massages while listening to the sound of the waves. The treatments include aromatherapy oils and gentle stretching. Sunset sessions are particularly popular for couples. The pavilion's design is simple but romantic, with white curtains and wooden furniture. Visitors appreciate the refreshing sea breeze during therapy. It is an ideal option for those who want to combine beach life with wellness. No booking is required for short treatments, making it spontaneous and flexible. Therapists are trained in traditional Greek and Asian techniques. It is a memorable way to experience relaxation by the sea.",
            isFavorite: false,
            rate: 4.1
        ),
        Spa(
            name: "Glow Beauty & Wellness",
            address: "Shopping street, central Loutraki, 20300 Greece",
            description: "Glow Beauty & Wellness combines beauty services with wellness treatments. The spa offers facials, body scrubs, and oxygen treatments. Professional stylists also provide hair and nail care. The interior is chic and modern, appealing to younger visitors. Guests appreciate the attention to detail in every service. Relaxing massages and lymphatic drainage therapies are available. The spa uses high-quality international cosmetic brands. Its central location makes it convenient for shopping and spa visits in one day. Many guests combine beauty services with relaxation sessions. Glow Beauty & Wellness is perfect for those seeking both elegance and rejuvenation.",
            isFavorite: false,
            rate: 4.0
        ),
        Spa(
            name: "Corinth View Wellness Retreat",
            address: "Hilltop hotel, outskirts of Loutraki, 20300 Greece",
            description: "Corinth View Wellness Retreat is a boutique wellness center with panoramic views of the Gulf of Corinth. It specializes in yoga retreats, meditation sessions, and spa treatments. Guests stay in stylish rooms surrounded by nature. The spa offers hydrotherapy, hot tubs, and herbal steam baths. Wellness packages often include balanced meals with organic ingredients. The retreat's location ensures privacy and quiet. Couples and solo travelers enjoy the peaceful atmosphere. Professional instructors guide yoga and Pilates classes. The terrace is perfect for evening relaxation under the stars. Corinth View Retreat is an ideal destination for those seeking holistic healing and tranquility.",
            isFavorite: false,
            rate: 4.8
        )
    ]
}

