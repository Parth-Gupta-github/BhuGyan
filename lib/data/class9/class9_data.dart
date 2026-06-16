import 'package:flutter/material.dart';

import '../../models/chapter.dart';
import '../../models/user_profile.dart';
import '../../theme/app_theme.dart';

/// NCERT Class 9 Geography — "Contemporary India I".
///
/// Data here is SIMPLIFIED for educational mapping: where the textbook describes
/// a feature spanning many states (a physiographic division, a river basin, a
/// rainfall band), the dominant or textbook-notable assignment is used. Figures
/// are taken from the book and are meant for learning, not statistics. Replace
/// or extend any list freely — the UI rebuilds automatically.
class Class9Data {
  static final List<Chapter> chapters = [
    _ch1,
    _ch2,
    _ch3,
    _ch4,
    _ch5,
    _ch6,
  ];

  // ----------------------------------------------------------------------
  // Chapter 1 — India: Size and Location
  // ----------------------------------------------------------------------
  static final _ch1 = Chapter(
    number: 1,
    title: 'India – Size and Location',
    summary:
        'India\'s mainland extends between 8°4\'N and 37°6\'N and 68°7\'E and '
        '97°25\'E. The Tropic of Cancer (23°30\'N) divides the country into '
        'almost two equal halves. India is the seventh largest country, with a '
        'land boundary of about 15,200 km and a coastline of 7,516.6 km.',
    layers: [
      ThematicLayer(
        id: 'tropic_of_cancer',
        keyPoints: const [
          KeyPoint('The Tropic of Cancer (23°30\'N) cuts India into almost '
              'two equal halves.'),
          KeyPoint('It passes through eight states from the Rann of Kuchchh '
              '(Gujarat) in the west to Mizoram in the east.'),
          KeyPoint('Almost half of India lies south of the Tropic in the '
              'tropics; the north lies in the sub-tropics.',
              minLevel: ContentLevel.core),
          KeyPoint('Exam note: the Tropic does NOT pass through Odisha — a '
              'common trick question.', minLevel: ContentLevel.advanced),
        ],
        title: 'Tropic of Cancer States',
        description:
            'The Tropic of Cancer passes through the middle of the country '
            'from the Rann of Kuchchh in the west to Mizoram in the east, '
            'crossing eight states.',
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
          'Gujarat': 'Western end of the Tropic of Cancer, near the Rann of '
              'Kuchchh.',
          'Mizoram': 'Eastern end where the Tropic of Cancer leaves India.',
        },
      ),
      ThematicLayer(
        id: 'border_states',
        keyPoints: const [
          KeyPoint('India shares land boundaries with Pakistan, Afghanistan, '
              'China, Nepal, Bhutan, Myanmar and Bangladesh.'),
          KeyPoint('Uttarakhand, Uttar Pradesh, Bihar, West Bengal and Sikkim '
              'have a common frontier with Nepal.', minLevel: ContentLevel.core),
          KeyPoint('Sri Lanka and the Maldives are India\'s island neighbours '
              'across the sea.', minLevel: ContentLevel.advanced),
        ],
        title: 'International Border States',
        description:
            'India occupies an important strategic position in South Asia, '
            'sharing land boundaries with seven neighbouring countries.',
        type: LayerType.highlight,
        highlightColor: Color(0xFF4E79A7),
        highlightLabel: 'State with an international land border',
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
      ),
      ThematicLayer(
        id: 'extent_points',
        keyPoints: const [
          KeyPoint('India\'s mainland extends between latitudes 8°4\'N and '
              '37°6\'N.'),
          KeyPoint('The Standard Meridian of India (82°30\'E) passes through '
              'Mirzapur in Uttar Pradesh.', minLevel: ContentLevel.core),
          KeyPoint('There is a two-hour time lag from Gujarat to Arunachal '
              'Pradesh, so one standard time is used.',
              minLevel: ContentLevel.advanced),
        ],
        title: 'Extent & Standard Meridian',
        description:
            'Notable reference points: the standard meridian, the '
            'southernmost mainland tip and the southernmost point of the '
            'Indian Union.',
        type: LayerType.markers,
        markers: [
          MapMarker('Mirzapur', 25.15, 82.58,
              note: 'Standard Meridian of India (82°30\'E) passes here'),
          MapMarker('Kanniyakumari', 8.08, 77.54,
              note: 'Southernmost tip of the Indian mainland'),
          MapMarker('Indira Point', 6.75, 93.84,
              note: 'Southernmost point of India; submerged in 2004 tsunami'),
          MapMarker('Kavaratti', 10.57, 72.64,
              note: 'Administrative HQ of Lakshadweep (Arabian Sea islands)'),
        ],
      ),
    ],
  );

  // ----------------------------------------------------------------------
  // Chapter 2 — Physical Features of India
  // ----------------------------------------------------------------------
  static final _ch2 = Chapter(
    number: 2,
    title: 'Physical Features of India',
    summary:
        'India has practically all major physical features of the earth. The '
        'six physiographic divisions are the Himalayan Mountains, the Northern '
        'Plains, the Peninsular Plateau, the Indian Desert, the Coastal Plains '
        'and the Islands.',
    layers: [
      ThematicLayer(
        id: 'physiographic',
        keyPoints: const [
          KeyPoint('India\'s land is grouped into six major physiographic '
              'divisions.'),
          KeyPoint('The Peninsular Plateau is one of the oldest, most stable '
              'landmasses; the Himalayas and Northern Plains are the youngest.',
              minLevel: ContentLevel.core),
          KeyPoint('The Northern Plain, formed by the Indus, Ganga and '
              'Brahmaputra, spreads over about 7 lakh sq km of alluvium.',
              minLevel: ContentLevel.core),
          KeyPoint('The Deccan Trap\'s black soil is of volcanic (igneous) '
              'origin.', minLevel: ContentLevel.advanced),
        ],
        title: 'Major Physiographic Divisions',
        description:
            'Each state grouped by its dominant physiographic division '
            '(simplified): Himalayan Mountains, Northern Plains, Peninsular '
            'Plateau, Indian Desert, Coastal Plains and Islands.',
        type: LayerType.choropleth,
        legend: [
          LegendItem('Himalayan Mountains', AppTheme.categorical[0]),
          LegendItem('Northern Plains', AppTheme.categorical[2]),
          LegendItem('Peninsular Plateau', AppTheme.categorical[7]),
          LegendItem('Indian Desert', AppTheme.categorical[6]),
          LegendItem('Coastal Plains', AppTheme.categorical[5]),
          LegendItem('Islands', AppTheme.categorical[3]),
        ],
        stateCategories: {
          'Jammu & Kashmir': 'Himalayan Mountains',
          'Himachal Pradesh': 'Himalayan Mountains',
          'Uttarakhand': 'Himalayan Mountains',
          'Sikkim': 'Himalayan Mountains',
          'Arunachal Pradesh': 'Himalayan Mountains',
          'Nagaland': 'Himalayan Mountains',
          'Manipur': 'Himalayan Mountains',
          'Mizoram': 'Himalayan Mountains',
          'Meghalaya': 'Himalayan Mountains',
          'Tripura': 'Himalayan Mountains',
          'Punjab': 'Northern Plains',
          'Haryana': 'Northern Plains',
          'Delhi': 'Northern Plains',
          'Chandigarh': 'Northern Plains',
          'Uttar Pradesh': 'Northern Plains',
          'Bihar': 'Northern Plains',
          'West Bengal': 'Northern Plains',
          'Assam': 'Northern Plains',
          'Madhya Pradesh': 'Peninsular Plateau',
          'Chhattisgarh': 'Peninsular Plateau',
          'Jharkhand': 'Peninsular Plateau',
          'Maharashtra': 'Peninsular Plateau',
          'Karnataka': 'Peninsular Plateau',
          'Andhra Pradesh': 'Peninsular Plateau',
          'Odisha': 'Peninsular Plateau',
          'Rajasthan': 'Indian Desert',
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
              'The Indian Desert (Thar) — undulating sandy plain with barchans '
              'and the Luni, its only large river.',
          'Kerala':
              'Malabar coast — the southern stretch of the narrow western '
              'coastal plain.',
          'Madhya Pradesh':
              'Central Highlands of the Peninsular Plateau, around the Malwa '
              'plateau north of the Narmada.',
        },
      ),
      ThematicLayer(
        id: 'peaks',
        keyPoints: const [
          KeyPoint('The Great Himalayas (Himadri) hold the loftiest peaks, '
              'averaging about 6,000 m.'),
          KeyPoint('Kanchenjunga (8,598 m) is the highest peak located in '
              'India.', minLevel: ContentLevel.core),
          KeyPoint('Anai Mudi (2,695 m) is the highest peak of the Western '
              'Ghats; Mahendragiri (1,501 m) the highest of the Eastern Ghats.',
              minLevel: ContentLevel.advanced),
        ],
        title: 'Major Peaks & Highlands',
        description:
            'Some of the highest peaks of the Himalayas located in India, plus '
            'notable peaks of the Peninsular Plateau.',
        type: LayerType.markers,
        markers: [
          MapMarker('Kanchenjunga', 27.70, 88.15,
              note: 'Sikkim — 8,598 m, highest peak in India'),
          MapMarker('Nanda Devi', 30.37, 79.97,
              note: 'Uttarakhand — 7,817 m'),
          MapMarker('Nanga Parbat', 35.24, 74.59,
              note: 'Jammu & Kashmir — 8,126 m'),
          MapMarker('Namcha Barwa', 29.63, 95.06,
              note: 'Arunachal Pradesh — 7,756 m; Brahmaputra takes a U-turn'),
          MapMarker('Anai Mudi', 10.17, 77.06,
              note: 'Kerala — 2,695 m, highest peak of the Western Ghats'),
          MapMarker('Doda Betta', 11.40, 76.74,
              note: 'Tamil Nadu — 2,637 m, Nilgiri Hills'),
          MapMarker('Mahendragiri', 18.97, 84.38,
              note: 'Odisha — 1,501 m, highest peak of the Eastern Ghats'),
        ],
      ),
    ],
  );

  // ----------------------------------------------------------------------
  // Chapter 3 — Drainage
  // ----------------------------------------------------------------------
  static final _ch3 = Chapter(
    number: 3,
    title: 'Drainage',
    summary:
        'Indian rivers fall into two groups: the Himalayan rivers (Indus, '
        'Ganga, Brahmaputra) which are perennial, and the Peninsular rivers '
        '(Mahanadi, Godavari, Krishna, Kaveri, Narmada, Tapi) which are '
        'largely seasonal. Lakes range from glacial to tectonic to lagoon.',
    layers: [
      ThematicLayer(
        id: 'himalayan_basins',
        keyPoints: const [
          KeyPoint('Himalayan rivers are perennial — fed by both rain and '
              'melting snow.'),
          KeyPoint('The Indus, Ganga and Brahmaputra are the three major '
              'Himalayan river systems.', minLevel: ContentLevel.core),
          KeyPoint('The Ganga is over 2,500 km long; the Ganga–Brahmaputra '
              'forms the Sundarban Delta, the world\'s largest delta.',
              minLevel: ContentLevel.advanced),
        ],
        title: 'Himalayan River Basins',
        description:
            'States drained mainly by the perennial Himalayan rivers — the '
            'Indus, Ganga and Brahmaputra systems.',
        type: LayerType.highlight,
        highlightColor: Color(0xFF4E79A7),
        highlightLabel: 'Drained by Himalayan rivers',
        highlightStates: {
          'Jammu & Kashmir',
          'Himachal Pradesh',
          'Punjab',
          'Haryana',
          'Delhi',
          'Uttarakhand',
          'Uttar Pradesh',
          'Bihar',
          'West Bengal',
          'Assam',
          'Arunachal Pradesh',
          'Sikkim',
        },
        stateFacts: {
          'Assam':
              'The Brahmaputra has a braided channel here and forms Majuli, '
              'the largest inhabited riverine island in the world.',
          'Uttarakhand':
              'The Bhagirathi (from Gangotri glacier) meets the Alaknanda at '
              'Devaprayag to form the Ganga.',
        },
      ),
      ThematicLayer(
        id: 'peninsular_basins',
        keyPoints: const [
          KeyPoint('Peninsular rivers are largely seasonal — their flow '
              'depends on rainfall.'),
          KeyPoint('The Godavari is the largest Peninsular river, also called '
              'the Dakshin Ganga.', minLevel: ContentLevel.core),
          KeyPoint('The Narmada and Tapi flow westward through rift valleys '
              'into the Arabian Sea.', minLevel: ContentLevel.advanced),
        ],
        title: 'Peninsular River Basins',
        description:
            'States drained mainly by Peninsular rivers — the Mahanadi, '
            'Godavari, Krishna, Kaveri (east-flowing) and the Narmada and Tapi '
            '(west-flowing).',
        type: LayerType.highlight,
        highlightColor: Color(0xFF59A14F),
        highlightLabel: 'Drained by Peninsular rivers',
        highlightStates: {
          'Madhya Pradesh',
          'Chhattisgarh',
          'Jharkhand',
          'Odisha',
          'Maharashtra',
          'Gujarat',
          'Andhra Pradesh',
          'Karnataka',
          'Tamil Nadu',
          'Kerala',
        },
        stateFacts: {
          'Maharashtra':
              'The Godavari rises in the Nasik district; about half of its '
              'basin lies in Maharashtra.',
          'Madhya Pradesh':
              'The Narmada rises in the Amarkantak hills and flows west '
              'through a rift valley.',
        },
      ),
      ThematicLayer(
        id: 'rivers_lakes',
        keyPoints: const [
          KeyPoint('The Wular lake (J&K) is the largest freshwater lake in '
              'India and is of tectonic origin.'),
          KeyPoint('Chilika (Odisha) is the largest salt-water lake in India; '
              'Sambhar (Rajasthan) is a salt lake used to make salt.',
              minLevel: ContentLevel.core),
          KeyPoint('Most Himalayan freshwater lakes are of glacial origin.',
              minLevel: ContentLevel.advanced),
        ],
        title: 'Major Rivers & Lakes',
        description:
            'Notable river sources, confluences and famous lakes from the '
            'chapter.',
        type: LayerType.markers,
        markers: [
          MapMarker('Devaprayag', 30.15, 78.60,
              note: 'Bhagirathi + Alaknanda join to form the Ganga'),
          MapMarker('Amarkantak', 22.67, 81.76,
              note: 'Source of the Narmada (Madhya Pradesh)'),
          MapMarker('Wular Lake', 34.35, 74.58,
              note: 'J&K — largest freshwater lake (tectonic)'),
          MapMarker('Dal Lake', 34.12, 74.86, note: 'Srinagar, J&K'),
          MapMarker('Chilika Lake', 19.71, 85.32,
              note: 'Odisha — largest salt-water lake in India'),
          MapMarker('Sambhar Lake', 26.91, 75.09,
              note: 'Rajasthan — salt lake, used for producing salt'),
          MapMarker('Loktak Lake', 24.55, 93.78, note: 'Manipur'),
          MapMarker('Pulicat Lake', 13.66, 80.18,
              note: 'Lagoon on the Andhra–Tamil Nadu coast'),
          MapMarker('Sundarban Delta', 21.95, 88.90,
              note: 'Ganga–Brahmaputra — world\'s largest delta'),
        ],
      ),
    ],
  );

  // ----------------------------------------------------------------------
  // Chapter 4 — Climate
  // ----------------------------------------------------------------------
  static final _ch4 = Chapter(
    number: 4,
    title: 'Climate',
    summary:
        'India has a monsoon type of climate. Annual rainfall varies from over '
        '400 cm in Meghalaya and the western coast to under 60 cm in western '
        'Rajasthan and adjoining areas. The monsoon acts as a unifying bond '
        'across the subcontinent.',
    layers: [
      ThematicLayer(
        id: 'rainfall_bands',
        keyPoints: const [
          KeyPoint('India\'s climate is the "monsoon" type — a seasonal '
              'reversal of winds.'),
          KeyPoint('Parts of the western coast and north-east get over 400 cm '
              'of rain; western Rajasthan gets under 60 cm.',
              minLevel: ContentLevel.core),
          KeyPoint('Rainfall decreases from east to west across the Northern '
              'Plains; low-rainfall areas have highly variable rainfall.',
              minLevel: ContentLevel.advanced),
        ],
        title: 'Annual Rainfall Bands',
        description:
            'States grouped into broad rainfall bands from the book: very '
            'high (>400 cm) in the north-east and western coast down to scanty '
            '(<60 cm) in the north-west desert margins.',
        type: LayerType.choropleth,
        legend: [
          LegendItem('Very high (>200 cm)', Color(0xFF1B5E20)),
          LegendItem('High (100–200 cm)', Color(0xFF66BB6A)),
          LegendItem('Moderate (60–100 cm)', Color(0xFFC5E1A5)),
          LegendItem('Scanty (<60 cm)', Color(0xFFEFCBA4)),
        ],
        stateCategories: {
          'Meghalaya': 'Very high (>200 cm)',
          'Assam': 'Very high (>200 cm)',
          'Arunachal Pradesh': 'Very high (>200 cm)',
          'Kerala': 'Very high (>200 cm)',
          'Goa': 'Very high (>200 cm)',
          'Sikkim': 'Very high (>200 cm)',
          'West Bengal': 'High (100–200 cm)',
          'Mizoram': 'High (100–200 cm)',
          'Manipur': 'High (100–200 cm)',
          'Nagaland': 'High (100–200 cm)',
          'Tripura': 'High (100–200 cm)',
          'Maharashtra': 'High (100–200 cm)',
          'Bihar': 'High (100–200 cm)',
          'Jharkhand': 'High (100–200 cm)',
          'Chhattisgarh': 'High (100–200 cm)',
          'Odisha': 'High (100–200 cm)',
          'Uttarakhand': 'High (100–200 cm)',
          'Uttar Pradesh': 'Moderate (60–100 cm)',
          'Madhya Pradesh': 'Moderate (60–100 cm)',
          'Andhra Pradesh': 'Moderate (60–100 cm)',
          'Karnataka': 'Moderate (60–100 cm)',
          'Tamil Nadu': 'Moderate (60–100 cm)',
          'Himachal Pradesh': 'Moderate (60–100 cm)',
          'Delhi': 'Moderate (60–100 cm)',
          'Chandigarh': 'Moderate (60–100 cm)',
          'Rajasthan': 'Scanty (<60 cm)',
          'Gujarat': 'Scanty (<60 cm)',
          'Haryana': 'Scanty (<60 cm)',
          'Punjab': 'Scanty (<60 cm)',
          'Jammu & Kashmir': 'Scanty (<60 cm)',
        },
        stateFacts: {
          'Meghalaya':
              'Mawsynram in the Khasi Hills receives the highest average '
              'rainfall in the world.',
          'Rajasthan':
              'Western Rajasthan and the Thar get less than 60 cm; in summer '
              'temperature can touch 50°C.',
          'Tamil Nadu':
              'The coast gets much of its rain in Oct–Nov from the retreating '
              'monsoon and cyclones (Coromandel Coast).',
        },
      ),
      ThematicLayer(
        id: 'monsoon_extremes',
        keyPoints: const [
          KeyPoint('Mawsynram (Meghalaya) is the wettest place on earth.'),
          KeyPoint('The Tamil Nadu / Coromandel coast gets most of its rain '
              'from the retreating monsoon (Oct–Nov).',
              minLevel: ContentLevel.core),
          KeyPoint('On a winter night, Drass (J&K) can fall to about −45°C '
              'while Thiruvananthapuram stays near 22°C.',
              minLevel: ContentLevel.advanced),
        ],
        title: 'Climate Extremes & Stations',
        description:
            'Notable weather stations and rainfall extremes mentioned in the '
            'chapter.',
        type: LayerType.markers,
        markers: [
          MapMarker('Mawsynram', 25.30, 91.58,
              note: 'Meghalaya — wettest place on earth'),
          MapMarker('Drass', 34.43, 75.76,
              note: 'J&K — winter nights as low as −45°C'),
          MapMarker('Thiruvananthapuram', 8.52, 76.94,
              note: 'Kerala — equable climate, ~22°C in winter'),
          MapMarker('Jodhpur', 26.29, 73.02,
              note: 'Rajasthan — hot desert type climate'),
          MapMarker('Leh', 34.15, 77.58,
              note: 'Ladakh — third area of low precipitation'),
          MapMarker('Chennai', 13.08, 80.27,
              note: 'Tamil Nadu — rain mainly after the main monsoon'),
        ],
      ),
    ],
  );

  // ----------------------------------------------------------------------
  // Chapter 5 — Natural Vegetation and Wildlife
  // ----------------------------------------------------------------------
  static final _ch5 = Chapter(
    number: 5,
    title: 'Natural Vegetation and Wildlife',
    summary:
        'India is one of the 12 mega bio-diversity countries, with about '
        '47,000 plant species and 90,000 animal species. Five major vegetation '
        'types occur: tropical evergreen, tropical deciduous, thorn forests & '
        'scrubs, montane and mangrove forests.',
    layers: [
      ThematicLayer(
        id: 'vegetation_types',
        keyPoints: const [
          KeyPoint('Five major vegetation types occur across India, mostly '
              'governed by rainfall and altitude.'),
          KeyPoint('Tropical deciduous (monsoon) forests are the most '
              'widespread; teak is their dominant species.',
              minLevel: ContentLevel.core),
          KeyPoint('Tropical evergreen forests need over 200 cm rainfall; '
              'thorn forests occur where rainfall is under 70 cm.',
              minLevel: ContentLevel.advanced),
        ],
        title: 'Natural Vegetation Types',
        description:
            'States grouped by dominant natural vegetation (simplified): '
            'evergreen, deciduous, thorn & scrub, montane and mangrove '
            'forests.',
        type: LayerType.choropleth,
        legend: [
          LegendItem('Tropical Evergreen', Color(0xFF1B5E20)),
          LegendItem('Tropical Deciduous', Color(0xFF66BB6A)),
          LegendItem('Thorn Forest & Scrub', AppTheme.categorical[6]),
          LegendItem('Montane', AppTheme.categorical[5]),
          LegendItem('Mangrove', AppTheme.categorical[7]),
        ],
        stateCategories: {
          'Kerala': 'Tropical Evergreen',
          'Goa': 'Tropical Evergreen',
          'Karnataka': 'Tropical Evergreen',
          'Andaman & Nicobar': 'Tropical Evergreen',
          'Lakshadweep': 'Tropical Evergreen',
          'Arunachal Pradesh': 'Tropical Evergreen',
          'Assam': 'Tropical Evergreen',
          'Meghalaya': 'Tropical Evergreen',
          'Jharkhand': 'Tropical Deciduous',
          'Chhattisgarh': 'Tropical Deciduous',
          'Odisha': 'Tropical Deciduous',
          'Madhya Pradesh': 'Tropical Deciduous',
          'Maharashtra': 'Tropical Deciduous',
          'Andhra Pradesh': 'Tropical Deciduous',
          'Bihar': 'Tropical Deciduous',
          'Tamil Nadu': 'Tropical Deciduous',
          'Nagaland': 'Tropical Deciduous',
          'Manipur': 'Tropical Deciduous',
          'Mizoram': 'Tropical Deciduous',
          'Tripura': 'Tropical Deciduous',
          'Rajasthan': 'Thorn Forest & Scrub',
          'Gujarat': 'Thorn Forest & Scrub',
          'Haryana': 'Thorn Forest & Scrub',
          'Punjab': 'Thorn Forest & Scrub',
          'Uttar Pradesh': 'Thorn Forest & Scrub',
          'Delhi': 'Thorn Forest & Scrub',
          'Jammu & Kashmir': 'Montane',
          'Himachal Pradesh': 'Montane',
          'Uttarakhand': 'Montane',
          'Sikkim': 'Montane',
          'West Bengal': 'Mangrove',
        },
        stateFacts: {
          'Kerala':
              'Tropical evergreen forests of the Western Ghats — ebony, '
              'mahogany, rosewood, rubber and cinchona.',
          'West Bengal':
              'Sundarbans mangroves — sundari trees and the Royal Bengal '
              'tiger.',
          'Rajasthan':
              'Thorn forests & scrub — acacias and cacti; habitat of wild ass '
              'and camels.',
          'Himachal Pradesh':
              'Montane forests — pine, deodar, silver fir and spruce on the '
              'Himalayan slopes.',
        },
      ),
      ThematicLayer(
        id: 'bioreserves',
        keyPoints: const [
          KeyPoint('Eighteen biosphere reserves protect India\'s flora and '
              'fauna.'),
          KeyPoint('India is the only country with both tigers and lions; the '
              'Gir forest in Gujarat is the last home of the Asiatic lion.',
              minLevel: ContentLevel.core),
          KeyPoint('Project Tiger, Project Rhino and others were introduced; '
              'the Wildlife Protection Act came in 1972.',
              minLevel: ContentLevel.advanced),
        ],
        title: 'Biosphere Reserves',
        description:
            'A selection of the eighteen biosphere reserves set up to '
            'conserve India\'s biodiversity.',
        type: LayerType.markers,
        markers: [
          MapMarker('Sundarbans', 21.95, 88.90,
              note: 'West Bengal — Royal Bengal tiger, mangroves'),
          MapMarker('Nilgiri', 11.50, 76.60,
              note: 'Tamil Nadu/Kerala/Karnataka — first biosphere reserve'),
          MapMarker('Nanda Devi', 30.42, 79.97, note: 'Uttarakhand'),
          MapMarker('Gulf of Mannar', 9.10, 79.10, note: 'Tamil Nadu — corals'),
          MapMarker('Simlipal', 21.62, 86.30, note: 'Odisha'),
          MapMarker('Nokrek', 25.47, 90.32, note: 'Meghalaya'),
          MapMarker('Great Nicobar', 7.00, 93.83,
              note: 'Andaman & Nicobar'),
          MapMarker('Pachmarhi', 22.47, 78.43, note: 'Madhya Pradesh'),
          MapMarker('Gir (Asiatic lion)', 21.12, 70.80,
              note: 'Gujarat — last home of the Asiatic lion'),
          MapMarker('Kangchendzonga', 27.70, 88.15, note: 'Sikkim'),
        ],
      ),
    ],
  );

  // ----------------------------------------------------------------------
  // Chapter 6 — Population
  // ----------------------------------------------------------------------
  static final _ch6 = Chapter(
    number: 6,
    title: 'Population',
    summary:
        'As per Census 2011, India\'s population stood at 1,210.6 million '
        '(17.5% of the world). Uttar Pradesh is the most populous state; '
        'almost half of India lives in just five states. Density varies from '
        '1,102 per sq km in Bihar to 17 per sq km in Arunachal Pradesh.',
    layers: [
      ThematicLayer(
        id: 'density_bands',
        keyPoints: const [
          KeyPoint('India\'s population density in 2011 was 382 persons per '
              'sq km.'),
          KeyPoint('Bihar was the most densely populated (1,102/sq km); '
              'Arunachal Pradesh the least (17/sq km).',
              minLevel: ContentLevel.core),
          KeyPoint('The Northern Plains and Kerala have high density due to '
              'fertile flat land and rainfall; rugged terrain keeps the '
              'north-east sparse.', minLevel: ContentLevel.advanced),
        ],
        title: 'Population Density Bands',
        description:
            'States grouped into density bands based on Census 2011 patterns '
            'described in the book — high in the Northern Plains and Kerala, '
            'low in rugged hill states.',
        type: LayerType.choropleth,
        legend: [
          LegendItem('Very high (>500/sq km)', Color(0xFF7B1E3A)),
          LegendItem('High (250–500/sq km)', Color(0xFFD46A6A)),
          LegendItem('Moderate (100–250/sq km)', Color(0xFFEDC948)),
          LegendItem('Low (<100/sq km)', Color(0xFFBAB0AC)),
        ],
        stateCategories: {
          'Bihar': 'Very high (>500/sq km)',
          'West Bengal': 'Very high (>500/sq km)',
          'Kerala': 'Very high (>500/sq km)',
          'Uttar Pradesh': 'Very high (>500/sq km)',
          'Delhi': 'Very high (>500/sq km)',
          'Chandigarh': 'Very high (>500/sq km)',
          'Puducherry': 'Very high (>500/sq km)',
          'Haryana': 'High (250–500/sq km)',
          'Punjab': 'High (250–500/sq km)',
          'Tamil Nadu': 'High (250–500/sq km)',
          'Jharkhand': 'High (250–500/sq km)',
          'Assam': 'High (250–500/sq km)',
          'Goa': 'High (250–500/sq km)',
          'Maharashtra': 'Moderate (100–250/sq km)',
          'Andhra Pradesh': 'Moderate (100–250/sq km)',
          'Karnataka': 'Moderate (100–250/sq km)',
          'Gujarat': 'Moderate (100–250/sq km)',
          'Odisha': 'Moderate (100–250/sq km)',
          'Madhya Pradesh': 'Moderate (100–250/sq km)',
          'Tripura': 'Moderate (100–250/sq km)',
          'Rajasthan': 'Low (<100/sq km)',
          'Chhattisgarh': 'Low (<100/sq km)',
          'Uttarakhand': 'Low (<100/sq km)',
          'Himachal Pradesh': 'Low (<100/sq km)',
          'Jammu & Kashmir': 'Low (<100/sq km)',
          'Meghalaya': 'Low (<100/sq km)',
          'Manipur': 'Low (<100/sq km)',
          'Nagaland': 'Low (<100/sq km)',
          'Sikkim': 'Low (<100/sq km)',
          'Mizoram': 'Low (<100/sq km)',
          'Arunachal Pradesh': 'Low (<100/sq km)',
          'Andaman & Nicobar': 'Low (<100/sq km)',
        },
        stateFacts: {
          'Bihar':
              'Highest population density in India (1,102 persons per sq km, '
              'Census 2011).',
          'Arunachal Pradesh':
              'Lowest population density in India (17 persons per sq km).',
          'Kerala':
              'High density despite the south — flat plains, fertile soils and '
              'abundant rainfall.',
        },
      ),
      ThematicLayer(
        id: 'most_populous',
        keyPoints: const [
          KeyPoint('Uttar Pradesh is the most populous state (199 million, '
              'about 16% of India).'),
          KeyPoint('Almost half of India lives in five states: Uttar Pradesh, '
              'Maharashtra, Bihar, West Bengal and Andhra Pradesh.',
              minLevel: ContentLevel.core),
          KeyPoint('Rajasthan is the largest state by area but holds only '
              'about 5.5% of the population.', minLevel: ContentLevel.advanced),
        ],
        title: 'Five Most Populous States',
        description:
            'Almost half of India\'s population lives in just these five '
            'states (Census 2011).',
        type: LayerType.highlight,
        highlightColor: Color(0xFFB07AA1),
        highlightLabel: 'Among the five most populous states',
        highlightStates: {
          'Uttar Pradesh',
          'Maharashtra',
          'Bihar',
          'West Bengal',
          'Andhra Pradesh',
        },
        stateFacts: {
          'Uttar Pradesh':
              'Most populous state — 199 million, about 16% of India\'s '
              'population.',
        },
      ),
    ],
  );
}
