import 'package:flutter/material.dart';

import '../../models/chapter.dart';
import '../../models/user_profile.dart';
import '../../theme/app_theme.dart';

/// NCERT Class 6 Geography — "The Earth: Our Habitat".
///
/// Chapters 1–6 of this book are mostly about the whole earth (the solar
/// system, the globe, motions, maps, domains and landforms). The app map is
/// INDIA-ONLY, so for each conceptual chapter a small illustrative India layer
/// has been made from REAL examples named in the book (e.g. the Tropic of
/// Cancer and the Standard Meridian 82°30'E, reference towns used to explain
/// maps, and Indian mountains/plateaus/plains). Chapter 7 — "Our Country –
/// India" — carries the rich India content (neighbours, states/UTs and the
/// physical divisions). Figures are taken from the book and are for learning.
class Class6Data {
  static final List<Chapter> chapters = [
    _ch1,
    _ch2,
    _ch3,
    _ch4,
    _ch5,
    _ch6,
    _ch7,
  ];

  // ----------------------------------------------------------------------
  // Chapter 1 — The Earth in the Solar System
  // ----------------------------------------------------------------------
  static final _ch1 = Chapter(
    number: 1,
    title: 'The Earth in the Solar System',
    summary:
        'The sun, eight planets, satellites, asteroids and meteoroids make up '
        'the solar system. The earth is the third planet from the sun and the '
        'only one known to support life — it is called the "blue planet". '
        'Ancient India studied the sky too: Aryabhatta said the moon and '
        'planets shine by reflected sunlight.',
    layers: [
      ThematicLayer(
        id: 'sky_watchers',
        keyPoints: const [
          KeyPoint('The earth is a planet — it gets all its heat and light '
              'from the sun, our nearest star.'),
          KeyPoint('Astronomers study the sky. Aryabhatta, a famous astronomer '
              'of ancient India, said the moon and planets shine by reflected '
              'sunlight.', minLevel: ContentLevel.core),
          KeyPoint('India launches its own human-made satellites such as '
              'INSAT, IRS and EDUSAT to study space and help communication.',
              minLevel: ContentLevel.advanced),
        ],
        title: 'Studying the Sky from India',
        description:
            'The book shows that India has a long history of watching the '
            'sky. These markers point to places linked to Indian astronomy '
            'and space study mentioned around this chapter.',
        type: LayerType.markers,
        markers: [
          MapMarker('Aryabhatta\'s land', 25.61, 85.14,
              note: 'Aryabhatta, ancient Indian astronomer, is linked to '
                  'Pataliputra (near modern Patna)'),
          MapMarker('ISRO – Bengaluru', 12.97, 77.59,
              note: 'India builds satellites like INSAT and IRS'),
          MapMarker('Sriharikota', 13.73, 80.23,
              note: 'India\'s rockets carry satellites into orbit from here'),
        ],
      ),
    ],
  );

