import 'package:flutter/material.dart';

import '../../models/chapter.dart';
import '../../models/user_profile.dart';
import '../../theme/app_theme.dart';

/// NCERT Class 7 Geography — "Our Environment".
///
/// The textbook is largely conceptual and global, so for an India-only map each
/// chapter is given at least one India-mappable layer built from genuine Indian
/// examples named in the book (the Bhuj earthquake, the 2004 tsunami coasts, the
/// Ganga–Brahmaputra basin case study, the Thar, Ladakh, etc.). Where the book
/// describes a world feature with no Indian counterpart (temperate grasslands),
/// a minimal illustrative India layer is used and labelled as such. Data is
/// simplified for educational mapping, not statistics. State-name keys are taken
/// strictly from the app's canonical state list.
class Class7Data {
  static final List<Chapter> chapters = [
    _ch1,
    _ch2,
    _ch3,
    _ch4,
    _ch5,
    _ch6,
    _ch7,
    _ch8,
    _ch9,
    _ch10,
  ];

  // ----------------------------------------------------------------------
  // Chapter 1 — Environment
  // ----------------------------------------------------------------------
  static final _ch1 = Chapter(
    number: 1,
    title: 'Environment',
    summary:
        'Environment is our basic life support system — it provides the air we '
        'breathe, the water we drink, the food we eat and the land where we '
        'live. It is made of natural components (lithosphere, hydrosphere, '
        'atmosphere and biosphere) and the human-made world. An ecosystem is '
        'the relation between living organisms and their surroundings.',
    layers: [
      ThematicLayer(
        id: 'ecosystem_examples',
        keyPoints: const [
          KeyPoint('Environment is the place, people, things and nature that '
              'surround any living organism.'),
          KeyPoint('It combines the natural environment (biotic + abiotic) and '
              'the human environment.', minLevel: ContentLevel.core),
          KeyPoint('An ecosystem can be a rainforest, grassland, desert, '
              'mountain, lake or even a small pond.',
              minLevel: ContentLevel.core),
          KeyPoint('In the chapter, Jessy from Kerala describes lush green '
              'fields while Heera from Jaisalmer (Rajasthan) sees only sand and '
              'camels — different ecosystems in one country.',
              minLevel: ContentLevel.advanced),
        ],
        title: 'Ecosystems in the Story',
        description:
            'States named in the opening story to show how vegetation, animals '
            'and the way people live vary from place to place — Kerala\'s wet '
            'green ecosystem, Rajasthan\'s desert and Mizoram\'s green hills.',
        type: LayerType.highlight,
        highlightColor: Color(0xFF59A14F),
        highlightLabel: 'Ecosystem mentioned in the chapter',
        highlightStates: {
          'Kerala',
          'Rajasthan',
          'Mizoram',
        },
        stateFacts: {
          'Kerala': 'Jessy\'s home — heavy downpours over lush green fields and '
              'coconut plantations.',
          'Rajasthan': 'Heera from Jaisalmer — "kikar" and sand as far as the '
              'eye can see, with camels, snakes and lizards.',
          'Mizoram': 'Nurie\'s home — known for its lush green surroundings.',
        },
      ),
    ],
  );

  // ----------------------------------------------------------------------
  // Chapter 2 — Inside Our Earth
  // ----------------------------------------------------------------------
  static final _ch2 = Chapter(
    number: 2,
    title: 'Inside Our Earth',
    summary:
        'Like an onion, the earth has three layers — crust, mantle and core. '
        'The crust is made of rocks of three kinds: igneous, sedimentary and '
        'metamorphic, linked by the rock cycle. The Deccan plateau is made of '
        'basalt (extrusive igneous) rock; famous monuments show rock in use.',
    layers: [
      ThematicLayer(
        id: 'rocks_and_monuments',
        keyPoints: const [
          KeyPoint('Basalt is an extrusive igneous rock; the Deccan plateau is '
              'made up of basalt.'),
          KeyPoint('Clay changes into slate and limestone into marble under '
              'great heat and pressure (metamorphic rocks).',
              minLevel: ContentLevel.core),
          KeyPoint('The Red Fort (Delhi) is built of red sandstone — a '
              'sedimentary rock; the Taj Mahal (Agra, Uttar Pradesh) is of '
              'white marble.', minLevel: ContentLevel.core),
          KeyPoint('Granite, an intrusive igneous rock, cools slowly and forms '
              'large grains.', minLevel: ContentLevel.advanced),
        ],
        title: 'Rocks of India: Deccan Trap & Monuments',
        description:
            'States illustrating the chapter\'s rock examples — the basalt '
            'Deccan plateau and the famous monuments built from sandstone and '
            'marble.',
        type: LayerType.highlight,
        highlightColor: Color(0xFF9C755F),
        highlightLabel: 'Chapter rock example',
        highlightStates: {
          'Maharashtra',
          'Madhya Pradesh',
          'Karnataka',
          'Delhi',
          'Uttar Pradesh',
        },
        stateFacts: {
          'Maharashtra':
              'Core of the Deccan plateau, made up of basalt — an extrusive '
              'igneous rock formed from cooled lava.',
          'Delhi': 'The Red Fort is built of red sandstone, a sedimentary '
              'rock.',
          'Uttar Pradesh':
              'The Taj Mahal at Agra is built of white marble, a metamorphic '
              'rock formed from limestone.',
        },
      ),
    ],
  );

