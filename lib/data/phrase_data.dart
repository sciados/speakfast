import '../models/phrase.dart';

/// Substitution word lists shared across phrase templates, keyed by id.
///
/// Each [BlankOption]'s Spanish text already includes the correct
/// article/preposition, so templates can insert it directly.
final Map<String, List<BlankOption>> blankOptionLists = {
  'language': const [
    BlankOption(english: 'English', spanish: 'inglés', emoji: '🇬🇧'),
    BlankOption(english: 'French', spanish: 'francés', emoji: '🇫🇷'),
    BlankOption(english: 'German', spanish: 'alemán', emoji: '🇩🇪'),
    BlankOption(english: 'Italian', spanish: 'italiano', emoji: '🇮🇹'),
    BlankOption(english: 'Portuguese', spanish: 'portugués', emoji: '🇵🇹'),
  ],
  'request_item': const [
    BlankOption(english: 'a coffee', spanish: 'un café', emoji: '☕'),
    BlankOption(english: 'water', spanish: 'agua', emoji: '💧'),
    BlankOption(english: 'a beer', spanish: 'una cerveza', emoji: '🍺'),
    BlankOption(english: 'the wifi password', spanish: 'la contraseña del wifi', emoji: '📶'),
    BlankOption(english: 'a room', spanish: 'una habitación', emoji: '🛏️'),
    BlankOption(english: 'a towel', spanish: 'una toalla', emoji: '🛁'),
    BlankOption(english: 'an umbrella', spanish: 'un paraguas', emoji: '☂️'),
    BlankOption(english: 'a charger', spanish: 'un cargador', emoji: '🔌'),
    BlankOption(english: 'sun cream', spanish: 'crema solar', emoji: '🧴'),
    BlankOption(english: 'a map', spanish: 'un mapa', emoji: '🗺️'),
    BlankOption(english: 'a taxi', spanish: 'un taxi', emoji: '🚕'),
    BlankOption(english: 'the bill', spanish: 'la cuenta', emoji: '🧾'),
  ],
  // "Do you have ___?" (availability/stock check) reads oddly for things
  // you'd order rather than check for — "Do you have a coffee?" sounds
  // like asking if you've had one, not ordering. Kept to items you'd
  // genuinely ask a business to check they have.
  'availability_item': const [
    BlankOption(english: 'the wifi password', spanish: 'la contraseña del wifi', emoji: '📶'),
    BlankOption(english: 'a room', spanish: 'una habitación', emoji: '🛏️'),
    BlankOption(english: 'a towel', spanish: 'una toalla', emoji: '🛁'),
    BlankOption(english: 'an umbrella', spanish: 'un paraguas', emoji: '☂️'),
    BlankOption(english: 'a charger', spanish: 'un cargador', emoji: '🔌'),
    BlankOption(english: 'sun cream', spanish: 'crema solar', emoji: '🧴'),
    BlankOption(english: 'a map', spanish: 'un mapa', emoji: '🗺️'),
  ],
  // "How much does ___ cost?" — dropped the wifi password (not sold) and
  // the bill (it IS the cost, asking its own cost is circular).
  'priced_item': const [
    BlankOption(english: 'a coffee', spanish: 'un café', emoji: '☕'),
    BlankOption(english: 'water', spanish: 'agua', emoji: '💧'),
    BlankOption(english: 'a beer', spanish: 'una cerveza', emoji: '🍺'),
    BlankOption(english: 'a room', spanish: 'una habitación', emoji: '🛏️'),
    BlankOption(english: 'a towel', spanish: 'una toalla', emoji: '🛁'),
    BlankOption(english: 'an umbrella', spanish: 'un paraguas', emoji: '☂️'),
    BlankOption(english: 'a charger', spanish: 'un cargador', emoji: '🔌'),
    BlankOption(english: 'sun cream', spanish: 'crema solar', emoji: '🧴'),
    BlankOption(english: 'a map', spanish: 'un mapa', emoji: '🗺️'),
    BlankOption(english: 'a taxi', spanish: 'un taxi', emoji: '🚕'),
  ],
  // "Where can I find ___?" — dropped the wifi password (you ask FOR it,
  // don't "find" it), a room (you book one, don't "find" it) and the bill
  // (it's brought to you, not located).
  'findable_item': const [
    BlankOption(english: 'a coffee', spanish: 'un café', emoji: '☕'),
    BlankOption(english: 'water', spanish: 'agua', emoji: '💧'),
    BlankOption(english: 'a beer', spanish: 'una cerveza', emoji: '🍺'),
    BlankOption(english: 'a towel', spanish: 'una toalla', emoji: '🛁'),
    BlankOption(english: 'an umbrella', spanish: 'un paraguas', emoji: '☂️'),
    BlankOption(english: 'a charger', spanish: 'un cargador', emoji: '🔌'),
    BlankOption(english: 'sun cream', spanish: 'crema solar', emoji: '🧴'),
    BlankOption(english: 'a map', spanish: 'un mapa', emoji: '🗺️'),
    BlankOption(english: 'a taxi', spanish: 'un taxi', emoji: '🚕'),
  ],
  'place': const [
    BlankOption(english: 'the airport', spanish: 'el aeropuerto', emoji: '✈️'),
    BlankOption(english: 'the train station', spanish: 'la estación de tren', emoji: '🚉'),
    BlankOption(english: 'the bus station', spanish: 'la estación de autobuses', emoji: '🚌'),
    BlankOption(english: 'the ferry port', spanish: 'el puerto de ferris', emoji: '⛴️'),
    BlankOption(english: 'the beach', spanish: 'la playa', emoji: '🏖️'),
    BlankOption(english: 'the city centre', spanish: 'el centro de la ciudad', emoji: '🏙️'),
    BlankOption(english: 'my hotel', spanish: 'mi hotel', emoji: '🏨'),
    BlankOption(english: 'the pharmacy', spanish: 'la farmacia', emoji: '💊'),
    BlankOption(english: 'the hospital', spanish: 'el hospital', emoji: '🏥'),
    BlankOption(english: 'the toilet', spanish: 'el baño', emoji: '🚻'),
    BlankOption(english: 'the bank', spanish: 'el banco', emoji: '🏦'),
    BlankOption(english: 'the nearest ATM', spanish: 'el cajero automático más cercano', emoji: '🏧'),
    BlankOption(english: 'the supermarket', spanish: 'el supermercado', emoji: '🛒'),
    BlankOption(english: 'the shop', spanish: 'la tienda', emoji: '🏬'),
    BlankOption(english: 'the grocery shop', spanish: 'la tienda de comestibles', emoji: '🥬'),
    BlankOption(english: 'the police station', spanish: 'la comisaría', emoji: '🚓'),
  ],
  'food_drink': const [
    BlankOption(english: 'a coffee', spanish: 'un café', emoji: '☕'),
    BlankOption(english: 'a tea', spanish: 'un té', emoji: '🍵'),
    BlankOption(english: 'water', spanish: 'agua', emoji: '💧'),
    BlankOption(english: 'a beer', spanish: 'una cerveza', emoji: '🍺'),
    BlankOption(english: 'a glass of wine', spanish: 'una copa de vino', emoji: '🍷'),
    BlankOption(english: 'the local speciality', spanish: 'la especialidad local', emoji: '🍽️'),
    BlankOption(english: 'a dessert', spanish: 'un postre', emoji: '🍰'),
    BlankOption(english: 'the menu', spanish: 'el menú', emoji: '📋'),
  ],
  'transport': const [
    BlankOption(english: 'the bus', spanish: 'el autobús', emoji: '🚌'),
    BlankOption(english: 'the train', spanish: 'el tren', emoji: '🚆'),
    BlankOption(english: 'the ferry', spanish: 'el ferry', emoji: '⛴️'),
    BlankOption(english: 'the plane', spanish: 'el avión', emoji: '✈️'),
  ],
  'lost_item': const [
    BlankOption(english: 'passport', spanish: 'pasaporte', emoji: '🛂'),
    BlankOption(english: 'wallet', spanish: 'cartera', emoji: '👛'),
    BlankOption(english: 'phone', spanish: 'teléfono', emoji: '📱'),
    BlankOption(english: 'bag', spanish: 'bolso', emoji: '🎒'),
    BlankOption(english: 'key', spanish: 'llave', emoji: '🔑'),
    BlankOption(english: 'ticket', spanish: 'billete', emoji: '🎫'),
  ],
};