  // ----------------------------------------------------------------------
  // Chapter 2 — Globe: Latitudes and Longitudes
  // ----------------------------------------------------------------------
  static final _ch2 = Chapter(
    number: 2,
    title: 'Globe: Latitudes and Longitudes',
    summary:
        'A globe is a true model of the earth. Latitudes are parallel circles '
        'measured from the equator (0°); the Tropic of Cancer is at 23½°N. '
        'Longitudes (meridians) are measured from the Prime Meridian (0°). '
        'India uses the longitude 82½°E (82°30\'E) as its Standard Meridian, '
        'and Indian Standard Time is 5 hours 30 minutes ahead of GMT.',
    layers: [
      ThematicLayer(
        id: 'tropic_of_cancer_c6',
        keyPoints: const [
          KeyPoint('The Tropic of Cancer is the line at 23½°N. It passes '
              'almost halfway through India.'),
          KeyPoint('Places on the same latitude are equally far from the '
              'equator — Chandrapur in Maharashtra lies near 20°N.',
              minLevel: ContentLevel.core),
          KeyPoint('The book notes that Dhubri in Assam is at about 26°N '
              'latitude and 90°E longitude.', minLevel: ContentLevel.advanced),
        ],
        title: 'Tropic of Cancer in India',
        description:
            'The Tropic of Cancer (23½°N) passes almost halfway through '
            'India. These are the states it crosses, from west to east.',
        type: LayerType.highlight,
        highlightColor: Color(0xFFE15759),
        highlightLabel: 'Tropic of Cancer passes through',
        highlightStates: {
          'Gujarat',
          'Rajasthan',
          'Madhya Pradesh',
          'Chhattisgarh',
          'Jharkhand',
          'West Bengal',
          'Tripura',
          'Mizoram',
        },
        stateFacts: {
          'West Bengal':
              'Dhubri in neighbouring Assam (about 26°N, 90°E) is the book\'s '
              'example for finding a place on the grid.',
        },
      ),
      ThematicLayer(
        id: 'standard_meridian_c6',
        keyPoints: const [
          KeyPoint('India is a wide country, so it uses one clock time for '
              'everyone — the Indian Standard Time (IST).'),
          KeyPoint('The Standard Meridian of India is the longitude 82°30\'E '
              '(82½°E); its local time is used for the whole country.',
              minLevel: ContentLevel.core),
          KeyPoint('The sun rises about two hours earlier in the east '
              '(Arunachal Pradesh) than in the west (Gujarat).',
              minLevel: ContentLevel.advanced),
        ],
        title: 'Standard Meridian & Time',
        description:
            'India\'s Standard Meridian (82°30\'E) sets the clock for the '
            'whole country. These markers show the east–west spread that makes '
            'one standard time necessary.',
        type: LayerType.markers,
        markers: [
          MapMarker('Standard Meridian 82½°E', 25.15, 82.50,
              note: 'Longitude 82°30\'E sets Indian Standard Time'),
          MapMarker('Dwarka', 22.24, 68.97,
              note: 'Gujarat — far west; the sun rises here last'),
          MapMarker('Dibrugarh', 27.47, 94.91,
              note: 'Assam — far east; about 1 hr 45 min ahead of Dwarka in '
                  'local time'),
          MapMarker('Bhopal', 23.26, 77.40,
              note: 'Near the Tropic of Cancer; the book\'s example town'),
        ],
      ),
    ],
  );

  // ----------------------------------------------------------------------
  // Chapter 3 — Motions of the Earth
  // ----------------------------------------------------------------------
  static final _ch3 = Chapter(
    number: 3,
    title: 'Motions of the Earth',
    summary:
        'The earth has two motions. Rotation on its axis (about 24 hours) '
        'causes day and night. Revolution around the sun (365¼ days) causes '
        'the seasons. The axis stays tilted at 66½° to the orbital plane. On '
        '21st June the sun\'s rays fall directly on the Tropic of Cancer, '
        'which passes through India.',
    layers: [
      ThematicLayer(
        id: 'summer_solstice_c6',
        keyPoints: const [
          KeyPoint('Day and night happen because the earth rotates; seasons '
              'change because it revolves around the sun.'),
          KeyPoint('On 21st June (Summer Solstice) the sun\'s rays fall '
              'straight on the Tropic of Cancer — the line that crosses India.',
              minLevel: ContentLevel.core),
          KeyPoint('On that day these states get the most direct midday sun '
              'and have the longest day of the year.',
              minLevel: ContentLevel.advanced),
        ],
        title: 'Direct Sun on 21st June',
        description:
            'On the Summer Solstice (21st June) the midday sun is overhead at '
            'the Tropic of Cancer. These are the Indian states the Tropic '
            'crosses, where the sun is most directly overhead that day.',
        type: LayerType.highlight,
        highlightColor: Color(0xFFF28E2B),
        highlightLabel: 'Tropic of Cancer — direct June sun',
        highlightStates: {
          'Gujarat',
          'Rajasthan',
          'Madhya Pradesh',
          'Chhattisgarh',
          'Jharkhand',
          'West Bengal',
          'Tripura',
          'Mizoram',
        },
        stateFacts: {
          'Madhya Pradesh':
              'The Tropic of Cancer runs through the middle of the state, so '
              'the midday sun is overhead here on 21st June.',
        },
      ),
    ],
  );