  // ----------------------------------------------------------------------
  // Chapter 3 — Our Changing Earth
  // ----------------------------------------------------------------------
  static final _ch3 = Chapter(
    number: 3,
    title: 'Our Changing Earth',
    summary:
        'The lithosphere is broken into slow-moving plates. Endogenic forces '
        'cause sudden movements like earthquakes and volcanoes; exogenic forces '
        '(rivers, wind, waves, ice) erode and deposit to make landforms. The '
        'chapter\'s case study is the massive earthquake that hit Bhuj, Gujarat '
        'on 26 January 2001 (6.9 on the Richter scale).',
    layers: [
      ThematicLayer(
        id: 'bhuj_earthquake',
        keyPoints: const [
          KeyPoint('Earthquakes are vibrations caused when lithospheric plates '
              'move.'),
          KeyPoint('A massive earthquake measuring 6.9 on the Richter scale hit '
              'Bhuj town in Gujarat on 26 January 2001.',
              minLevel: ContentLevel.core),
          KeyPoint('The earthquake is measured by a seismograph; an earthquake '
              'over 5.0 can cause damage and 7.0 is a major earthquake.',
              minLevel: ContentLevel.core),
          KeyPoint('Greatest damage is usually closest to the epicentre — the '
              'point on the surface above the focus.',
              minLevel: ContentLevel.advanced),
        ],
        title: 'Earthquake Case Study: Bhuj',
        description:
            'Gujarat, hit by the 2001 Bhuj earthquake (6.9 on the Richter '
            'scale) — the chapter\'s Indian earthquake case study.',
        type: LayerType.markers,
        markers: [
          MapMarker('Bhuj', 23.25, 69.67,
              note: 'Gujarat — 6.9 magnitude earthquake on 26 January 2001'),
        ],
      ),
      ThematicLayer(
        id: 'landform_processes',
        keyPoints: const [
          KeyPoint('Rivers, wind, sea waves and ice (glaciers) shape landforms '
              'through erosion and deposition.'),
          KeyPoint('As a river enters the plain it forms meanders, ox-bow lakes '
              'and a fertile flood plain; near the sea it builds a delta.',
              minLevel: ContentLevel.core),
          KeyPoint('Wind in deserts builds sand dunes and mushroom rocks; '
              'glaciers carve the high mountains.',
              minLevel: ContentLevel.advanced),
        ],
        title: 'Agents of Landform Change in India',
        description:
            'States grouped by the dominant exogenic agent shaping their '
            'landscape (simplified): rivers in the plains, wind in the desert, '
            'sea waves on the coast and ice in the high Himalayas.',
        type: LayerType.choropleth,
        legend: [
          LegendItem('River (plains & deltas)', AppTheme.categorical[0]),
          LegendItem('Wind (desert)', AppTheme.categorical[6]),
          LegendItem('Sea waves (coast)', AppTheme.categorical[5]),
          LegendItem('Ice (glaciers)', AppTheme.categorical[9]),
        ],
        stateCategories: {
          'Punjab': 'River (plains & deltas)',
          'Haryana': 'River (plains & deltas)',
          'Delhi': 'River (plains & deltas)',
          'Uttar Pradesh': 'River (plains & deltas)',
          'Bihar': 'River (plains & deltas)',
          'West Bengal': 'River (plains & deltas)',
          'Assam': 'River (plains & deltas)',
          'Chandigarh': 'River (plains & deltas)',
          'Rajasthan': 'Wind (desert)',
          'Gujarat': 'Wind (desert)',
          'Goa': 'Sea waves (coast)',
          'Maharashtra': 'Sea waves (coast)',
          'Karnataka': 'Sea waves (coast)',
          'Kerala': 'Sea waves (coast)',
          'Tamil Nadu': 'Sea waves (coast)',
          'Andhra Pradesh': 'Sea waves (coast)',
          'Odisha': 'Sea waves (coast)',
          'Puducherry': 'Sea waves (coast)',
          'Daman & Diu': 'Sea waves (coast)',
          'Dadra & Nagar Haveli': 'Sea waves (coast)',
          'Andaman & Nicobar': 'Sea waves (coast)',
          'Lakshadweep': 'Sea waves (coast)',
          'Jammu & Kashmir': 'Ice (glaciers)',
          'Himachal Pradesh': 'Ice (glaciers)',
          'Uttarakhand': 'Ice (glaciers)',
          'Sikkim': 'Ice (glaciers)',
        },
        stateFacts: {
          'Rajasthan':
              'Wind is the active agent of erosion and deposition, building '
              'sand dunes and mushroom rocks in the desert.',
          'West Bengal':
              'Rivers slow near the sea, break into distributaries and build a '
              'delta.',
          'Uttarakhand':
              'Glaciers — "rivers of ice" — carve deep hollows that become '
              'mountain lakes.',
        },
      ),
    ],
  );

