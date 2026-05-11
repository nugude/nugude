import Foundation

extension Word {
    static let sampleData: [Word] = [
        // NOUNS
        Word(category: .noun, translations: [
            .english: Translation(language: .english, word: "apple", pronunciation: "/ˈæp.əl/",
                definition: "A round fruit with red, yellow, or green skin and white flesh.",
                examples: ["I eat an apple every day.", "She bought a bag of apples."]),
            .german: Translation(language: .german, word: "Apfel", pronunciation: "/ˈap.fəl/",
                definition: "Eine runde Frucht mit roter, gelber oder grüner Schale und weißem Fruchtfleisch.",
                examples: ["Ich esse jeden Tag einen Apfel.", "Sie kaufte eine Tüte Äpfel."]),
            .korean: Translation(language: .korean, word: "사과", pronunciation: "sa-gwa",
                definition: "빨간색, 노란색 또는 초록색 껍질과 흰 과육을 가진 둥근 과일.",
                examples: ["나는 매일 사과를 먹어요.", "그녀는 사과 한 봉지를 샀어요."])
        ]),
        Word(category: .noun, translations: [
            .english: Translation(language: .english, word: "book", pronunciation: "/bʊk/",
                definition: "A set of written or printed pages bound together.",
                examples: ["I read a book last night.", "The library has many books."]),
            .german: Translation(language: .german, word: "Buch", pronunciation: "/buːx/",
                definition: "Eine Sammlung von beschriebenen oder bedruckten Seiten, die zusammengebunden sind.",
                examples: ["Ich habe gestern Abend ein Buch gelesen.", "Die Bibliothek hat viele Bücher."]),
            .korean: Translation(language: .korean, word: "책", pronunciation: "chaek",
                definition: "함께 묶인 인쇄된 또는 필기된 페이지의 집합.",
                examples: ["나는 어젯밤에 책을 읽었어요.", "도서관에는 많은 책이 있어요."])
        ]),
        Word(category: .noun, translations: [
            .english: Translation(language: .english, word: "water", pronunciation: "/ˈwɔː.tər/",
                definition: "A clear liquid that forms rivers, lakes, and rain.",
                examples: ["Drink plenty of water.", "The water is cold today."]),
            .german: Translation(language: .german, word: "Wasser", pronunciation: "/ˈvas.ər/",
                definition: "Eine klare Flüssigkeit, die Flüsse, Seen und Regen bildet.",
                examples: ["Trink viel Wasser.", "Das Wasser ist heute kalt."]),
            .korean: Translation(language: .korean, word: "물", pronunciation: "mul",
                definition: "강, 호수, 비를 형성하는 투명한 액체.",
                examples: ["물을 많이 마시세요.", "오늘은 물이 차가워요."])
        ]),
        Word(category: .noun, translations: [
            .english: Translation(language: .english, word: "house", pronunciation: "/haʊs/",
                definition: "A building where people live.",
                examples: ["They built a new house.", "The house has three bedrooms."]),
            .german: Translation(language: .german, word: "Haus", pronunciation: "/haʊs/",
                definition: "Ein Gebäude, in dem Menschen leben.",
                examples: ["Sie haben ein neues Haus gebaut.", "Das Haus hat drei Schlafzimmer."]),
            .korean: Translation(language: .korean, word: "집", pronunciation: "jip",
                definition: "사람들이 사는 건물.",
                examples: ["그들은 새 집을 지었어요.", "그 집에는 침실이 세 개 있어요."])
        ]),
        Word(category: .noun, translations: [
            .english: Translation(language: .english, word: "friend", pronunciation: "/frɛnd/",
                definition: "A person whom one knows and likes.",
                examples: ["She is my best friend.", "I met a new friend at school."]),
            .german: Translation(language: .german, word: "Freund", pronunciation: "/fʁɔʏnt/",
                definition: "Eine Person, die man kennt und mag.",
                examples: ["Sie ist meine beste Freundin.", "Ich habe in der Schule einen neuen Freund kennengelernt."]),
            .korean: Translation(language: .korean, word: "친구", pronunciation: "chin-gu",
                definition: "알고 좋아하는 사람.",
                examples: ["그녀는 내 가장 친한 친구예요.", "학교에서 새 친구를 사귀었어요."])
        ]),
        Word(category: .noun, translations: [
            .english: Translation(language: .english, word: "time", pronunciation: "/taɪm/",
                definition: "The ongoing sequence of events in the past, present, and future.",
                examples: ["Time flies when you are having fun.", "What time is it?"]),
            .german: Translation(language: .german, word: "Zeit", pronunciation: "/tsaɪt/",
                definition: "Die fortlaufende Abfolge von Ereignissen in Vergangenheit, Gegenwart und Zukunft.",
                examples: ["Die Zeit vergeht wie im Flug, wenn man Spaß hat.", "Wie spät ist es?"]),
            .korean: Translation(language: .korean, word: "시간", pronunciation: "si-gan",
                definition: "과거, 현재, 미래의 사건들의 연속적인 흐름.",
                examples: ["즐거울 때는 시간이 빨리 가요.", "몇 시예요?"])
        ]),
        // VERBS
        Word(category: .verb, translations: [
            .english: Translation(language: .english, word: "to eat", pronunciation: "/tuː iːt/",
                definition: "To put food into the mouth and swallow it.",
                examples: ["I eat breakfast every morning.", "What do you want to eat?"]),
            .german: Translation(language: .german, word: "essen", pronunciation: "/ˈɛs.ən/",
                definition: "Etwas in den Mund nehmen und schlucken.",
                examples: ["Ich esse jeden Morgen Frühstück.", "Was möchtest du essen?"]),
            .korean: Translation(language: .korean, word: "먹다", pronunciation: "meok-da",
                definition: "음식을 입에 넣고 삼키다.",
                examples: ["나는 매일 아침 아침밥을 먹어요.", "뭘 먹고 싶어요?"])
        ]),
        Word(category: .verb, translations: [
            .english: Translation(language: .english, word: "to run", pronunciation: "/tuː rʌn/",
                definition: "To move swiftly on foot.",
                examples: ["I run every morning.", "She runs faster than me."]),
            .german: Translation(language: .german, word: "laufen", pronunciation: "/ˈlaʊ.fən/",
                definition: "Sich schnell zu Fuß bewegen.",
                examples: ["Ich laufe jeden Morgen.", "Sie läuft schneller als ich."]),
            .korean: Translation(language: .korean, word: "달리다", pronunciation: "dal-li-da",
                definition: "발로 빠르게 이동하다.",
                examples: ["나는 매일 아침 달려요.", "그녀는 나보다 더 빨리 달려요."])
        ]),
        Word(category: .verb, translations: [
            .english: Translation(language: .english, word: "to speak", pronunciation: "/tuː spiːk/",
                definition: "To say words or communicate verbally.",
                examples: ["Can you speak louder?", "She speaks three languages."]),
            .german: Translation(language: .german, word: "sprechen", pronunciation: "/ˈʃpʁɛ.çən/",
                definition: "Wörter sagen oder mündlich kommunizieren.",
                examples: ["Kannst du lauter sprechen?", "Sie spricht drei Sprachen."]),
            .korean: Translation(language: .korean, word: "말하다", pronunciation: "mal-ha-da",
                definition: "말을 하거나 언어로 소통하다.",
                examples: ["더 크게 말해줄 수 있어요?", "그녀는 세 가지 언어를 말할 수 있어요."])
        ]),
        Word(category: .verb, translations: [
            .english: Translation(language: .english, word: "to learn", pronunciation: "/tuː lɜːrn/",
                definition: "To gain knowledge or skills through study or experience.",
                examples: ["I want to learn Spanish.", "Children learn quickly."]),
            .german: Translation(language: .german, word: "lernen", pronunciation: "/ˈlɛʁ.nən/",
                definition: "Wissen oder Fähigkeiten durch Studium oder Erfahrung erlangen.",
                examples: ["Ich möchte Spanisch lernen.", "Kinder lernen schnell."]),
            .korean: Translation(language: .korean, word: "배우다", pronunciation: "bae-u-da",
                definition: "공부나 경험을 통해 지식이나 기술을 얻다.",
                examples: ["나는 스페인어를 배우고 싶어요.", "아이들은 빨리 배워요."])
        ]),
        Word(category: .verb, translations: [
            .english: Translation(language: .english, word: "to love", pronunciation: "/tuː lʌv/",
                definition: "To feel deep affection for someone or something.",
                examples: ["I love my family.", "She loves reading books."]),
            .german: Translation(language: .german, word: "lieben", pronunciation: "/ˈliː.bən/",
                definition: "Tiefe Zuneigung für jemanden oder etwas empfinden.",
                examples: ["Ich liebe meine Familie.", "Sie liebt es, Bücher zu lesen."]),
            .korean: Translation(language: .korean, word: "사랑하다", pronunciation: "sa-rang-ha-da",
                definition: "누군가 또는 무언가에 깊은 애정을 느끼다.",
                examples: ["나는 가족을 사랑해요.", "그녀는 책 읽기를 좋아해요."])
        ]),
        // ADJECTIVES
        Word(category: .adjective, translations: [
            .english: Translation(language: .english, word: "beautiful", pronunciation: "/ˈbjuː.tɪ.fəl/",
                definition: "Pleasing to the senses; attractive.",
                examples: ["What a beautiful sunset!", "She has a beautiful voice."]),
            .german: Translation(language: .german, word: "schön", pronunciation: "/ʃøːn/",
                definition: "Angenehm für die Sinne; attraktiv.",
                examples: ["Was für ein schöner Sonnenuntergang!", "Sie hat eine schöne Stimme."]),
            .korean: Translation(language: .korean, word: "아름답다", pronunciation: "a-reum-dap-da",
                definition: "감각에 즐거움을 주는; 매력적인.",
                examples: ["정말 아름다운 노을이에요!", "그녀는 아름다운 목소리를 가지고 있어요."])
        ]),
        Word(category: .adjective, translations: [
            .english: Translation(language: .english, word: "happy", pronunciation: "/ˈhæp.i/",
                definition: "Feeling or showing pleasure or contentment.",
                examples: ["I am so happy today!", "She looks happy."]),
            .german: Translation(language: .german, word: "glücklich", pronunciation: "/ˈɡlʏk.lɪç/",
                definition: "Freude oder Zufriedenheit fühlend oder zeigend.",
                examples: ["Ich bin heute so glücklich!", "Sie sieht glücklich aus."]),
            .korean: Translation(language: .korean, word: "행복하다", pronunciation: "haeng-bok-ha-da",
                definition: "즐거움이나 만족감을 느끼거나 보여주는.",
                examples: ["오늘 정말 행복해요!", "그녀는 행복해 보여요."])
        ]),
        Word(category: .adjective, translations: [
            .english: Translation(language: .english, word: "fast", pronunciation: "/fæst/",
                definition: "Moving or capable of moving at high speed.",
                examples: ["The cheetah is a fast animal.", "He is a fast runner."]),
            .german: Translation(language: .german, word: "schnell", pronunciation: "/ʃnɛl/",
                definition: "Sich schnell bewegend oder in der Lage, sich schnell zu bewegen.",
                examples: ["Der Gepard ist ein schnelles Tier.", "Er ist ein schneller Läufer."]),
            .korean: Translation(language: .korean, word: "빠르다", pronunciation: "bba-reu-da",
                definition: "고속으로 움직이거나 움직일 수 있는.",
                examples: ["치타는 빠른 동물이에요.", "그는 빠른 달리기 선수예요."])
        ]),
        // ADVERBS
        Word(category: .adverb, translations: [
            .english: Translation(language: .english, word: "quickly", pronunciation: "/ˈkwɪk.li/",
                definition: "At a fast speed; rapidly.",
                examples: ["She finished quickly.", "Please respond quickly."]),
            .german: Translation(language: .german, word: "schnell", pronunciation: "/ʃnɛl/",
                definition: "Mit hoher Geschwindigkeit; rasch.",
                examples: ["Sie hat schnell fertiggemacht.", "Bitte antworte schnell."]),
            .korean: Translation(language: .korean, word: "빨리", pronunciation: "bbal-li",
                definition: "빠른 속도로; 신속하게.",
                examples: ["그녀는 빨리 끝냈어요.", "빨리 대답해 주세요."])
        ]),
        Word(category: .adverb, translations: [
            .english: Translation(language: .english, word: "always", pronunciation: "/ˈɔːl.weɪz/",
                definition: "At all times; on every occasion.",
                examples: ["She always smiles.", "I always brush my teeth before bed."]),
            .german: Translation(language: .german, word: "immer", pronunciation: "/ˈɪm.ər/",
                definition: "Zu jeder Zeit; bei jeder Gelegenheit.",
                examples: ["Sie lächelt immer.", "Ich putze mir immer vor dem Schlafen die Zähne."]),
            .korean: Translation(language: .korean, word: "항상", pronunciation: "hang-sang",
                definition: "언제나; 모든 경우에.",
                examples: ["그녀는 항상 웃어요.", "나는 자기 전에 항상 이를 닦아요."])
        ]),
        // PHRASES
        Word(category: .phrase, translations: [
            .english: Translation(language: .english, word: "Good morning", pronunciation: "/ɡʊd ˈmɔː.nɪŋ/",
                definition: "A greeting said to someone in the morning.",
                examples: ["Good morning! How are you?", "She said good morning to everyone."]),
            .german: Translation(language: .german, word: "Guten Morgen", pronunciation: "/ˈɡuː.tən ˈmɔʁ.ɡən/",
                definition: "Ein Gruß, der am Morgen gesagt wird.",
                examples: ["Guten Morgen! Wie geht es dir?", "Sie sagte allen Guten Morgen."]),
            .korean: Translation(language: .korean, word: "좋은 아침이에요", pronunciation: "jo-eun a-chim-i-e-yo",
                definition: "아침에 하는 인사.",
                examples: ["좋은 아침이에요! 어떻게 지내세요?", "그녀는 모두에게 좋은 아침이라고 했어요."])
        ]),
        Word(category: .phrase, translations: [
            .english: Translation(language: .english, word: "Thank you", pronunciation: "/θæŋk juː/",
                definition: "An expression of gratitude.",
                examples: ["Thank you for your help.", "Thank you very much!"]),
            .german: Translation(language: .german, word: "Danke schön", pronunciation: "/ˈdaŋ.kə ʃøːn/",
                definition: "Ein Ausdruck der Dankbarkeit.",
                examples: ["Danke schön für deine Hilfe.", "Vielen Dank!"]),
            .korean: Translation(language: .korean, word: "감사합니다", pronunciation: "gam-sa-ham-ni-da",
                definition: "감사를 표현하는 말.",
                examples: ["도움 주셔서 감사합니다.", "정말 감사합니다!"])
        ]),
        Word(category: .phrase, translations: [
            .english: Translation(language: .english, word: "How are you?", pronunciation: "/haʊ ɑː juː/",
                definition: "A greeting asking about someone's wellbeing.",
                examples: ["How are you today?", "\"How are you?\" she asked."]),
            .german: Translation(language: .german, word: "Wie geht es Ihnen?", pronunciation: "/viː ɡeːt ɛs ˈiː.nən/",
                definition: "Ein Gruß, der nach dem Wohlbefinden fragt.",
                examples: ["Wie geht es Ihnen heute?", "\"Wie geht es Ihnen?\" fragte sie."]),
            .korean: Translation(language: .korean, word: "어떻게 지내세요?", pronunciation: "eo-tteo-ke ji-nae-se-yo",
                definition: "상대방의 안부를 묻는 인사말.",
                examples: ["오늘 어떻게 지내세요?", "\"어떻게 지내세요?\"라고 그녀가 물었어요."])
        ]),
    ]
}
