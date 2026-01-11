// MARK: - Book 구조체

struct Book {
    let id: Int
    let title: String
    let author: [String]?          // nil = 작가 미상, 배열 = 공저 가능
    let genre: Int                 // 100: 소설, 200: 에세이, 300: 자기계발, 400: 역사, 500: 과학, 600: 시/문학, 700: 경제/경영
    let publishYear: Int
    let price: Int?                // nil = 절판
    let rating: Double?            // nil = 평점 없음
    let pageCount: Int?            // nil = 페이지 수 미정
    let isBestseller: Bool
}

// MARK: - 더미 데이터 (100개)

let books: [Book] = [
    
    // ========================================
    // 1-20: 소설 (genre: 100)
    // ========================================
    
    Book(id: 1, title: "달러구트 꿈 백화점", author: ["이미예"], genre: 100, publishYear: 2020, price: 13800, rating: 4.5, pageCount: 296, isBestseller: true),
    Book(id: 2, title: "아몬드", author: ["손원평"], genre: 100, publishYear: 2017, price: 12000, rating: 4.7, pageCount: 264, isBestseller: true),
    Book(id: 3, title: "불편한 편의점", author: ["김호연"], genre: 100, publishYear: 2021, price: 14000, rating: 4.3, pageCount: 268, isBestseller: true),
    Book(id: 4, title: "파친코", author: ["이민진"], genre: 100, publishYear: 2022, price: 16800, rating: 4.6, pageCount: 512, isBestseller: true),
    Book(id: 5, title: "작별인사", author: ["김영하"], genre: 100, publishYear: 2022, price: 15000, rating: 4.2, pageCount: 324, isBestseller: true),
    Book(id: 6, title: "밤의 문이 열린다", author: ["박서련"], genre: 100, publishYear: 2027, price: 14500, rating: nil, pageCount: nil, isBestseller: false),
    Book(id: 7, title: "설자은 살인사건", author: ["김별"], genre: 100, publishYear: 2028, price: 16000, rating: nil, pageCount: nil, isBestseller: false),
    Book(id: 8, title: "일곱 개의 밤", author: ["정유정", "김영하"], genre: 100, publishYear: 2023, price: 17500, rating: 4.4, pageCount: 428, isBestseller: true),
    Book(id: 9, title: "크로스오버", author: ["이수현", "박민규", "김초엽"], genre: 100, publishYear: 2024, price: 19000, rating: 4.1, pageCount: 356, isBestseller: false),
    Book(id: 10, title: "춘향전", author: nil, genre: 100, publishYear: 1800, price: nil, rating: nil, pageCount: 124, isBestseller: false),
    Book(id: 11, title: "홍길동전", author: nil, genre: 100, publishYear: 1600, price: 8500, rating: 4.3, pageCount: 98, isBestseller: false),
    Book(id: 12, title: "심청전", author: nil, genre: 100, publishYear: 1700, price: nil, rating: nil, pageCount: 112, isBestseller: false),
    Book(id: 13, title: "흥부전", author: nil, genre: 100, publishYear: 1750, price: 7800, rating: 4.1, pageCount: 86, isBestseller: false),
    Book(id: 14, title: "그해 겨울은 따뜻했네", author: ["박완서"], genre: 100, publishYear: 1983, price: nil, rating: 4.6, pageCount: 312, isBestseller: false),
    Book(id: 15, title: "원미동 사람들", author: ["양귀자"], genre: 100, publishYear: 1987, price: nil, rating: 4.4, pageCount: 284, isBestseller: false),
    Book(id: 16, title: "82년생 김지영", author: ["조남주"], genre: 100, publishYear: 2016, price: 13800, rating: 4.1, pageCount: 190, isBestseller: true),
    Book(id: 17, title: "1984", author: ["조지 오웰"], genre: 100, publishYear: 1949, price: 12500, rating: 4.7, pageCount: 368, isBestseller: true),
    Book(id: 18, title: "동물농장", author: ["조지 오웰"], genre: 100, publishYear: 1945, price: 10800, rating: 4.5, pageCount: 152, isBestseller: true),
    Book(id: 19, title: "지구 끝의 온실", author: ["김초엽"], genre: 100, publishYear: 2021, price: 14800, rating: 4.5, pageCount: 332, isBestseller: true),
    Book(id: 20, title: "호밀밭의 파수꾼", author: ["J.D. 샐린저"], genre: 100, publishYear: 1951, price: 12000, rating: 4.3, pageCount: 288, isBestseller: true),
    
    // ========================================
    // 21-35: 에세이 (genre: 200)
    // ========================================
    
    Book(id: 21, title: "죽고 싶지만 떡볶이는 먹고 싶어", author: ["백세희"], genre: 200, publishYear: 2018, price: 14000, rating: 4.3, pageCount: 248, isBestseller: true),
    Book(id: 22, title: "언어의 온도", author: ["이기주"], genre: 200, publishYear: 2016, price: 13800, rating: 4.4, pageCount: 296, isBestseller: true),
    Book(id: 23, title: "나는 나로 살기로 했다", author: ["김수현"], genre: 200, publishYear: 2016, price: 13800, rating: 4.2, pageCount: 272, isBestseller: true),
    Book(id: 24, title: "우리가 사랑한 도시", author: ["손미나", "이석원", "박준"], genre: 200, publishYear: 2023, price: 16800, rating: 4.1, pageCount: 328, isBestseller: false),
    Book(id: 25, title: "작가들의 서재", author: ["김영하", "은희경", "공지영", "신경숙"], genre: 200, publishYear: 2019, price: 18500, rating: 4.3, pageCount: 384, isBestseller: false),
    Book(id: 26, title: "매일 감사 일기", author: ["박현우"], genre: 200, publishYear: 2027, price: 14500, rating: nil, pageCount: nil, isBestseller: false),
    Book(id: 27, title: "서른 이후의 시간", author: ["이슬아"], genre: 200, publishYear: 2028, price: 15000, rating: nil, pageCount: 240, isBestseller: false),
    Book(id: 28, title: "나의 유럽 미술관 순례", author: ["김영숙"], genre: 200, publishYear: 2005, price: nil, rating: 4.5, pageCount: 356, isBestseller: false),
    Book(id: 29, title: "그때 그 골목", author: ["정호승"], genre: 200, publishYear: 1998, price: nil, rating: 4.2, pageCount: 224, isBestseller: false),
    Book(id: 30, title: "명심보감", author: nil, genre: 200, publishYear: 1393, price: 9800, rating: 4.6, pageCount: 156, isBestseller: false),
    Book(id: 31, title: "당신이 옳다", author: ["정혜신"], genre: 200, publishYear: 2018, price: 15800, rating: 4.4, pageCount: 316, isBestseller: true),
    Book(id: 32, title: "내가 틀릴 수도 있습니다", author: ["비욘 나티코 린데블라드"], genre: 200, publishYear: 2022, price: 16800, rating: 4.5, pageCount: 248, isBestseller: true),
    Book(id: 33, title: "어른의 어휘력", author: ["유선경"], genre: 200, publishYear: 2021, price: 15800, rating: 4.0, pageCount: 312, isBestseller: false),
    Book(id: 34, title: "서른의 반격", author: ["손미나"], genre: 200, publishYear: 2017, price: 15000, rating: 4.3, pageCount: 288, isBestseller: true),
    Book(id: 35, title: "오늘 밤, 세계에서 이 사랑이 사라진다 해도", author: ["이치조 미사키"], genre: 200, publishYear: 2021, price: 14800, rating: 4.6, pageCount: 304, isBestseller: true),
    
    // ========================================
    // 36-50: 자기계발 (genre: 300)
    // ========================================
    
    Book(id: 36, title: "역행자", author: ["자청"], genre: 300, publishYear: 2022, price: 17500, rating: 4.2, pageCount: 368, isBestseller: true),
    Book(id: 37, title: "아주 작은 습관의 힘", author: ["제임스 클리어"], genre: 300, publishYear: 2019, price: 16000, rating: 4.6, pageCount: 360, isBestseller: true),
    Book(id: 38, title: "데일 카네기 인간관계론", author: ["데일 카네기"], genre: 300, publishYear: 1936, price: 15800, rating: 4.5, pageCount: 384, isBestseller: true),
    Book(id: 39, title: "함께 자라기", author: ["김창준", "박태웅"], genre: 300, publishYear: 2020, price: 16000, rating: 4.3, pageCount: 296, isBestseller: false),
    Book(id: 40, title: "성공하는 사람들의 7가지 습관 워크북", author: ["스티븐 코비", "숀 코비"], genre: 300, publishYear: 2018, price: 22000, rating: 4.4, pageCount: 412, isBestseller: true),
    Book(id: 41, title: "꿈꾸는 다락방", author: ["이지성"], genre: 300, publishYear: 2007, price: nil, rating: 4.1, pageCount: 288, isBestseller: false),
    Book(id: 42, title: "시크릿", author: ["론다 번"], genre: 300, publishYear: 2006, price: nil, rating: 3.9, pageCount: 256, isBestseller: false),
    Book(id: 43, title: "생각 정리의 기술 2.0", author: ["박소연"], genre: 300, publishYear: 2028, price: 16000, rating: nil, pageCount: nil, isBestseller: false),
    Book(id: 44, title: "자기 혁명 3.0", author: ["최동석"], genre: 300, publishYear: 2027, price: 18500, rating: nil, pageCount: nil, isBestseller: false),
    Book(id: 45, title: "몰입", author: ["황농문"], genre: 300, publishYear: 2008, price: 16800, rating: 4.4, pageCount: 424, isBestseller: true),
    Book(id: 46, title: "더 해빙", author: ["이서윤"], genre: 300, publishYear: 2020, price: 16000, rating: 4.3, pageCount: 308, isBestseller: true),
    Book(id: 47, title: "마인드셋", author: ["캐롤 드웩"], genre: 300, publishYear: 2006, price: 18000, rating: 4.5, pageCount: 392, isBestseller: true),
    Book(id: 48, title: "그릿", author: ["앤절라 더크워스"], genre: 300, publishYear: 2016, price: 16800, rating: 4.3, pageCount: 416, isBestseller: true),
    Book(id: 49, title: "미라클 모닝", author: ["할 엘로드"], genre: 300, publishYear: 2016, price: 14800, rating: 4.3, pageCount: 256, isBestseller: true),
    Book(id: 50, title: "부자 아빠 가난한 아빠", author: ["로버트 기요사키"], genre: 300, publishYear: 1997, price: 15800, rating: 4.4, pageCount: 336, isBestseller: true),
    
    // ========================================
    // 51-65: 역사 (genre: 400)
    // ========================================
    
    Book(id: 51, title: "총균쇠", author: ["재레드 다이아몬드"], genre: 400, publishYear: 1997, price: 28000, rating: 4.6, pageCount: 752, isBestseller: true),
    Book(id: 52, title: "사피엔스", author: ["유발 하라리"], genre: 400, publishYear: 2011, price: 24000, rating: 4.7, pageCount: 636, isBestseller: true),
    Book(id: 53, title: "역사의 쓸모", author: ["최태성"], genre: 400, publishYear: 2019, price: 16000, rating: 4.3, pageCount: 308, isBestseller: true),
    Book(id: 54, title: "삼국유사", author: nil, genre: 400, publishYear: 1281, price: 18000, rating: 4.5, pageCount: 324, isBestseller: false),
    Book(id: 55, title: "삼국사기", author: nil, genre: 400, publishYear: 1145, price: 22000, rating: 4.4, pageCount: 456, isBestseller: false),
    Book(id: 56, title: "조선왕조실록 발췌본", author: nil, genre: 400, publishYear: 1413, price: 35000, rating: 4.7, pageCount: 824, isBestseller: false),
    Book(id: 57, title: "한국 근현대사를 읽는다", author: ["박찬승", "이영훈", "정병준"], genre: 400, publishYear: 2020, price: 25000, rating: 4.2, pageCount: 548, isBestseller: false),
    Book(id: 58, title: "동아시아 역사 분쟁", author: ["하종문", "김기정", "박훈"], genre: 400, publishYear: 2018, price: 19800, rating: 4.0, pageCount: 412, isBestseller: false),
    Book(id: 59, title: "한국사 신론", author: ["이기백"], genre: 400, publishYear: 1967, price: nil, rating: 4.5, pageCount: 524, isBestseller: false),
    Book(id: 60, title: "조선후기 당쟁사 연구", author: ["이태진"], genre: 400, publishYear: 1985, price: nil, rating: nil, pageCount: 368, isBestseller: false),
    Book(id: 61, title: "2030 미래의 역사", author: ["김난도"], genre: 400, publishYear: 2027, price: 19800, rating: nil, pageCount: nil, isBestseller: false),
    Book(id: 62, title: "나의 문화유산답사기", author: ["유홍준"], genre: 400, publishYear: 1993, price: 16800, rating: 4.5, pageCount: 432, isBestseller: true),
    Book(id: 63, title: "호모 데우스", author: ["유발 하라리"], genre: 400, publishYear: 2015, price: 24000, rating: 4.4, pageCount: 584, isBestseller: true),
    Book(id: 64, title: "역사란 무엇인가", author: ["E.H. 카"], genre: 400, publishYear: 1961, price: 12000, rating: 4.4, pageCount: 256, isBestseller: false),
    Book(id: 65, title: "백범일지", author: ["김구"], genre: 400, publishYear: 1947, price: 10800, rating: 4.7, pageCount: 324, isBestseller: true),
    
    // ========================================
    // 66-80: 과학 (genre: 500)
    // ========================================
    
    Book(id: 66, title: "코스모스", author: ["칼 세이건"], genre: 500, publishYear: 1980, price: 22000, rating: 4.8, pageCount: 584, isBestseller: true),
    Book(id: 67, title: "이기적 유전자", author: ["리처드 도킨스"], genre: 500, publishYear: 1976, price: 20000, rating: 4.6, pageCount: 512, isBestseller: true),
    Book(id: 68, title: "시간의 역사", author: ["스티븐 호킹"], genre: 500, publishYear: 1988, price: 15000, rating: 4.5, pageCount: 248, isBestseller: true),
    Book(id: 69, title: "빅데이터 인문학", author: ["김진호", "이정모", "박한선"], genre: 500, publishYear: 2020, price: 18000, rating: 4.3, pageCount: 352, isBestseller: true),
    Book(id: 70, title: "뇌과학의 모든 것", author: ["정재승", "김대수"], genre: 500, publishYear: 2021, price: 22000, rating: 4.4, pageCount: 468, isBestseller: false),
    Book(id: 71, title: "물리학 특강", author: ["김상욱", "이강영", "박권"], genre: 500, publishYear: 2022, price: 19500, rating: 4.2, pageCount: 384, isBestseller: false),
    Book(id: 72, title: "엔트로피", author: ["제레미 리프킨"], genre: 500, publishYear: 1980, price: nil, rating: 4.3, pageCount: 368, isBestseller: false),
    Book(id: 73, title: "카오스", author: ["제임스 글릭"], genre: 500, publishYear: 1987, price: nil, rating: 4.4, pageCount: 412, isBestseller: false),
    Book(id: 74, title: "2030 뇌과학의 미래", author: ["최성윤"], genre: 500, publishYear: 2028, price: 21000, rating: nil, pageCount: nil, isBestseller: false),
    Book(id: 75, title: "양자컴퓨터 시대", author: ["김상욱", "이준구"], genre: 500, publishYear: 2027, price: 23000, rating: nil, pageCount: 380, isBestseller: false),
    Book(id: 76, title: "동의보감 발췌본", author: nil, genre: 500, publishYear: 1613, price: 45000, rating: 4.6, pageCount: 628, isBestseller: false),
    Book(id: 77, title: "인터스텔라의 과학", author: ["킵 손"], genre: 500, publishYear: 2014, price: 25000, rating: 4.5, pageCount: 412, isBestseller: true),
    Book(id: 78, title: "AI 2041", author: ["리카이푸"], genre: 500, publishYear: 2021, price: 22000, rating: 4.1, pageCount: 536, isBestseller: false),
    Book(id: 79, title: "생명이란 무엇인가", author: ["에르빈 슈뢰딩거"], genre: 500, publishYear: 1944, price: 13000, rating: 4.4, pageCount: 192, isBestseller: false),
    Book(id: 80, title: "엘레강트 유니버스", author: ["브라이언 그린"], genre: 500, publishYear: 1999, price: 20000, rating: 4.3, pageCount: 512, isBestseller: false),
    
    // ========================================
    // 81-90: 시/문학 (genre: 600)
    // ========================================
    
    Book(id: 81, title: "꽃을 보듯 너를 본다", author: ["나태주"], genre: 600, publishYear: 2015, price: 10000, rating: 4.6, pageCount: 144, isBestseller: true),
    Book(id: 82, title: "서시", author: ["윤동주"], genre: 600, publishYear: 1948, price: 9800, rating: 4.8, pageCount: 128, isBestseller: true),
    Book(id: 83, title: "풀꽃", author: ["나태주"], genre: 600, publishYear: 2016, price: 12000, rating: 4.5, pageCount: 152, isBestseller: true),
    Book(id: 84, title: "고려가요 선집", author: nil, genre: 600, publishYear: 1200, price: nil, rating: nil, pageCount: 96, isBestseller: false),
    Book(id: 85, title: "향가 모음집", author: nil, genre: 600, publishYear: 800, price: 15000, rating: 4.3, pageCount: 84, isBestseller: false),
    Book(id: 86, title: "시조 삼백수", author: nil, genre: 600, publishYear: 1728, price: 12500, rating: 4.4, pageCount: 168, isBestseller: false),
    Book(id: 87, title: "2028 시선집", author: ["한국시인협회"], genre: 600, publishYear: 2028, price: 15000, rating: nil, pageCount: nil, isBestseller: false),
    Book(id: 88, title: "사랑의 시 100선", author: ["나태주", "정호승", "안도현"], genre: 600, publishYear: 2020, price: 14500, rating: 4.5, pageCount: 208, isBestseller: false),
    Book(id: 89, title: "백석 시집", author: ["백석"], genre: 600, publishYear: 1936, price: 11000, rating: 4.7, pageCount: 136, isBestseller: false),
    Book(id: 90, title: "사랑은 언제나", author: ["류시화"], genre: 600, publishYear: 2018, price: 14500, rating: 4.2, pageCount: 192, isBestseller: false),
    
    // ========================================
    // 91-100: 경제/경영 (genre: 700)
    // ========================================
    
    Book(id: 91, title: "넛지", author: ["리처드 탈러"], genre: 700, publishYear: 2008, price: 22000, rating: 4.3, pageCount: 488, isBestseller: true),
    Book(id: 92, title: "생각에 관한 생각", author: ["대니얼 카너먼"], genre: 700, publishYear: 2011, price: 25000, rating: 4.5, pageCount: 624, isBestseller: true),
    Book(id: 93, title: "제로 투 원", author: ["피터 틸"], genre: 700, publishYear: 2014, price: 16000, rating: 4.4, pageCount: 280, isBestseller: true),
    Book(id: 94, title: "린 스타트업 실전편", author: ["에릭 리스", "애쉬 모리아"], genre: 700, publishYear: 2019, price: 21000, rating: 4.2, pageCount: 412, isBestseller: false),
    Book(id: 95, title: "하버드 협상 수업", author: ["로저 피셔", "윌리엄 유리", "브루스 패튼"], genre: 700, publishYear: 1991, price: 18500, rating: 4.5, pageCount: 356, isBestseller: true),
    Book(id: 96, title: "위대한 기업을 넘어", author: ["짐 콜린스"], genre: 700, publishYear: 2009, price: nil, rating: 4.3, pageCount: 324, isBestseller: false),
    Book(id: 97, title: "경영의 실제", author: ["피터 드러커"], genre: 700, publishYear: 1954, price: nil, rating: 4.6, pageCount: 468, isBestseller: false),
    Book(id: 98, title: "2029 경제 대전망", author: ["김경준"], genre: 700, publishYear: 2028, price: 19500, rating: nil, pageCount: nil, isBestseller: false),
    Book(id: 99, title: "AI 시대의 경영전략", author: ["정재승", "김난도", "이광재"], genre: 700, publishYear: 2027, price: 24000, rating: nil, pageCount: 420, isBestseller: false),
    Book(id: 100, title: "블랙스완", author: ["나심 탈레브"], genre: 700, publishYear: 2007, price: 23000, rating: 4.4, pageCount: 568, isBestseller: true)
]