  // ----------------------------------------------------------------------
  // Chapter 4 — Air
  // ----------------------------------------------------------------------
  static final _ch4 = Chapter(
    number: 4,
    title: 'Air',
    summary:
        'The atmosphere is a blanket of air in five layers. Winds are permanent, '
        'seasonal or local — the monsoon is India\'s seasonal wind and the loo '
        'is a hot local wind of the northern plains. The chapter\'s Indian '
        'example is the Odisha super-cyclone of October 1999, which originated '
        'in the Bay of Bengal.',
    layers: [
      ThematicLayer(
        id: 'odisha_cyclone',
        keyPoints: const [
          KeyPoint('Cyclones form over warm seas and bring strong winds, heavy '
              'rain and tidal surges.'),
          KeyPoint('Odisha, on India\'s eastern seacoast, is prone to cyclones '
              'that originate in the Bay of Bengal.',
              minLevel: ContentLevel.core),
          KeyPoint('A super-cyclone hit Odisha on 29 October 1999 with winds up '
              'to 260 km/h; a 7–10 m tidal wave swept 20 km inland.',
              minLevel: ContentLevel.core),
          KeyPoint('The mangrove forests between Paradeep and Konark vanished '
              'and about 13 million people were affected.',
              minLevel: ContentLevel.advanced),
        ],
        title: 'Cyclone Case Study: Odisha (1999)',
        description:
            'Odisha and the cities and coast struck by the 1999 super-cyclone '
            'from the Bay of Bengal — the chapter\'s "Nature\'s Fury" case '
            'study.',
        type: LayerType.markers,
        markers: [
          MapMarker('Bhubaneswar', 20.30, 85.82,
              note: 'Odisha capital swept by the 1999 super-cyclone'),
          MapMarker('Cuttack', 20.46, 85.88,
              note: 'Odisha city affected by the super-cyclone'),
          MapMarker('Paradeep', 20.32, 86.61,
              note: 'Mangroves near here vanished after the cyclone'),
          MapMarker('Konark', 19.89, 86.09,
              note: 'Mangrove forests between Paradeep and Konark were lost'),
        ],
      ),
      ThematicLayer(
        id: 'loo_belt',
        keyPoints: const [
          KeyPoint('A local wind blows only over a small area during part of '
              'the day or year.'),
          KeyPoint('The "loo" is the hot, dry local wind of the northern plains '
              'of India.', minLevel: ContentLevel.core),
          KeyPoint('Winds are named after the direction they blow FROM — a wind '
              'from the west is a westerly.', minLevel: ContentLevel.advanced),
        ],
        title: 'The Loo: a Local Wind',
        description:
            'States of the northern plains over which the hot, dry local wind '
            'called the loo blows in summer.',
        type: LayerType.highlight,
        highlightColor: Color(0xFFF28E2B),
        highlightLabel: 'Northern plains affected by the loo',
        highlightStates: {
          'Punjab',
          'Haryana',
          'Delhi',
          'Chandigarh',
          'Uttar Pradesh',
          'Rajasthan',
          'Bihar',
        },
        stateFacts: {
          'Rajasthan':
              'The hot, dry loo blows fiercely over the dry north-western '
              'plains in summer.',
        },
      ),
    ],
  );

