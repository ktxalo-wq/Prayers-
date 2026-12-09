
import SwiftUI

struct Prayer: Identifiable {
    let id = UUID()
    let kurdish: String
    let arabic: String
    let time: String
}

struct City: Identifiable {
    let id = UUID()
    let kurdish: String
    let arabic: String
}

struct ContentView: View {

    @State private var isArabic = false
    @State private var selectedCity = 0

    private let cities = [
        City(kurdish: "هەولێر", arabic: "أربيل"),
        City(kurdish: "سلێمانی", arabic: "السليمانية"),
        City(kurdish: "دهۆک", arabic: "دهوك"),
        City(kurdish: "هەڵەبجە", arabic: "حلبجة"),
        City(kurdish: "کەرکووک", arabic: "كركوك"),
        City(kurdish: "بەغدا", arabic: "بغداد"),
        City(kurdish: "مووسڵ", arabic: "الموصل"),
        City(kurdish: "بەسرە", arabic: "البصرة")
    ]

    private let prayers = [
        Prayer(kurdish: "بەیانی", arabic: "الفجر", time: "--:--"),
        Prayer(kurdish: "نیوەڕۆ", arabic: "الظهر", time: "--:--"),
        Prayer(kurdish: "عەسر", arabic: "العصر", time: "--:--"),
        Prayer(kurdish: "مەغریب", arabic: "المغرب", time: "--:--"),
        Prayer(kurdish: "عیشا", arabic: "العشاء", time: "--:--")
    ]

    var body: some View {
        ZStack {
            Color(red: 0.04, green: 0.15, blue: 0.12)
                .ignoresSafeArea()

            VStack(spacing: 24) {

                HStack {
                    VStack(alignment: .leading) {
                        Text("بانگ")
                            .font(.system(size: 34, weight: .bold))

                        Text(isArabic ?
                             "مواقيت الصلاة" :
                             "کاتەکانی نوێژ")
                            .font(.subheadline)
                            .foregroundStyle(.white.opacity(0.7))
                    }

                    Spacer()

                    Button {
                        isArabic.toggle()
                    } label: {
                        Text(isArabic ? "کوردی" : "عربي")
                            .font(.headline)
                            .padding(12)
                            .background(.white.opacity(0.15))
                            .clipShape(Capsule())
                    }
                }

                VStack(spacing: 12) {
                    Image(systemName: "moon.stars.fill")
                        .font(.system(size: 38))
                        .foregroundStyle(.yellow)

                    Text(isArabic ?
                         "الصلاة القادمة" :
                         "نوێژی داهاتوو")
                        .font(.title2.bold())

                    Text("--:--:--")
                        .font(.system(size: 42, weight: .bold))
                        .monospacedDigit()

                    Text(isArabic ?
                         "الوقت المتبقي للصلاة" :
                         "کاتی ماوە بۆ نوێژی داهاتوو")
                        .font(.subheadline)
                        .foregroundStyle(.white.opacity(0.7))
                }
                .frame(maxWidth: .infinity)
                .padding(.vertical, 28)
                .background(
                    LinearGradient(
                        colors: [
                            Color(red: 0.13, green: 0.34, blue: 0.27),
                            Color(red: 0.08, green: 0.23, blue: 0.19)
                        ],
                        startPoint: .topLeading,
                        endPoint: .bottomTrailing
                    )
                )
                .clipShape(RoundedRectangle(cornerRadius: 25))

                VStack(spacing: 0) {
                    ForEach(prayers) { prayer in
                        HStack {
                            Text(isArabic ?
                                 prayer.arabic :
                                 prayer.kurdish)
                                .font(.headline)

                            Spacer()

                            Text(prayer.time)
                                .font(.title3.bold())
                                .monospacedDigit()
                        }
                        .padding(17)

                        if prayer.id != prayers.last?.id {
                            Divider()
                                .overlay(.white.opacity(0.12))
                        }
                    }
                }
                .background(.white.opacity(0.08))
                .clipShape(RoundedRectangle(cornerRadius: 20))

                Menu {
                    ForEach(cities.indices, id: \.self) { index in
                        Button {
                            selectedCity = index
                        } label: {
                            Text(isArabic ?
                                 cities[index].arabic :
                                 cities[index].kurdish)
                        }
                    }
                } label: {
                    HStack {
                        Image(systemName: "location.fill")

                        Text(isArabic ?
                             cities[selectedCity].arabic :
                             cities[selectedCity].kurdish)

                        Spacer()

                        Image(systemName: "chevron.down")
                    }
                    .padding(17)
                    .background(.white.opacity(0.12))
                    .clipShape(RoundedRectangle(cornerRadius: 15))
                }

                Spacer()
            }
            .foregroundStyle(.white)
            .padding()
            .environment(\.layoutDirection, .rightToLeft)
        }
    }
}

#Preview {
    ContentView()
}