  // ----------------------------------------------------------------------
  // Chapter 4 — Maps
  // ----------------------------------------------------------------------
  static final _ch4 = Chapter(
    number: 4,
    title: 'Maps',
    summary:
        'A map is a drawing of the earth, or a part of it, on a flat surface '
        'to a scale. The three components of a map are distance (scale), '
        'direction (the north line and compass) and symbols. Colours are used '
        'too: blue for water, brown for mountains, yellow for plateaus and '
        'green for plains.',
    layers: [
      ThematicLayer(
        id: 'map_colours_c6',
        keyPoints: const [
          KeyPoint('Maps use colours so we can read them quickly: green for '
              'plains, yellow for plateaus and brown for mountains.'),
          KeyPoint('We can colour Indian states by their land type — plains, '
              'plateau or mountains — just like a physical map.',
              minLevel: ContentLevel.core),
          KeyPoint('Blue is used for water bodies, like the seas around India '
              'and its rivers.', minLevel: ContentLevel.advanced),
        ],
        title: 'Map Colours by Land Type',
        description:
            'A simple physical-style map of India using the book\'s map '
            'colours: green for plains, yellow for plateaus and brown for '
            'mountains.',
        type: LayerType.choropleth,
        legend: [
          LegendItem('Green – Plains', Color(0xFF59A14F)),
          LegendItem('Yellow – Plateaus', Color(0xFFEDC948)),
          LegendItem('Brown – Mountains', Color(0xFF9C755F)),
        ],
        stateCategories: {
          'Punjab': 'Green – Plains',
          'Haryana': 'Green – Plains',
          'Delhi': 'Green – Plains',
          'Chandigarh': 'Green – Plains',
          'Uttar Pradesh': 'Green – Plains',
          'Bihar': 'Green – Plains',
          'West Bengal': 'Green – Plains',
          'Assam': 'Green – Plains',
          'Madhya Pradesh': 'Yellow – Plateaus',
          'Chhattisgarh': 'Yellow – Plateaus',
          'Jharkhand': 'Yellow – Plateaus',
          'Maharashtra': 'Yellow – Plateaus',
          'Karnataka': 'Yellow – Plateaus',
          'Andhra Pradesh': 'Yellow – Plateaus',
          'Odisha': 'Yellow – Plateaus',
          'Jammu & Kashmir': 'Brown – Mountains',
          'Himachal Pradesh': 'Brown – Mountains',
          'Uttarakhand': 'Brown – Mountains',
          'Sikkim': 'Brown – Mountains',
          'Arunachal Pradesh': 'Brown – Mountains',
          'Nagaland': 'Brown – Mountains',
          'Manipur': 'Brown – Mountains',
          'Mizoram': 'Brown – Mountains',
          'Meghalaya': 'Brown – Mountains',
          'Tripura': 'Brown – Mountains',
        },
      ),
      ThematicLayer(
        id: 'reference_cities_c6',
        keyPoints: const [
          KeyPoint('A map needs direction. The north line and a compass help '
              'us find north, south, east and west.'),
          KeyPoint('Knowing one place, we can say where another lies — for '
              'example Delhi is north of Mumbai.', minLevel: ContentLevel.core),
          KeyPoint('Cardinal directions are N, S, E, W; in between are NE, SE, '
              'SW and NW.', minLevel: ContentLevel.advanced),
        ],
        title: 'Directions: Reference Cities',
        description:
            'Markers on a few well-known Indian cities to practise reading '
            'direction on a map — north, south, east and west.',
        type: LayerType.markers,
        markers: [
          MapMarker('Delhi', 28.61, 77.21, note: 'In the north of India'),
          MapMarker('Mumbai', 19.08, 72.88, note: 'On the western coast'),
          MapMarker('Kolkata', 22.57, 88.36, note: 'In the east'),
          MapMarker('Chennai', 13.08, 80.27, note: 'In the south, on the east '
              'coast'),
        ],
      ),
    ],
  );