  // ----------------------------------------------------------------------
  // Chapter 5 — Water
  // ----------------------------------------------------------------------
  static final _ch5 = Chapter(
    number: 5,
    title: 'Water',
    summary:
        'Water circulates endlessly through the water cycle. Ocean water moves '
        'as waves, tides and currents. A tsunami is a giant wave set off by an '
        'undersea earthquake — the chapter\'s case study is the 26 December '
        '2004 Indian Ocean tsunami, which worst affected the coasts of Andhra '
        'Pradesh, Tamil Nadu, Kerala, Puducherry and the Andaman & Nicobar '
        'Islands.',
    layers: [
      ThematicLayer(
        id: 'tsunami_2004',
        keyPoints: const [
          KeyPoint('A tsunami is a huge wave set off by an undersea earthquake, '
              'eruption or landslide.'),
          KeyPoint('The 26 December 2004 tsunami came from a 9.0 earthquake off '
              'Sumatra as the Indian plate slid under the Burma plate.',
              minLevel: ContentLevel.core),
          KeyPoint('In India the worst affected were the coasts of Andhra '
              'Pradesh, Tamil Nadu, Kerala, Puducherry and the Andaman & '
              'Nicobar Islands.', minLevel: ContentLevel.core),
          KeyPoint('Indira Point, the southernmost point of India in the '
              'Andaman & Nicobar Islands, got completely submerged.',
              minLevel: ContentLevel.advanced),
        ],
        title: '2004 Indian Ocean Tsunami',
        description:
            'The Indian states and union territories whose coasts were worst '
            'affected by the December 2004 tsunami, as named in the chapter.',
        type: LayerType.highlight,
        highlightColor: Color(0xFF4E79A7),
        highlightLabel: 'Coast worst affected by the 2004 tsunami',
        highlightStates: {
          'Andhra Pradesh',
          'Tamil Nadu',
          'Kerala',
          'Puducherry',
          'Andaman & Nicobar',
        },
        stateFacts: {
          'Andaman & Nicobar':
              'Indira Point, the southernmost point of India, got completely '
              'submerged in the 2004 tsunami.',
          'Tamil Nadu':
              'The coast suffered severe destruction; curious onlookers '
              'gathered as the sea withdrew before the wave struck.',
        },
      ),
      ThematicLayer(
        id: 'indian_coasts',
        keyPoints: const [
          KeyPoint('Ocean water is never still — it moves as waves, tides and '
              'currents.'),
          KeyPoint('High tides raise water near the shore, helping ships reach '
              'harbour and bringing more fish closer for fishing.',
              minLevel: ContentLevel.core),
          KeyPoint('Tsunamis are rare in the Indian Ocean because seismic '
              'activity is less than in the Pacific, where early-warning '
              'systems exist.', minLevel: ContentLevel.advanced),
        ],
        title: 'India\'s Coastal States',
        description:
            'The coastal states and union territories of India, where the sea '
            'movements of waves, tides and currents are felt.',
        type: LayerType.highlight,
        highlightColor: Color(0xFF76B7B2),
        highlightLabel: 'Coastal state / UT',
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
      ),
    ],
  );