final List<PhraseCategory> phraseCategories = [
  PhraseCategory(
    id: 'basics',
    title: 'Basics & Politeness',
    emoji: '🙏',
    phrases: [
      const Phrase(id: 'please', english: 'Please', spanish: 'Por favor'),
      const Phrase(id: 'thank_you', english: 'Thank you', spanish: 'Gracias'),
      const Phrase(
        id: 'excuse_me',
        english: 'Excuse me',
        spanish: 'Perdone',
        note: 'Use "Disculpe" if asking to get past someone.',
      ),
      const Phrase(
        id: 'can_i_have',
        english: 'Can I have {item}, please?',
        spanish: '¿Me puede dar {item}, por favor?',
        blanks: [PhraseBlank.choice(key: 'item', optionListId: 'request_item')],
      ),
    ],
  ),
  PhraseCategory(
    id: 'meeting_people',
    title: 'Meeting People',
    emoji: '👋',
    phrases: [
      const Phrase(
        id: 'my_name_is',
        english: 'My name is {name}.',
        spanish: 'Me llamo {name}.',
        blanks: [PhraseBlank.freeText(key: 'name', freeTextHint: 'Your name')],
      ),
      const Phrase(id: 'how_are_you', english: 'How are you?', spanish: '¿Cómo está?'),
      const Phrase(
        id: 'do_you_speak',
        english: 'Do you speak {language}?',
        spanish: '¿Habla {language}?',
        blanks: [PhraseBlank.choice(key: 'language', optionListId: 'language')],
      ),
    ],
  ),
  PhraseCategory(
    id: 'if_stuck',
    title: 'If You Get Stuck',
    emoji: '🤔',
    phrases: const [
      Phrase(
        id: 'dont_speak_well',
        english: "I don't speak your language well",
        spanish: 'No hablo bien su idioma',
      ),
      Phrase(
        id: 'repeat_that',
        english: 'Can you please repeat that?',
        spanish: '¿Puede repetirlo, por favor?',
      ),
      Phrase(
        id: 'speak_slower',
        english: 'Can you speak slower?',
        spanish: '¿Puede hablar más despacio?',
      ),
      Phrase(id: 'dont_understand', english: "I don't understand", spanish: 'No entiendo'),
      Phrase(id: 'need_help', english: 'I need help', spanish: 'Necesito ayuda'),
    ],
  ),
  PhraseCategory(
    id: 'shopping',
    title: 'Shopping',
    emoji: '🛍️',
    phrases: [
      const Phrase(
        id: 'how_much_cost',
        english: 'How much does {item} cost?',
        spanish: '¿Cuánto cuesta {item}?',
        blanks: [PhraseBlank.choice(key: 'item', optionListId: 'priced_item')],
      ),
      const Phrase(
        id: 'pay_card_cash',
        english: 'Can I pay by card/cash?',
        spanish: '¿Puedo pagar con tarjeta/efectivo?',
      ),
      const Phrase(
        id: 'do_you_have',
        english: 'Do you have {item}?',
        spanish: '¿Tiene {item}?',
        blanks: [PhraseBlank.choice(key: 'item', optionListId: 'availability_item')],
      ),
      const Phrase(
        id: 'try_on',
        english: 'Can I try this on?',
        spanish: '¿Puedo probarme esto?',
      ),
      const Phrase(
        id: 'bigger_size',
        english: 'Do you have a bigger size?',
        spanish: '¿Tiene una talla más grande?',
      ),
      const Phrase(
        id: 'smaller_size',
        english: 'Do you have a smaller size?',
        spanish: '¿Tiene una talla más pequeña?',
      ),
      const Phrase(
        id: 'receipt_please',
        english: 'Can I have a receipt, please?',
        spanish: '¿Me puede dar un recibo, por favor?',
      ),
    ],
  ),
  PhraseCategory(
    id: 'directions',
    title: 'Directions',
    emoji: '🗺️',
    phrases: [
      const Phrase(
        id: 'how_get_to',
        english: 'How do I get to {place}, please?',
        spanish: '¿Cómo llego a {place}, por favor?',
        blanks: [PhraseBlank.choice(key: 'place', optionListId: 'place')],
      ),
      const Phrase(
        id: 'where_is',
        english: 'Where is {place}, please?',
        spanish: '¿Dónde está {place}, por favor?',
        blanks: [PhraseBlank.choice(key: 'place', optionListId: 'place')],
      ),
      const Phrase(
        id: 'where_find',
        english: 'Where can I find {item}?',
        spanish: '¿Dónde puedo encontrar {item}?',
        blanks: [PhraseBlank.choice(key: 'item', optionListId: 'findable_item')],
      ),
    ],
  ),
  PhraseCategory(
    id: 'eating_out',
    title: 'Eating Out',
    emoji: '🍽️',
    phrases: [
      const Phrase(id: 'menu_please', english: 'Menu, please', spanish: 'El menú, por favor'),
      const Phrase(
        id: 'i_would_like',
        english: 'I would like {food}',
        spanish: 'Quisiera {food}',
        blanks: [PhraseBlank.choice(key: 'food', optionListId: 'food_drink')],
      ),
      const Phrase(
        id: 'table_for_two',
        english: 'Table for two, please',
        spanish: 'Una mesa para dos, por favor',
      ),
      const Phrase(id: 'cheque_please', english: 'Cheque, please', spanish: 'La cuenta, por favor'),
      const Phrase(
        id: 'table_free',
        english: 'Is this table free?',
        spanish: '¿Está libre esta mesa?',
      ),
      const Phrase(
        id: 'what_recommend',
        english: 'What do you recommend?',
        spanish: '¿Qué me recomienda?',
      ),
      const Phrase(
        id: 'vegetarian_option',
        english: 'Do you have a vegetarian option?',
        spanish: '¿Tiene alguna opción vegetariana?',
      ),
      const Phrase(
        id: 'sparkling_water',
        english: 'Sparkling water, please',
        spanish: 'Agua con gas, por favor',
      ),
      const Phrase(
        id: 'still_water',
        english: 'Still water, please',
        spanish: 'Agua sin gas, por favor',
      ),
      const Phrase(
        id: 'wifi_password_please',
        english: 'The wifi password, please',
        spanish: 'La contraseña del wifi, por favor',
      ),
    ],
  ),
  PhraseCategory(
    id: 'getting_around',
    title: 'Getting Around',
    emoji: '🚌',
    phrases: [
      const Phrase(
        id: 'ticket_to',
        english: 'Can I have a ticket to {place}?',
        spanish: '¿Me puede dar un billete a {place}?',
        blanks: [
          PhraseBlank.choiceOrFreeText(
            key: 'place',
            optionListId: 'place',
            freeTextHint: 'Or type a destination, e.g. Barcelona',
          ),
        ],
      ),
      const Phrase(
        id: 'ticket_cost',
        english: 'How much for a ticket to {place}?',
        spanish: '¿Cuánto cuesta un billete a {place}?',
        blanks: [
          PhraseBlank.choiceOrFreeText(
            key: 'place',
            optionListId: 'place',
            freeTextHint: 'Or type a destination, e.g. Barcelona',
          ),
        ],
      ),
      const Phrase(
        id: 'where_get_transport',
        english: 'Where can I get {transport} to {place}?',
        spanish: '¿Dónde puedo coger {transport} a {place}?',
        blanks: [
          PhraseBlank.choice(key: 'transport', optionListId: 'transport'),
          PhraseBlank.choiceOrFreeText(
            key: 'place',
            optionListId: 'place',
            freeTextHint: 'Or type a destination, e.g. Barcelona',
          ),
        ],
      ),
      const Phrase(
        id: 'what_time_leave',
        english: 'What time does {transport} leave?',
        spanish: '¿A qué hora sale {transport}?',
        blanks: [PhraseBlank.choice(key: 'transport', optionListId: 'transport')],
      ),
    ],
  ),
  PhraseCategory(
    id: 'hotel_taxi',
    title: 'Hotel & Taxi',
    emoji: '🏨',
    phrases: const [
      Phrase(id: 'have_reservation', english: 'I have a reservation', spanish: 'Tengo una reserva'),
      Phrase(
        id: 'check_in_please',
        english: 'Can I check in, please?',
        spanish: '¿Puedo registrarme, por favor?',
      ),
      Phrase(
        id: 'rooms_available',
        english: 'Do you have any rooms available?',
        spanish: '¿Tiene habitaciones disponibles?',
      ),
      Phrase(
        id: 'breakfast_included',
        english: 'Is breakfast included?',
        spanish: '¿El desayuno está incluido?',
      ),
      Phrase(
        id: 'checkout_time',
        english: 'What time is check-out?',
        spanish: '¿A qué hora es la salida?',
      ),
      Phrase(
        id: 'order_taxi',
        english: 'Can you order me a taxi, please?',
        spanish: '¿Puede pedirme un taxi, por favor?',
      ),
    ],
  ),
  PhraseCategory(
    id: 'time_opening',
    title: 'Time & Opening Hours',
    emoji: '⏰',
    phrases: const [
      Phrase(
        id: 'what_time_is_it',
        english: 'What time is it, please?',
        spanish: '¿Qué hora es, por favor?',
      ),
      Phrase(
        id: 'what_time_open',
        english: 'What time does it open?',
        spanish: '¿A qué hora abre?',
      ),
      Phrase(
        id: 'what_time_close',
        english: 'What time does it close?',
        spanish: '¿A qué hora cierra?',
      ),
      Phrase(
        id: 'open_today',
        english: 'Is it open today?',
        spanish: '¿Está abierto hoy?',
      ),
    ],
  ),
  PhraseCategory(
    id: 'emergencies',
    title: 'Emergencies & Lost Items',
    emoji: '🚨',
    phrases: [
      const Phrase(
        id: 'lost_item',
        english: "I've lost my {lost_item}.",
        spanish: 'He perdido mi {lost_item}.',
        blanks: [PhraseBlank.choice(key: 'lost_item', optionListId: 'lost_item')],
      ),
      const Phrase(
        id: 'stolen_item',
        english: 'My {lost_item} was stolen.',
        spanish: 'Me robaron mi {lost_item}.',
        blanks: [PhraseBlank.choice(key: 'lost_item', optionListId: 'lost_item')],
      ),
      const Phrase(
        id: 'need_doctor',
        english: 'I need a doctor.',
        spanish: 'Necesito un médico.',
      ),
      const Phrase(
        id: 'call_police',
        english: 'Call the police, please.',
        spanish: 'Llame a la policía, por favor.',
      ),
      const Phrase(
        id: 'call_ambulance',
        english: 'Call an ambulance, please.',
        spanish: 'Llame a una ambulancia, por favor.',
      ),
      const Phrase(
        id: 'this_is_emergency',
        english: 'This is an emergency.',
        spanish: 'Esto es una emergencia.',
      ),
    ],
  ),
  PhraseCategory(
    id: 'small_talk',
    title: 'Small Talk',
    emoji: '💬',
    phrases: const [
      Phrase(
        id: 'where_from',
        english: 'Where are you from?',
        spanish: '¿De dónde es usted?',
      ),
      Phrase(id: 'on_holiday', english: "I'm on holiday.", spanish: 'Estoy de vacaciones.'),
      Phrase(id: 'nice_to_meet_you', english: 'Nice to meet you.', spanish: 'Mucho gusto.'),
      Phrase(
        id: 'have_good_day',
        english: 'Have a good day!',
        spanish: '¡Que tenga un buen día!',
      ),
      Phrase(id: 'see_you_later', english: 'See you later.', spanish: '¡Hasta luego!'),
      Phrase(
        id: 'hot_today',
        english: "It's very hot today.",
        spanish: 'Hace mucho calor hoy.',
      ),
      Phrase(id: 'its_raining', english: "It's raining.", spanish: 'Está lloviendo.'),
    ],
  ),
];