  // ----------------------------------------------------------------------
  // Chapter 5 — Major Domains of the Earth
  // ----------------------------------------------------------------------
  static final _ch5 = Chapter(
    number: 5,
    title: 'Major Domains of the Earth',
    summary:
        'The earth has four domains: the lithosphere (land), the hydrosphere '
        '(water), the atmosphere (air) and the biosphere (life). The Indian '
        'Ocean is the only ocean named after a country. India is bound by the '
        'Arabian Sea, the Bay of Bengal and the Indian Ocean, and parts of '
        'the Andaman & Nicobar Islands were affected by the 2004 tsunami.',
    layers: [
      ThematicLayer(
        id: 'india_water_bodies_c6',
        keyPoints: const [
          KeyPoint('The hydrosphere is all the earth\'s water. India is '
              'touched by three water bodies.'),
          KeyPoint('The Arabian Sea is to the west, the Bay of Bengal to the '
              'east, and the Indian Ocean to the south.',
              minLevel: ContentLevel.core),
          KeyPoint('The Indian Ocean is the only ocean named after a country.',
              minLevel: ContentLevel.advanced),
        ],
        title: 'Coastal & Island States',
        description:
            'The hydrosphere meets India along its coasts. These states and '
            'island groups touch the Arabian Sea, the Bay of Bengal or the '
            'Indian Ocean.',
        type: LayerType.highlight,
        highlightColor: Color(0xFF4E79A7),
        highlightLabel: 'Touches the sea (coast or islands)',
        highlightStates: {
          'Gujarat',
          'Maharashtra',
          'Goa',
          'Karnataka',
          'Kerala',
          'Tamil Nadu',
          'Andhra Pradesh',
          'Odisha',
          'West Bengal',
          'Puducherry',
          'Daman & Diu',
          'Andaman & Nicobar',
          'Lakshadweep',
        },
        stateFacts: {
          'Andaman & Nicobar':
              'Parts of these islands were submerged when the tsunami struck '
              'the Indian coast in 2004.',
          'Kerala':
              'The Lakshadweep coral islands lie in the Arabian Sea off the '
              'Kerala coast.',
        },
      ),
      ThematicLayer(
        id: 'biosphere_markers_c6',
        keyPoints: const [
          KeyPoint('The biosphere is the narrow zone where land, water and '
              'air meet and life exists.'),
          KeyPoint('Even far-off Antarctica matters to India — it has research '
              'stations there named Maitri and Dakshin Gangotri.',
              minLevel: ContentLevel.core),
          KeyPoint('Mount Everest, the highest peak, was first climbed in 1953 '
              'by Edmund Hillary and Tenzing Norgay Sherpa (of India).',
              minLevel: ContentLevel.advanced),
        ],
        title: 'Land, Water & Life in India',
        description:
            'Markers showing where the earth\'s domains meet around India — '
            'the seas, the islands hit by the 2004 tsunami and a high '
            'Himalayan peak.',
        type: LayerType.markers,
        markers: [
          MapMarker('Bay of Bengal coast', 13.08, 80.27,
              note: 'Hydrosphere — east coast at Chennai'),
          MapMarker('Arabian Sea coast', 19.08, 72.88,
              note: 'Hydrosphere — west coast at Mumbai'),
          MapMarker('Andaman & Nicobar', 11.67, 92.74,
              note: 'Parts were submerged in the 2004 tsunami'),
          MapMarker('Kanchenjunga', 27.70, 88.15,
              note: 'Lithosphere — a high Himalayan peak in Sikkim'),
        ],
      ),
    ],
  );