  // ----------------------------------------------------------------------
  // Chapter 6 — Natural Vegetation and Wildlife
  // ----------------------------------------------------------------------
  static final _ch6 = Chapter(
    number: 6,
    title: 'Natural Vegetation and Wildlife',
    summary:
        'Natural vegetation depends mainly on temperature and moisture, so it '
        'changes with climate and altitude. India shows the major Indian '
        'vegetation belts — tropical evergreen, tropical deciduous (the '
        'monsoon forests of sal and teak that dominate India), thorn forest & '
        'scrub, montane (Himalayan) and mangrove forests.',
    layers: [
      ThematicLayer(
        id: 'vegetation_belts',
        keyPoints: const [
          KeyPoint('The growth of vegetation depends mostly on temperature and '
              'moisture.'),
          KeyPoint('Tropical deciduous (monsoon) forests of sal, teak, neem and '
              'shisham cover the largest part of India.',
              minLevel: ContentLevel.core),
          KeyPoint('Tropical evergreen forests grow where it is hot and very '
              'rainy; coniferous montane forests (pine, deodar, fir) grow on '
              'the Himalayan slopes.', minLevel: ContentLevel.core),
          KeyPoint('Mangrove (delta) forests and thorny scrub of dry regions '
              'are the other Indian belts.', minLevel: ContentLevel.advanced),
        ],
        title: 'Natural Vegetation Belts',
        description:
            'States grouped by dominant natural vegetation (simplified): '
            'tropical evergreen, tropical deciduous, thorn forest & scrub, '
            'montane and mangrove.',
        type: LayerType.choropleth,
        legend: [
          LegendItem('Tropical Evergreen', Color(0xFF1B5E20)),
          LegendItem('Tropical Deciduous', Color(0xFF66BB6A)),
          LegendItem('Thorn Forest & Scrub', AppTheme.categorical[6]),
          LegendItem('Montane (Himalayan)', AppTheme.categorical[5]),
          LegendItem('Mangrove', AppTheme.categorical[7]),
        ],
        stateCategories: {
          'Kerala': 'Tropical Evergreen',
          'Goa': 'Tropical Evergreen',
          'Karnataka': 'Tropical Evergreen',
          'Andaman & Nicobar': 'Tropical Evergreen',
          'Lakshadweep': 'Tropical Evergreen',
          'Assam': 'Tropical Evergreen',
          'Meghalaya': 'Tropical Evergreen',
          'Arunachal Pradesh': 'Tropical Evergreen',
          'Jharkhand': 'Tropical Deciduous',
          'Chhattisgarh': 'Tropical Deciduous',
          'Odisha': 'Tropical Deciduous',
          'Madhya Pradesh': 'Tropical Deciduous',
          'Maharashtra': 'Tropical Deciduous',
          'Andhra Pradesh': 'Tropical Deciduous',
          'Bihar': 'Tropical Deciduous',
          'Tamil Nadu': 'Tropical Deciduous',
          'Uttar Pradesh': 'Tropical Deciduous',
          'Nagaland': 'Tropical Deciduous',
          'Manipur': 'Tropical Deciduous',
          'Mizoram': 'Tropical Deciduous',
          'Tripura': 'Tropical Deciduous',
          'Rajasthan': 'Thorn Forest & Scrub',
          'Gujarat': 'Thorn Forest & Scrub',
          'Haryana': 'Thorn Forest & Scrub',
          'Punjab': 'Thorn Forest & Scrub',
          'Delhi': 'Thorn Forest & Scrub',
          'Chandigarh': 'Thorn Forest & Scrub',
          'Jammu & Kashmir': 'Montane (Himalayan)',
          'Himachal Pradesh': 'Montane (Himalayan)',
          'Uttarakhand': 'Montane (Himalayan)',
          'Sikkim': 'Montane (Himalayan)',
          'West Bengal': 'Mangrove',
        },
        stateFacts: {
          'Kerala':
              'Tropical evergreen forests with hardwood trees — rosewood, '
              'ebony and mahogany.',
          'Madhya Pradesh':
              'Tropical deciduous (monsoon) forests of sal, teak, neem and '
              'shisham — the most widespread type in India.',
          'Himachal Pradesh':
              'Montane forests where Salima saw coniferous trees and '
              'rhododendrons climbing towards Rohtang Pass.',
          'West Bengal':
              'The Sundarbans delta is covered with mangrove forests, home of '
              'the Bengal tiger.',
        },
      ),
      ThematicLayer(
        id: 'forest_wildlife',
        keyPoints: const [
          KeyPoint('Tigers, lions, elephants, langurs and monkeys are common '
              'animals of the tropical deciduous forests.'),
          KeyPoint('The Himalayas hold almost every kind of vegetation one '
              'sees moving from the equator to the poles.',
              minLevel: ContentLevel.core),
          KeyPoint('Birds like the monal and pheasant live in the temperate '
              'Himalayan forests.', minLevel: ContentLevel.advanced),
        ],
        title: 'Forests & Wildlife of India',
        description:
            'Marker examples of India\'s forest types and the wildlife named '
            'in the chapter.',
        type: LayerType.markers,
        markers: [
          MapMarker('Manali', 32.24, 77.19,
              note: 'Himachal Pradesh — Salima saw conifers & rhododendrons'),
          MapMarker('Rohtang Pass', 32.37, 77.25,
              note: 'Short grass and snow at high altitude'),
          MapMarker('Sundarbans', 21.95, 88.90,
              note: 'West Bengal — mangroves and the Bengal tiger'),
          MapMarker('Kaziranga', 26.58, 93.17,
              note: 'Assam — deciduous & evergreen forest wildlife'),
          MapMarker('Western Ghats (Kerala)', 10.10, 77.06,
              note: 'Tropical evergreen rainforest hardwoods'),
        ],
      ),
    ],
  );

