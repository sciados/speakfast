import '../models/phrase.dart';

/// Substitution word lists shared across phrase templates, keyed by id.
///
/// Each [BlankOption]'s Spanish text already includes the correct
/// article/preposition, so templates can insert it directly.
final Map<String, List<BlankOption>> blankOptionLists = {
  'language': const [
    BlankOption(english: 'English', spanish: 'inglés'),
    BlankOption(english: 'French', spanish: 'francés'),
    BlankOption(english: 'German', spanish: 'alemán'),
    BlankOption(english: 'Italian', spanish: 'italiano'),
    BlankOption(english: 'Portuguese', spanish: 'portugués'),
  ],
  'request_item': const [
    BlankOption(english: 'a coffee', spanish: 'un café'),
    BlankOption(english: 'water', spanish: 'agua'),
    BlankOption(english: 'a beer', spanish: 'una cerveza'),
    BlankOption(english: 'the wifi password', spanish: 'la contraseña del wifi'),
    BlankOption(english: 'a room', spanish: 'una habitación'),
    BlankOption(english: 'a towel', spanish: 'una toalla'),
    BlankOption(english: 'an umbrella', spanish: 'un paraguas'),
    BlankOption(english: 'a charger', spanish: 'un cargador'),
    BlankOption(english: 'sun cream', spanish: 'crema solar'),
    BlankOption(english: 'a map', spanish: 'un mapa'),
    BlankOption(english: 'a taxi', spanish: 'un taxi'),
    BlankOption(english: 'the bill', spanish: 'la cuenta'),
  ],
  'place': const [
    BlankOption(english: 'the airport', spanish: 'el aeropuerto'),
    BlankOption(english: 'the train station', spanish: 'la estación de tren'),
    BlankOption(english: 'the bus station', spanish: 'la estación de autobuses'),
    BlankOption(english: 'the ferry port', spanish: 'el puerto de ferris'),
    BlankOption(english: 'the beach', spanish: 'la playa'),
    BlankOption(english: 'the city centre', spanish: 'el centro de la ciudad'),
    BlankOption(english: 'my hotel', spanish: 'mi hotel'),
    BlankOption(english: 'the pharmacy', spanish: 'la farmacia'),
    BlankOption(english: 'the hospital', spanish: 'el hospital'),
    BlankOption(english: 'the toilet', spanish: 'el baño'),
    BlankOption(english: 'the bank', spanish: 'el banco'),
    BlankOption(english: 'the nearest ATM', spanish: 'el cajero automático más cercano'),
    BlankOption(english: 'the supermarket', spanish: 'el supermercado'),
    BlankOption(english: 'the police station', spanish: 'la comisaría'),
  ],
  'food_drink': const [
    BlankOption(english: 'a coffee', spanish: 'un café'),
    BlankOption(english: 'a tea', spanish: 'un té'),
    BlankOption(english: 'water', spanish: 'agua'),
    BlankOption(english: 'a beer', spanish: 'una cerveza'),
    BlankOption(english: 'a glass of wine', spanish: 'una copa de vino'),
    BlankOption(english: 'the local speciality', spanish: 'la especialidad local'),
    BlankOption(english: 'a dessert', spanish: 'un postre'),
    BlankOption(english: 'the menu', spanish: 'el menú'),
  ],
  'transport': const [
    BlankOption(english: 'the bus', spanish: 'el autobús'),
    BlankOption(english: 'the train', spanish: 'el tren'),
    BlankOption(english: 'the ferry', spanish: 'el ferry'),
    BlankOption(english: 'the plane', spanish: 'el avión'),
  ],
};

final List<PhraseCategory> phraseCategories = [
  PhraseCategory(
    id: 'basics',
    title: 'Basics & Politeness',
    emoji: '🙏',
    phrases: const [
      Phrase(id: 'please', english: 'Please', spanish: 'Por favor'),
      Phrase(id: 'thank_you', english: 'Thank you', spanish: 'Gracias'),
      Phrase(
        id: 'excuse_me',
        english: 'Excuse me',
        spanish: 'Perdone',
        note: 'Use "Disculpe" if asking to get past someone.',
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
    id: 'asking_for_things',
    title: 'Asking For Things',
    emoji: '🙌',
    phrases: [
      const Phrase(
        id: 'can_i_have',
        english: 'Can I have {item}, please?',
        spanish: '¿Me puede dar {item}, por favor?',
        blanks: [PhraseBlank.choice(key: 'item', optionListId: 'request_item')],
      ),
      const Phrase(
        id: 'how_much_cost',
        english: 'How much does {item} cost?',
        spanish: '¿Cuánto cuesta {item}?',
        blanks: [PhraseBlank.choice(key: 'item', optionListId: 'request_item')],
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
        blanks: [PhraseBlank.choice(key: 'item', optionListId: 'request_item')],
      ),
      const Phrase(
        id: 'where_find',
        english: 'Where can I find {item}?',
        spanish: '¿Dónde puedo encontrar {item}?',
        blanks: [PhraseBlank.choice(key: 'item', optionListId: 'request_item')],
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
        blanks: [PhraseBlank.choice(key: 'place', optionListId: 'place')],
      ),
      const Phrase(
        id: 'ticket_cost',
        english: 'How much for a ticket to {place}?',
        spanish: '¿Cuánto cuesta un billete a {place}?',
        blanks: [PhraseBlank.choice(key: 'place', optionListId: 'place')],
      ),
      const Phrase(
        id: 'where_get_transport',
        english: 'Where can I get {transport} to {place}?',
        spanish: '¿Dónde puedo coger {transport} a {place}?',
        blanks: [
          PhraseBlank.choice(key: 'transport', optionListId: 'transport'),
          PhraseBlank.choice(key: 'place', optionListId: 'place'),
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
        id: 'order_taxi',
        english: 'Can you order me a taxi, please?',
        spanish: '¿Puede pedirme un taxi, por favor?',
      ),
    ],
  ),
];