  // ----------------------------------------------------------------------
  // Chapter 6 — Major Landforms of the Earth
  // ----------------------------------------------------------------------
  static final _ch6 = Chapter(
    number: 6,
    title: 'Major Landforms of the Earth',
    summary:
        'The three major landforms are mountains, plateaus and plains. The '
        'book gives Indian examples: the Himalayas are young fold mountains '
        'and the Aravali is one of the oldest fold ranges; the Deccan is one '
        'of the oldest plateaus and the Chhotanagpur plateau is rich in iron, '
        'coal and manganese; the Indo-Gangetic plains are very densely '
        'populated.',
    layers: [
      ThematicLayer(
        id: 'landform_types_c6',
        keyPoints: const [
          KeyPoint('Land is grouped into three main shapes: mountains, '
              'plateaus and plains.'),
          KeyPoint('Plains, like the Indo-Gangetic plains, are flat and '
              'fertile, so many people live there.', minLevel: ContentLevel.core),
          KeyPoint('Plateaus, like the Chhotanagpur plateau, are rich in '
              'minerals such as iron, coal and manganese.',
              minLevel: ContentLevel.advanced),
        ],
        title: 'Mountains, Plateaus & Plains',
        description:
            'Indian states grouped by their main landform, using the book\'s '
            'examples: Himalayan mountains, the Peninsular/Deccan plateaus and '
            'the Northern (Indo-Gangetic) plains.',
        type: LayerType.choropleth,
        legend: [
          LegendItem('Mountains', AppTheme.categorical[7]),
          LegendItem('Plateaus', AppTheme.categorical[6]),
          LegendItem('Plains', AppTheme.categorical[2]),
        ],
        stateCategories: {
          'Jammu & Kashmir': 'Mountains',
          'Himachal Pradesh': 'Mountains',
          'Uttarakhand': 'Mountains',
          'Sikkim': 'Mountains',
          'Arunachal Pradesh': 'Mountains',
          'Nagaland': 'Mountains',
          'Manipur': 'Mountains',
          'Mizoram': 'Mountains',
          'Meghalaya': 'Mountains',
          'Tripura': 'Mountains',
          'Punjab': 'Plains',
          'Haryana': 'Plains',
          'Delhi': 'Plains',
          'Chandigarh': 'Plains',
          'Uttar Pradesh': 'Plains',
          'Bihar': 'Plains',
          'West Bengal': 'Plains',
          'Assam': 'Plains',
          'Madhya Pradesh': 'Plateaus',
          'Chhattisgarh': 'Plateaus',
          'Jharkhand': 'Plateaus',
          'Maharashtra': 'Plateaus',
          'Karnataka': 'Plateaus',
          'Andhra Pradesh': 'Plateaus',
          'Odisha': 'Plateaus',
          'Goa': 'Plateaus',
          'Rajasthan': 'Plateaus',
          'Gujarat': 'Plains',
          'Kerala': 'Plains',
          'Tamil Nadu': 'Plains',
        },
        stateFacts: {
          'Jharkhand':
              'The Chhotanagpur plateau here has huge reserves of iron, coal '
              'and manganese.',
          'Bihar':
              'Part of the Indo-Gangetic plains — flat, fertile and densely '
              'populated.',
        },
      ),
      ThematicLayer(
        id: 'landform_examples_c6',
        keyPoints: const [
          KeyPoint('The Himalayas are young fold mountains; the Aravali is '
              'one of the oldest fold ranges in the world.'),
          KeyPoint('The Jog falls in Karnataka and Hundru falls (river '
              'Subarnarekha) on the Chhotanagpur plateau drop from a height.',
              minLevel: ContentLevel.core),
          KeyPoint('Lava plateaus have rich black soil that is fertile and '
              'good for farming.', minLevel: ContentLevel.advanced),
        ],
        title: 'Famous Indian Landforms',
        description:
            'Markers on real Indian landform examples named in the book — '
            'mountain ranges, plateaus and waterfalls.',
        type: LayerType.markers,
        markers: [
          MapMarker('Himalayas (Himadri)', 30.73, 79.07,
              note: 'Young fold mountains; the world\'s highest peaks'),
          MapMarker('Aravali Range', 25.30, 73.50,
              note: 'One of the oldest fold mountain systems in the world'),
          MapMarker('Deccan Plateau', 17.00, 77.00,
              note: 'One of the oldest plateaus in India'),
          MapMarker('Chhotanagpur Plateau', 23.40, 85.30,
              note: 'Rich in iron, coal and manganese'),
          MapMarker('Jog Falls', 14.23, 74.81,
              note: 'Waterfall on a plateau in Karnataka'),
          MapMarker('Indo-Gangetic Plains', 26.85, 80.95,
              note: 'Flat, fertile and densely populated'),
        ],
      ),
    ],
  );