  // ----------------------------------------------------------------------
  // Chapter 7 — Human Environment: Settlement, Transport, Communication
  // ----------------------------------------------------------------------
  static final _ch7 = Chapter(
    number: 7,
    title: 'Human Environment – Settlement, Transport and Communication',
    summary:
        'Settlements (rural and urban) grew near river valleys where water and '
        'fertile soil were available. The four major means of transport are '
        'roadways, railways, waterways and airways. India\'s railway network is '
        'the largest in Asia, and the Golden Quadrilateral connects Delhi, '
        'Mumbai, Chennai and Kolkata.',
    layers: [
      ThematicLayer(
        id: 'golden_quadrilateral',
        keyPoints: const [
          KeyPoint('The four major means of transport are roadways, railways, '
              'waterways and airways.'),
          KeyPoint('The Golden Quadrilateral express-way network connects '
              'Delhi, Mumbai, Chennai and Kolkata.',
              minLevel: ContentLevel.core),
          KeyPoint('India\'s railway network is well developed and is the '
              'largest in Asia.', minLevel: ContentLevel.core),
          KeyPoint('The Manali–Leh highway in the Himalayas is one of the '
              'highest roadways in the world.', minLevel: ContentLevel.advanced),
        ],
        title: 'Golden Quadrilateral Cities',
        description:
            'The four metropolitan cities joined by the Golden Quadrilateral, '
            'plus other transport landmarks named in the chapter.',
        type: LayerType.markers,
        markers: [
          MapMarker('Delhi', 28.61, 77.21,
              note: 'Golden Quadrilateral hub & major airport'),
          MapMarker('Mumbai', 19.08, 72.88,
              note: 'Maharashtra — major port and Golden Quadrilateral city'),
          MapMarker('Chennai', 13.08, 80.27,
              note: 'Tamil Nadu — Golden Quadrilateral city'),
          MapMarker('Kolkata', 22.57, 88.36,
              note: 'West Bengal — port on the Hooghly, Golden Quadrilateral'),
          MapMarker('Leh', 34.15, 77.58,
              note: 'End of the Manali–Leh highway, among the highest roads'),
        ],
      ),
      ThematicLayer(
        id: 'transport_hubs',
        keyPoints: const [
          KeyPoint('Roads are best for short distances; railways carry heavy '
              'goods and people far, quickly and cheaply.'),
          KeyPoint('Waterways are cheapest for heavy goods — the '
              'Ganga–Brahmaputra system is an important inland waterway.',
              minLevel: ContentLevel.core),
          KeyPoint('Airways are fastest but most expensive, and the only way to '
              'reach the most remote areas.', minLevel: ContentLevel.advanced),
        ],
        title: 'Major Transport-Hub States',
        description:
            'States holding the major Indian cities, ports and transport hubs '
            'named in the chapter (Mumbai, Delhi, Chennai, Kolkata and the '
            'Manali–Leh route).',
        type: LayerType.highlight,
        highlightColor: Color(0xFFE15759),
        highlightLabel: 'State with a major transport hub',
        highlightStates: {
          'Delhi',
          'Maharashtra',
          'Tamil Nadu',
          'West Bengal',
          'Himachal Pradesh',
          'Jammu & Kashmir',
        },
        stateFacts: {
          'Maharashtra': 'Mumbai is one of the important ports of Asia.',
          'West Bengal':
              'Kolkata is an important port on the River Hooghly and a major '
              'transport hub.',
        },
      ),
    ],
  );