  // ----------------------------------------------------------------------
  // Chapter 7 — Our Country – India
  // ----------------------------------------------------------------------
  static final _ch7 = Chapter(
    number: 7,
    title: 'Our Country – India',
    summary:
        'India\'s mainland extends between 8°4\'N and 37°6\'N latitude and '
        '68°7\'E and 97°25\'E longitude. It shares land boundaries with seven '
        'countries and has the island neighbours Sri Lanka and the Maldives '
        'across the sea. Its physical divisions are the Himalayas, the '
        'Northern Plains, the Great Indian Desert, the Peninsular Plateau, '
        'the Coastal Plains and the Islands.',
    layers: [
      ThematicLayer(
        id: 'physical_divisions_c6',
        keyPoints: const [
          KeyPoint('India has six physical divisions: the Himalayas, the '
              'Northern Plains, the Great Indian Desert, the Peninsular '
              'Plateau, the Coastal Plains and the Islands.'),
          KeyPoint('The Northern Plains are made by the Indus, Ganga and '
              'Brahmaputra; their fertile land holds many people.',
              minLevel: ContentLevel.core),
          KeyPoint('The Western Ghats are almost continuous, while the Eastern '
              'Ghats are broken and uneven.', minLevel: ContentLevel.advanced),
        ],
        title: 'Physical Divisions of India',
        description:
            'India\'s six physical divisions from the book, with each state '
            'grouped by the division that fits it best.',
        type: LayerType.choropleth,
        legend: [
          LegendItem('Himalayas', AppTheme.categorical[0]),
          LegendItem('Northern Plains', AppTheme.categorical[2]),
          LegendItem('Great Indian Desert', AppTheme.categorical[6]),
          LegendItem('Peninsular Plateau', AppTheme.categorical[7]),
          LegendItem('Coastal Plains', AppTheme.categorical[5]),
          LegendItem('Islands', AppTheme.categorical[3]),
        ],
        stateCategories: {
          'Jammu & Kashmir': 'Himalayas',
          'Himachal Pradesh': 'Himalayas',
          'Uttarakhand': 'Himalayas',
          'Sikkim': 'Himalayas',
          'Arunachal Pradesh': 'Himalayas',
          'Nagaland': 'Himalayas',
          'Manipur': 'Himalayas',
          'Mizoram': 'Himalayas',
          'Meghalaya': 'Himalayas',
          'Tripura': 'Himalayas',
          'Assam': 'Northern Plains',
          'Punjab': 'Northern Plains',
          'Haryana': 'Northern Plains',
          'Delhi': 'Northern Plains',
          'Chandigarh': 'Northern Plains',
          'Uttar Pradesh': 'Northern Plains',
          'Bihar': 'Northern Plains',
          'West Bengal': 'Northern Plains',
          'Rajasthan': 'Great Indian Desert',
          'Madhya Pradesh': 'Peninsular Plateau',
          'Chhattisgarh': 'Peninsular Plateau',
          'Jharkhand': 'Peninsular Plateau',
          'Maharashtra': 'Peninsular Plateau',
          'Karnataka': 'Peninsular Plateau',
          'Andhra Pradesh': 'Peninsular Plateau',
          'Odisha': 'Peninsular Plateau',
          'Gujarat': 'Coastal Plains',
          'Goa': 'Coastal Plains',
          'Kerala': 'Coastal Plains',
          'Tamil Nadu': 'Coastal Plains',
          'Puducherry': 'Coastal Plains',
          'Daman & Diu': 'Coastal Plains',
          'Dadra & Nagar Haveli': 'Coastal Plains',
          'Andaman & Nicobar': 'Islands',
          'Lakshadweep': 'Islands',
        },
        stateFacts: {
          'Rajasthan':
              'The Great Indian Desert — a dry, hot and sandy stretch with '
              'very little vegetation.',
          'Lakshadweep':
              'Coral islands in the Arabian Sea, off the coast of Kerala.',
          'Andaman & Nicobar':
              'Islands in the Bay of Bengal, to the south-east of the '
              'mainland.',
        },
      ),
      ThematicLayer(
        id: 'border_states_c6',
        keyPoints: const [
          KeyPoint('Seven countries share land boundaries with India.'),
          KeyPoint('These neighbours are Pakistan, Afghanistan, China, Nepal, '
              'Bhutan, Myanmar and Bangladesh.', minLevel: ContentLevel.core),
          KeyPoint('Across the sea to the south are the island neighbours Sri '
              'Lanka and the Maldives; the Palk Strait lies between India and '
              'Sri Lanka.', minLevel: ContentLevel.advanced),
        ],
        title: 'States on the Border',
        description:
            'India shares land boundaries with seven countries. These are the '
            'Indian states that lie along an international land border.',
        type: LayerType.highlight,
        highlightColor: Color(0xFF59A14F),
        highlightLabel: 'Has an international land border',
        highlightStates: {
          'Jammu & Kashmir',
          'Punjab',
          'Rajasthan',
          'Gujarat',
          'Himachal Pradesh',
          'Uttarakhand',
          'Uttar Pradesh',
          'Bihar',
          'West Bengal',
          'Sikkim',
          'Assam',
          'Arunachal Pradesh',
          'Nagaland',
          'Manipur',
          'Mizoram',
          'Tripura',
          'Meghalaya',
        },
        stateFacts: {
          'Sikkim': 'Borders China, Nepal and Bhutan in the eastern '
              'Himalayas.',
          'Tamil Nadu':
              'Faces the island neighbour Sri Lanka across the Palk Strait '
              '(not a land border).',
        },
      ),
      ThematicLayer(
        id: 'biggest_smallest_state_c6',
        keyPoints: const [
          KeyPoint('India is divided into states and union territories for '
              'administration. Delhi is the national capital.'),
          KeyPoint('Rajasthan is the largest state by area and Goa is the '
              'smallest.', minLevel: ContentLevel.core),
          KeyPoint('States were formed mainly on the basis of language; '
              'Telangana (formed 2014) is shown here within Andhra Pradesh.',
              minLevel: ContentLevel.advanced),
        ],
        title: 'Largest & Smallest States',
        description:
            'The book notes that Rajasthan is the largest state by area and '
            'Goa is the smallest. Both are highlighted here.',
        type: LayerType.highlight,
        highlightColor: Color(0xFFB07AA1),
        highlightLabel: 'Largest / smallest state by area',
        highlightStates: {
          'Rajasthan',
          'Goa',
        },
        stateFacts: {
          'Rajasthan': 'Largest state in India by area.',
          'Goa': 'Smallest state in India by area.',
        },
      ),
      ThematicLayer(
        id: 'reference_points_c6',
        keyPoints: const [
          KeyPoint('India\'s mainland stretches about 3,200 km from Kashmir '
              'in the north to Kanyakumari in the south.'),
          KeyPoint('It stretches about 2,900 km from Arunachal Pradesh in the '
              'east to Kuchchh in the west.', minLevel: ContentLevel.core),
          KeyPoint('The Ganga and the Brahmaputra together form the '
              'Sundarbans delta, the world\'s largest delta.',
              minLevel: ContentLevel.advanced),
        ],
        title: 'India\'s Reference Points',
        description:
            'Markers on the corners and key places of India named in the '
            'chapter — its northern, southern, eastern and western edges.',
        type: LayerType.markers,
        markers: [
          MapMarker('Kanyakumari', 8.08, 77.54,
              note: 'Southern tip of the Indian mainland'),
          MapMarker('Kuchchh', 23.73, 69.86,
              note: 'Western edge; the east–west extent reaches here'),
          MapMarker('Arunachal Pradesh (east)', 27.10, 95.30,
              note: 'Eastern edge; the sun rises here first'),
          MapMarker('Sundarbans Delta', 21.95, 88.90,
              note: 'World\'s largest delta — Ganga and Brahmaputra'),
          MapMarker('Lakshadweep', 10.57, 72.64,
              note: 'Coral islands in the Arabian Sea'),
          MapMarker('Port Blair', 11.62, 92.73,
              note: 'Andaman & Nicobar Islands in the Bay of Bengal'),
        ],
      ),
    ],
  );
}