  // ----------------------------------------------------------------------
  // Chapter 8 — Human Environment Interactions: Tropical & Subtropical
  // ----------------------------------------------------------------------
  static final _ch8 = Chapter(
    number: 8,
    title: 'Human Environment Interactions: The Tropical and the Subtropical '
        'Region',
    summary:
        'The chapter contrasts the Amazon Basin with India\'s Ganga–Brahmaputra '
        'basin (10°N–30°N). This monsoon basin has fertile plains where paddy '
        'is the main crop; tea is grown in West Bengal and Assam, silk in Bihar '
        'and Assam. The one-horned rhinoceros lives in the Brahmaputra plain '
        'and the Bengal tiger in the delta. Big cities line the Ganga.',
    layers: [
      ThematicLayer(
        id: 'ganga_brahmaputra_basin',
        keyPoints: const [
          KeyPoint('The Ganga–Brahmaputra basin lies in the subtropical region '
              'between 10°N and 30°N and is dominated by monsoon climate.'),
          KeyPoint('The fertile plains have very high population density; paddy '
              '(rice) is the main crop, grown where rainfall is high.',
              minLevel: ContentLevel.core),
          KeyPoint('Tea is grown in West Bengal and Assam; silk (sericulture) '
              'in parts of Bihar and Assam.', minLevel: ContentLevel.core),
          KeyPoint('In hilly Uttarakhand, Sikkim and Arunachal Pradesh, '
              'conifers (pine, deodar, fir) grow and crops are raised on '
              'terraces.', minLevel: ContentLevel.advanced),
        ],
        title: 'Ganga–Brahmaputra Basin States',
        description:
            'The Indian states that lie in the Ganga–Brahmaputra basin — the '
            'subtropical case study of this chapter.',
        type: LayerType.highlight,
        highlightColor: Color(0xFF59A14F),
        highlightLabel: 'In the Ganga–Brahmaputra basin',
        highlightStates: {
          'Uttarakhand',
          'Uttar Pradesh',
          'Bihar',
          'Jharkhand',
          'West Bengal',
          'Assam',
          'Arunachal Pradesh',
          'Sikkim',
          'Meghalaya',
          'Nagaland',
          'Manipur',
          'Tripura',
          'Mizoram',
        },
        stateFacts: {
          'West Bengal':
              'Tea plantations; the Sundarbans delta has mangroves and the '
              'Bengal tiger. Kolkata is a port on the Hooghly.',
          'Assam':
              'Tea gardens, silk, thick bamboo groves and the one-horned '
              'rhinoceros of the Brahmaputra plain (Kaziranga, Manas).',
          'Bihar': 'Silk is produced; in Matwali Maun village, fishermen revived '
              'an ox-bow lake (maun) to farm fish.',
          'Uttar Pradesh':
              'Big riverside cities — Allahabad, Kanpur, Varanasi, Lucknow — '
              'and the Taj Mahal at Agra on the Yamuna.',
        },
      ),
      ThematicLayer(
        id: 'ganga_cities',
        keyPoints: const [
          KeyPoint('Several big cities of more than ten lakh people line the '
              'River Ganga.'),
          KeyPoint('Allahabad, Kanpur, Varanasi, Lucknow, Patna and Kolkata all '
              'lie along the Ganga.', minLevel: ContentLevel.core),
          KeyPoint('Their wastewater pollutes the river, so the Namami Gange '
              'Programme was started to conserve the Ganga.',
              minLevel: ContentLevel.advanced),
        ],
        title: 'Cities Along the Ganga',
        description:
            'The major cities located along the River Ganga, named in the '
            'chapter, plus Kaziranga in the Brahmaputra plain.',
        type: LayerType.markers,
        markers: [
          MapMarker('Kanpur', 26.45, 80.33, note: 'Uttar Pradesh — on the '
              'Ganga'),
          MapMarker('Prayagraj (Allahabad)', 25.44, 81.85,
              note: 'Confluence of the Ganga and Yamuna'),
          MapMarker('Varanasi', 25.32, 83.01,
              note: 'Uttar Pradesh — city on the Ganga'),
          MapMarker('Lucknow', 26.85, 80.95,
              note: 'Uttar Pradesh — famous for its Imambara'),
          MapMarker('Patna', 25.59, 85.14, note: 'Bihar — city on the Ganga'),
          MapMarker('Kolkata', 22.57, 88.36,
              note: 'West Bengal — port on the Hooghly'),
          MapMarker('Kaziranga', 26.58, 93.17,
              note: 'Assam — one-horned rhinoceros in the Brahmaputra plain'),
        ],
      ),
    ],
  );

  // ----------------------------------------------------------------------
  // Chapter 9 — Life in the Temperate Grasslands
  // ----------------------------------------------------------------------
  static final _ch9 = Chapter(
    number: 9,
    title: 'Life in the Temperate Grasslands',
    summary:
        'The chapter studies the world\'s temperate grasslands — the Prairies '
        'of North America and the Velds of South Africa. India has no true '
        'temperate grasslands, but the high Himalayan states carry alpine '
        'meadows (locally called "bugyals") of short grass above the tree line '
        '— the closest Indian counterpart, illustrated minimally here.',
    layers: [
      ThematicLayer(
        id: 'himalayan_alpine_meadows',
        keyPoints: const [
          KeyPoint('Temperate grasslands have short, nutritious grass and lie '
              'in the mid-latitude interiors — the Prairies and the Velds.'),
          KeyPoint('India has no true temperate grassland; the nearest are the '
              'high alpine meadows ("bugyals") above the Himalayan tree line.',
              minLevel: ContentLevel.core),
          KeyPoint('In the chapter, Salima saw land "covered with short grass '
              'and snow" near Rohtang Pass — an alpine-meadow glimpse.',
              minLevel: ContentLevel.core),
          KeyPoint('Animals of true temperate grasslands include the bison '
              '(Prairies) and kudu (Velds), with no Indian equivalent.',
              minLevel: ContentLevel.advanced),
        ],
        title: 'Himalayan Alpine Meadows (Bugyals)',
        description:
            'India lacks temperate grasslands, so this is a minimal highlight '
            'of the high Himalayan states with alpine meadows ("bugyals") of '
            'short grass above the tree line — the closest Indian counterpart.',
        type: LayerType.highlight,
        highlightColor: Color(0xFFEDC948),
        highlightLabel: 'Himalayan alpine-meadow state',
        highlightStates: {
          'Jammu & Kashmir',
          'Himachal Pradesh',
          'Uttarakhand',
          'Sikkim',
        },
        stateFacts: {
          'Himachal Pradesh':
              'Above Manali near Rohtang Pass, Salima saw land covered with '
              'short grass and snow — a high alpine meadow.',
          'Uttarakhand':
              'Famous "bugyals" — high-altitude meadows of short grass above '
              'the tree line.',
        },
      ),
    ],
  );

  // ----------------------------------------------------------------------
  // Chapter 10 — Life in the Deserts
  // ----------------------------------------------------------------------
  static final _ch10 = Chapter(
    number: 10,
    title: 'Life in the Deserts',
    summary:
        'Deserts have low rainfall, scanty vegetation and extreme temperatures. '
        'They may be hot (the Sahara) or cold (Ladakh, in the Great Himalayas '
        'east of Jammu & Kashmir). The chapter\'s Indian cold desert is Ladakh, '
        'with rainfall as low as 10 cm; India\'s own hot desert is the Thar in '
        'Rajasthan.',
    layers: [
      ThematicLayer(
        id: 'indian_deserts',
        keyPoints: const [
          KeyPoint('Deserts have low rainfall, scanty vegetation and extreme '
              'temperatures; they can be hot or cold.'),
          KeyPoint('Ladakh is a cold desert in the Great Himalayas, east of '
              'Jammu & Kashmir, with rainfall as low as 10 cm a year.',
              minLevel: ContentLevel.core),
          KeyPoint('India\'s hot desert is the Thar in Rajasthan, the western '
              'side of the country.', minLevel: ContentLevel.core),
          KeyPoint('In Ladakh, summer day temperatures are just above 0°C while '
              'winter can stay below −30°C; Drass is among the coldest '
              'inhabited places on earth.', minLevel: ContentLevel.advanced),
        ],
        title: 'Hot & Cold Deserts of India',
        description:
            'India\'s two desert types from the chapter: the hot Thar desert '
            'of Rajasthan and the cold desert of Ladakh in Jammu & Kashmir.',
        type: LayerType.choropleth,
        legend: [
          LegendItem('Hot desert (Thar)', AppTheme.categorical[1]),
          LegendItem('Cold desert (Ladakh)', AppTheme.categorical[0]),
        ],
        stateCategories: {
          'Rajasthan': 'Hot desert (Thar)',
          'Jammu & Kashmir': 'Cold desert (Ladakh)',
        },
        stateFacts: {
          'Rajasthan':
              'The Thar — India\'s great hot desert, with sand, kikar (acacia) '
              'and camels.',
          'Jammu & Kashmir':
              'Ladakh is a cold desert in the Great Himalayas with very little '
              'rainfall (~10 cm), Buddhist gompas and yak rearing.',
        },
      ),
      ThematicLayer(
        id: 'ladakh_places',
        keyPoints: const [
          KeyPoint('Ladakh lies in the rain shadow of the Himalayas, so it gets '
              'very little rain and the air is thin and dry.'),
          KeyPoint('Leh, the capital, is connected by road and air; National '
              'Highway 1A links it to the Kashmir Valley through the Zoji La '
              'pass.', minLevel: ContentLevel.core),
          KeyPoint('Buddhist monasteries (gompas) like Hemis, Thiksey, Shey and '
              'Lamayuru dot the Ladakhi landscape.',
              minLevel: ContentLevel.advanced),
        ],
        title: 'Ladakh: the Cold Desert',
        description:
            'Key places of the Ladakh cold desert named in the chapter — its '
            'capital, passes and famous monasteries.',
        type: LayerType.markers,
        markers: [
          MapMarker('Leh', 34.15, 77.58,
              note: 'Capital of Ladakh, connected by road and air'),
          MapMarker('Kargil', 34.56, 76.13,
              note: 'Altitude around 3000 m in Ladakh'),
          MapMarker('Drass', 34.43, 75.76,
              note: 'Among the coldest inhabited places on earth'),
          MapMarker('Zoji La Pass', 34.28, 75.47,
              note: 'NH-1A links Leh to the Kashmir Valley through here'),
          MapMarker('Hemis Monastery', 33.91, 77.70,
              note: 'Famous Buddhist gompa of Ladakh'),
          MapMarker('Thiksey Monastery', 34.05, 77.66,
              note: 'Famous Buddhist gompa of Ladakh'),
        ],
      ),
    ],
  );
}
