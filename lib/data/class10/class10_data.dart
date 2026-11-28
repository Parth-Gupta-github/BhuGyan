import 'package:flutter/material.dart';

import '../../models/chapter.dart';
import '../../models/user_profile.dart';
import '../../theme/app_theme.dart';

/// NCERT Class 10 Geography — "Contemporary India II".
///
/// Data here is SIMPLIFIED for educational mapping: where a state has many
/// soils/crops/minerals, the dominant or textbook-notable ones are used.
/// Figures are approximate and meant for learning, not statistics. Replace
/// or extend any list freely — the UI rebuilds automatically.
class Class10Data {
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
  // Chapter 1 — Resources and Development
  // ----------------------------------------------------------------------
  static final _ch1 = Chapter(
    number: 1,
    title: 'Resources and Development',
    summary:
        'Resources are classified by origin, exhaustibility, ownership and '
        'status of development. Soil is a vital renewable resource — its type '
        'shapes which crops a region can grow.',
    layers: [
      ThematicLayer(
        id: 'soil',
        keyPoints: const [
          KeyPoint('Soil is a renewable resource, but it takes millions of '
              'years to form.'),
          KeyPoint('India\'s main soils: alluvial, black, red & yellow, '
              'laterite, arid and forest/mountain.'),
          KeyPoint('Alluvial soil is the most widespread and fertile — ideal '
              'for cereals.', minLevel: ContentLevel.core),
          KeyPoint('Black (regur) soil holds moisture well and is best for '
              'cotton.', minLevel: ContentLevel.core),
          KeyPoint('Soil erosion is checked by contour ploughing, terracing '
              'and shelter belts.', minLevel: ContentLevel.advanced),
        ],
        title: 'Major Soil Types',
        description:
            'Dominant soil group of each state (simplified). India\'s main '
            'soils are alluvial, black, red & yellow, laterite, arid and '
            'forest/mountain soils.',
        type: LayerType.choropleth,
        legend: [
          LegendItem('Alluvial', AppTheme.categorical[0]),
          LegendItem('Black (Regur)', AppTheme.categorical[7]),
          LegendItem('Red & Yellow', AppTheme.categorical[3]),
          LegendItem('Laterite', AppTheme.categorical[1]),
          LegendItem('Arid / Desert', AppTheme.categorical[6]),
          LegendItem('Forest / Mountain', AppTheme.categorical[2]),
        ],
        stateCategories: {
          'Punjab': 'Alluvial',
          'Haryana': 'Alluvial',
          'Uttar Pradesh': 'Alluvial',
          'Bihar': 'Alluvial',
          'West Bengal': 'Alluvial',
          'Delhi': 'Alluvial',
          'Chandigarh': 'Alluvial',
          'Assam': 'Alluvial',
          'Maharashtra': 'Black (Regur)',
          'Madhya Pradesh': 'Black (Regur)',
          'Gujarat': 'Black (Regur)',
          'Chhattisgarh': 'Red & Yellow',
          'Jharkhand': 'Red & Yellow',
          'Odisha': 'Red & Yellow',
          'Tamil Nadu': 'Red & Yellow',
          'Andhra Pradesh': 'Red & Yellow',
          'Karnataka': 'Red & Yellow',
          'Kerala': 'Laterite',
          'Goa': 'Laterite',
          'Meghalaya': 'Laterite',
          'Rajasthan': 'Arid / Desert',
          'Himachal Pradesh': 'Forest / Mountain',
          'Uttarakhand': 'Forest / Mountain',
          'Jammu & Kashmir': 'Forest / Mountain',
          'Sikkim': 'Forest / Mountain',
          'Arunachal Pradesh': 'Forest / Mountain',
          'Manipur': 'Forest / Mountain',
          'Mizoram': 'Forest / Mountain',
          'Nagaland': 'Forest / Mountain',
          'Tripura': 'Forest / Mountain',
        },
        stateFacts: {
          'Punjab':
              'Fertile alluvial soil of the Indo-Gangetic plain — ideal for '
              'wheat and rice.',
          'Maharashtra':
              'Black soil (regur) of the Deccan trap — highly retentive of '
              'moisture, classic cotton soil.',
          'Rajasthan':
              'Arid/desert soil — sandy, saline in places, low in moisture '
              'and humus.',
          'Kerala':
              'Laterite soil — formed in high temperature and heavy rainfall; '
              'suited to cashew, tea and coffee on the slopes.',
        },
      ),
    ],
  );

  // ----------------------------------------------------------------------
  // Chapter 2 — Forest and Wildlife Resources
  // ----------------------------------------------------------------------
  static final _ch2 = Chapter(
    number: 2,
    title: 'Forest and Wildlife Resources',
    summary:
        'India is one of the world\'s biodiversity-rich nations. Forest cover '
        'varies hugely by region; protected areas conserve flora and fauna.',
    layers: [
      ThematicLayer(
        id: 'forest_cover',
        keyPoints: const [
          KeyPoint('India is one of the world\'s 17 mega-biodiverse '
              'countries.'),
          KeyPoint('The North-East and the Western Ghats have the densest '
              'forest cover.'),
          KeyPoint('Forests are classified as reserved, protected and '
              'unclassed forests.', minLevel: ContentLevel.core),
          KeyPoint('Forest cover is still below the National Forest Policy '
              'goal of 33% of land area.', minLevel: ContentLevel.advanced),
        ],
        title: 'Forest Cover (approx. band)',
        description:
            'Approximate share of state area under forest, grouped into bands. '
            'The North-East and parts of the Western Ghats are most forested.',
        type: LayerType.choropleth,
        legend: [
          LegendItem('Very high (>50%)', Color(0xFF1B5E20)),
          LegendItem('High (33–50%)', Color(0xFF388E3C)),
          LegendItem('Moderate (20–33%)', Color(0xFF81C784)),
          LegendItem('Low (10–20%)', Color(0xFFC8E6C9)),
          LegendItem('Very low (<10%)', Color(0xFFEFEBE9)),
        ],
        stateCategories: {
          'Mizoram': 'Very high (>50%)',
          'Arunachal Pradesh': 'Very high (>50%)',
          'Nagaland': 'Very high (>50%)',
          'Manipur': 'Very high (>50%)',
          'Meghalaya': 'Very high (>50%)',
          'Tripura': 'Very high (>50%)',
          'Goa': 'High (33–50%)',
          'Kerala': 'High (33–50%)',
          'Uttarakhand': 'High (33–50%)',
          'Chhattisgarh': 'High (33–50%)',
          'Assam': 'High (33–50%)',
          'Odisha': 'High (33–50%)',
          'Sikkim': 'High (33–50%)',
          'Madhya Pradesh': 'Moderate (20–33%)',
          'Jharkhand': 'Moderate (20–33%)',
          'Himachal Pradesh': 'Moderate (20–33%)',
          'Maharashtra': 'Moderate (20–33%)',
          'Karnataka': 'Moderate (20–33%)',
          'Andhra Pradesh': 'Moderate (20–33%)',
          'Tamil Nadu': 'Low (10–20%)',
          'West Bengal': 'Low (10–20%)',
          'Jammu & Kashmir': 'Low (10–20%)',
          'Bihar': 'Low (10–20%)',
          'Rajasthan': 'Very low (<10%)',
          'Punjab': 'Very low (<10%)',
          'Haryana': 'Very low (<10%)',
          'Gujarat': 'Very low (<10%)',
          'Uttar Pradesh': 'Very low (<10%)',
          'Delhi': 'Very low (<10%)',
        },
      ),
      ThematicLayer(
        id: 'parks',
        keyPoints: const [
          KeyPoint('National parks and sanctuaries protect endangered species '
              'and their habitats.'),
          KeyPoint('Gir is the only natural home of the Asiatic lion; '
              'Kaziranga shelters the one-horned rhino.'),
          KeyPoint('Project Tiger (1973) and Project Elephant are major '
              'conservation programmes.', minLevel: ContentLevel.core),
        ],
        title: 'National Parks & Reserves',
        description:
            'A selection of well-known protected areas conserving India\'s '
            'wildlife.',
        type: LayerType.markers,
        markers: [
          MapMarker('Sundarbans NP', 21.95, 88.90,
              note: 'West Bengal — Royal Bengal tiger, mangroves'),
          MapMarker('Gir NP', 21.12, 70.80,
              note: 'Gujarat — only home of the Asiatic lion'),
          MapMarker('Kaziranga NP', 26.58, 93.17,
              note: 'Assam — one-horned rhinoceros'),
          MapMarker('Ranthambore NP', 26.02, 76.50, note: 'Rajasthan — tigers'),
          MapMarker('Jim Corbett NP', 29.53, 78.77,
              note: 'Uttarakhand — India\'s oldest national park'),
          MapMarker('Bandipur NP', 11.66, 76.63,
              note: 'Karnataka — Nilgiri biosphere, elephants'),
          MapMarker('Periyar NP', 9.46, 77.24, note: 'Kerala — tiger reserve'),
          MapMarker('Simlipal NP', 21.62, 86.30,
              note: 'Odisha — biosphere reserve'),
          MapMarker('Nanda Devi BR', 30.42, 79.97,
              note: 'Uttarakhand — UNESCO biosphere reserve'),
        ],
      ),
    ],
  );

  // ----------------------------------------------------------------------
  // Chapter 3 — Water Resources
  // ----------------------------------------------------------------------
  static final _ch3 = Chapter(
    number: 3,
    title: 'Water Resources',
    summary:
        'Multi-purpose river projects provide irrigation, hydroelectricity, '
        'flood control and water supply. Nehru called dams the "temples of '
        'modern India".',
    layers: [
      ThematicLayer(
        id: 'projects',
        keyPoints: const [
          KeyPoint('Multi-purpose projects serve irrigation, power, flood '
              'control and water supply together.'),
          KeyPoint('Nehru called dams the "temples of modern India".'),
          KeyPoint('Bhakra-Nangal (Sutlej) and Hirakud (Mahanadi) are '
              'landmark projects.', minLevel: ContentLevel.core),
          KeyPoint('Large dams can submerge land and displace people — e.g. '
              'the Narmada Bachao Andolan.', minLevel: ContentLevel.advanced),
        ],
        title: 'Multi-purpose River Projects',
        description: 'Major dams and the rivers they harness.',
        type: LayerType.markers,
        markers: [
          MapMarker('Bhakra–Nangal', 31.41, 76.43,
              note: 'River Sutlej — Punjab/Himachal'),
          MapMarker('Hirakud', 21.57, 83.87,
              note: 'River Mahanadi — Odisha (one of the longest dams)'),
          MapMarker('Nagarjuna Sagar', 16.57, 79.31,
              note: 'River Krishna — Telangana/Andhra Pradesh'),
          MapMarker('Tungabhadra', 15.27, 76.33,
              note: 'River Tungabhadra — Karnataka/AP'),
          MapMarker('Sardar Sarovar', 21.83, 73.75,
              note: 'River Narmada — Gujarat'),
          MapMarker('Tehri Dam', 30.38, 78.48,
              note: 'River Bhagirathi — Uttarakhand (very tall dam)'),
          MapMarker('Damodar Valley', 23.79, 86.82,
              note: 'River Damodar — Jharkhand/West Bengal (DVC)'),
          MapMarker('Indira Gandhi Canal', 27.50, 72.50,
              note: 'Carries water into the Thar — Rajasthan'),
          MapMarker('Gandhi Sagar', 24.70, 75.55,
              note: 'River Chambal — Madhya Pradesh'),
        ],
      ),
    ],
  );

  // ----------------------------------------------------------------------
  // Chapter 4 — Agriculture
  // ----------------------------------------------------------------------
  static final _ch4 = Chapter(
    number: 4,
    title: 'Agriculture',
    summary:
        'Two-thirds of India depends on agriculture. Crops are grouped into '
        'rabi, kharif and zaid seasons; each major crop has a distinct '
        'geography.',
    layers: [
      ThematicLayer(
        id: 'rice',
        keyPoints: const [
          KeyPoint('Rice is a kharif crop needing high heat and heavy '
              'rainfall.'),
          KeyPoint('West Bengal, Punjab and Uttar Pradesh are leading '
              'producers.'),
          KeyPoint('Grown in plains and deltas; needs 100 cm+ rainfall or '
              'irrigation.', minLevel: ContentLevel.core),
        ],
        title: 'Major Rice Producers',
        description:
            'Rice is a kharif crop needing high temperature and rainfall; '
            'grown in plains and deltas.',
        type: LayerType.highlight,
        highlightColor: Color(0xFF2E7D32),
        highlightLabel: 'Major rice-growing state',
        highlightStates: {
          'West Bengal', 'Punjab', 'Uttar Pradesh', 'Andhra Pradesh',
          'Bihar', 'Tamil Nadu', 'Odisha', 'Assam', 'Chhattisgarh',
        },
      ),
      ThematicLayer(
        id: 'wheat',
        keyPoints: const [
          KeyPoint('Wheat is the main rabi crop of the north and '
              'north-west.'),
          KeyPoint('Punjab, Haryana and Uttar Pradesh lead, aided by the '
              'Green Revolution.'),
          KeyPoint('Needs a cool growing season and bright sunshine at '
              'ripening.', minLevel: ContentLevel.core),
        ],
        title: 'Major Wheat Producers',
        description:
            'Wheat is the main rabi crop of the north and north-west, needing '
            'cool growing season and bright sunshine at ripening.',
        type: LayerType.highlight,
        highlightColor: Color(0xFFC9A227),
        highlightLabel: 'Major wheat-growing state',
        highlightStates: {
          'Punjab', 'Haryana', 'Uttar Pradesh', 'Madhya Pradesh',
          'Rajasthan', 'Bihar',
        },
      ),
      ThematicLayer(
        id: 'sugarcane',
        keyPoints: const [
          KeyPoint('Sugarcane is a tropical/sub-tropical crop — the source of '
              'sugar, gur and khandsari.'),
          KeyPoint('Uttar Pradesh and Maharashtra are the top producers.'),
          KeyPoint('It is a long-duration crop needing hot, humid weather and '
              'plenty of water.', minLevel: ContentLevel.core),
        ],
        title: 'Major Sugarcane Producers',
        description:
            'A tropical/sub-tropical crop and the source of sugar, gur and '
            'khandsari.',
        type: LayerType.highlight,
        highlightColor: Color(0xFF6A8E2C),
        highlightLabel: 'Major sugarcane state',
        highlightStates: {
          'Uttar Pradesh', 'Maharashtra', 'Karnataka', 'Tamil Nadu',
          'Andhra Pradesh', 'Bihar',
        },
      ),
      ThematicLayer(
        id: 'tea',
        keyPoints: const [
          KeyPoint('Tea is a plantation crop grown on well-drained hill '
              'slopes.'),
          KeyPoint('Assam and the hills of West Bengal (Darjeeling) lead '
              'production.'),
          KeyPoint('Needs a warm, moist, frost-free climate with frequent '
              'showers.', minLevel: ContentLevel.core),
        ],
        title: 'Major Tea Producers',
        description:
            'A plantation crop thriving on hill slopes with deep, well-drained '
            'soil and warm, moist, frost-free climate.',
        type: LayerType.highlight,
        highlightColor: Color(0xFF1B7A5A),
        highlightLabel: 'Major tea-growing state',
        highlightStates: {
          'Assam', 'West Bengal', 'Tamil Nadu', 'Kerala', 'Himachal Pradesh',
        },
      ),
      ThematicLayer(
        id: 'coffee',
        keyPoints: const [
          KeyPoint('Indian coffee is mainly the Arabica variety, grown in the '
              'south.'),
          KeyPoint('Karnataka grows the bulk of India\'s coffee on the Western '
              'Ghats slopes.', minLevel: ContentLevel.core),
        ],
        title: 'Major Coffee Producers',
        description:
            'Indian coffee (Arabica) is grown on the Nilgiri slopes of the '
            'south.',
        type: LayerType.highlight,
        highlightColor: Color(0xFF8D5524),
        highlightLabel: 'Major coffee-growing state',
        highlightStates: {'Karnataka', 'Kerala', 'Tamil Nadu'},
      ),
      ThematicLayer(
        id: 'cotton',
        keyPoints: const [
          KeyPoint('Cotton is a kharif fibre crop of the black-soil Deccan.'),
          KeyPoint('Maharashtra and Gujarat are leading producers.'),
          KeyPoint('Needs high temperature, light rainfall and 210 frost-free '
              'days.', minLevel: ContentLevel.advanced),
        ],
        title: 'Major Cotton Producers',
        description:
            'A kharif fibre crop of the black-soil Deccan and the north-west.',
        type: LayerType.highlight,
        highlightColor: Color(0xFF455A64),
        highlightLabel: 'Major cotton-growing state',
        highlightStates: {
          'Maharashtra', 'Gujarat', 'Andhra Pradesh', 'Punjab',
          'Haryana', 'Madhya Pradesh', 'Karnataka',
        },
      ),
    ],
  );

  // ----------------------------------------------------------------------
  // Chapter 5 — Minerals and Energy Resources
  // ----------------------------------------------------------------------
  static final _ch5 = Chapter(
    number: 5,
    title: 'Minerals and Energy Resources',
    summary:
        'Minerals are the backbone of industry. The Chhotanagpur plateau '
        '(Jharkhand–Odisha–Chhattisgarh) is India\'s richest mineral belt.',
    layers: [
      ThematicLayer(
        id: 'iron_ore',
        keyPoints: const [
          KeyPoint('India has large reserves of high-grade haematite and '
              'magnetite.'),
          KeyPoint('Odisha, Jharkhand and Chhattisgarh dominate output.'),
          KeyPoint('Most iron ore lies in the mineral-rich Chhotanagpur '
              'plateau region.', minLevel: ContentLevel.core),
        ],
        title: 'Iron Ore Producers',
        description:
            'India has large reserves of high-grade haematite and magnetite.',
        type: LayerType.highlight,
        highlightColor: Color(0xFF8E4B3C),
        highlightLabel: 'Major iron-ore state',
        highlightStates: {
          'Odisha', 'Jharkhand', 'Chhattisgarh', 'Karnataka', 'Goa',
          'Maharashtra', 'Andhra Pradesh',
        },
      ),
      ThematicLayer(
        id: 'coal',
        keyPoints: const [
          KeyPoint('Coal is India\'s main source of thermal power and '
              'industrial energy.'),
          KeyPoint('Jharkhand and Odisha are the biggest producers.'),
          KeyPoint('Most coal occurs in Gondwana rocks of the eastern '
              'plateau.', minLevel: ContentLevel.core),
        ],
        title: 'Coal Producers',
        description:
            'Most coal occurs in Gondwana rocks of the eastern plateau, the '
            'main source of thermal power and metallurgical coke.',
        type: LayerType.highlight,
        highlightColor: Color(0xFF37474F),
        highlightLabel: 'Major coal state',
        highlightStates: {
          'Jharkhand', 'Odisha', 'Chhattisgarh', 'West Bengal',
          'Madhya Pradesh', 'Andhra Pradesh', 'Maharashtra',
        },
      ),
      ThematicLayer(
        id: 'bauxite',
        keyPoints: const [
          KeyPoint('Bauxite is the ore from which aluminium is extracted.'),
          KeyPoint('Odisha is the largest bauxite producer in India.'),
        ],
        title: 'Bauxite Producers',
        description: 'The ore from which aluminium is obtained.',
        type: LayerType.highlight,
        highlightColor: Color(0xFFB07AA1),
        highlightLabel: 'Major bauxite state',
        highlightStates: {
          'Odisha', 'Gujarat', 'Jharkhand', 'Chhattisgarh',
          'Maharashtra', 'Madhya Pradesh',
        },
      ),
      ThematicLayer(
        id: 'mica',
        keyPoints: const [
          KeyPoint('Mica is vital for the electrical and electronics industry '
              'because it insulates well.'),
          KeyPoint('Jharkhand, Bihar and Andhra Pradesh are key producers.'),
        ],
        title: 'Mica Producers',
        description:
            'India is a leading producer of mica, vital for the electrical '
            'and electronics industry.',
        type: LayerType.highlight,
        highlightColor: Color(0xFF9C6B30),
        highlightLabel: 'Major mica state',
        highlightStates: {
          'Jharkhand', 'Bihar', 'Andhra Pradesh', 'Rajasthan',
        },
      ),
      ThematicLayer(
        id: 'oil_gas',
        keyPoints: const [
          KeyPoint('Petroleum is used as fuel and as raw material for '
              'petrochemicals.'),
          KeyPoint('Mumbai High is India\'s largest oilfield; Digboi (Assam) '
              'is the oldest.'),
          KeyPoint('Oil occurs in anticlines and fault traps of sedimentary '
              'basins.', minLevel: ContentLevel.advanced),
        ],
        title: 'Oil & Gas Fields',
        description: 'Major petroleum and natural-gas producing locations.',
        type: LayerType.markers,
        markers: [
          MapMarker('Digboi', 27.39, 95.62,
              note: 'Assam — India\'s oldest oilfield'),
          MapMarker('Mumbai High', 19.50, 71.30,
              note: 'Offshore Arabian Sea — largest oilfield'),
          MapMarker('Ankleshwar', 21.63, 73.00, note: 'Gujarat oilfield'),
          MapMarker('Krishna–Godavari Basin', 16.30, 81.70,
              note: 'Andhra Pradesh — offshore gas'),
        ],
      ),
      ThematicLayer(
        id: 'nuclear',
        keyPoints: const [
          KeyPoint('Nuclear plants use uranium and thorium to generate '
              'electricity.'),
          KeyPoint('Tarapur (Maharashtra) was India\'s first atomic power '
              'station.', minLevel: ContentLevel.core),
        ],
        title: 'Nuclear Power Stations',
        description: 'Atomic power plants across India.',
        type: LayerType.markers,
        markers: [
          MapMarker('Tarapur', 19.83, 72.65, note: 'Maharashtra'),
          MapMarker('Kaiga', 14.86, 74.43, note: 'Karnataka'),
          MapMarker('Kalpakkam', 12.56, 80.17, note: 'Tamil Nadu'),
          MapMarker('Narora', 28.16, 78.41, note: 'Uttar Pradesh'),
          MapMarker('Kakrapar', 21.24, 73.35, note: 'Gujarat'),
          MapMarker('Rawatbhata', 24.87, 75.59, note: 'Rajasthan'),
        ],
      ),
    ],
  );

  // ----------------------------------------------------------------------
  // Chapter 6 — Manufacturing Industries
  // ----------------------------------------------------------------------
  static final _ch6 = Chapter(
    number: 6,
    title: 'Manufacturing Industries',
    summary:
        'Manufacturing converts raw materials into finished goods. Iron & '
        'steel is the "basic" industry; cotton textiles and IT are major '
        'employers.',
    layers: [
      ThematicLayer(
        id: 'steel',
        keyPoints: const [
          KeyPoint('Iron & steel is a "basic" industry — its product is raw '
              'material for others.'),
          KeyPoint('Jamshedpur (TISCO) was India\'s first integrated steel '
              'plant.'),
          KeyPoint('Most plants cluster in the Chhotanagpur belt, near coal '
              'and iron ore.', minLevel: ContentLevel.core),
        ],
        title: 'Iron & Steel Plants',
        description:
            'Most integrated steel plants lie in the Chhotanagpur belt, close '
            'to coal and iron ore.',
        type: LayerType.markers,
        markers: [
          MapMarker('Jamshedpur (TISCO)', 22.80, 86.18, note: 'Jharkhand'),
          MapMarker('Bhilai', 21.21, 81.43, note: 'Chhattisgarh'),
          MapMarker('Durgapur', 23.52, 87.31, note: 'West Bengal'),
          MapMarker('Rourkela', 22.26, 84.85, note: 'Odisha'),
          MapMarker('Bokaro', 23.67, 86.15, note: 'Jharkhand'),
          MapMarker('Burnpur (IISCO)', 23.68, 86.95, note: 'West Bengal'),
          MapMarker('Bhadravati', 13.85, 75.71,
              note: 'Karnataka (Vishweshvaraya)'),
          MapMarker('Salem', 11.66, 78.15, note: 'Tamil Nadu'),
          MapMarker('Vishakhapatnam', 17.69, 83.22, note: 'Andhra Pradesh'),
        ],
      ),
      ThematicLayer(
        id: 'cotton_mills',
        keyPoints: const [
          KeyPoint('Cotton textiles is among India\'s largest industries by '
              'employment.'),
          KeyPoint('Mumbai and Ahmedabad are historic cotton-mill cities.'),
          KeyPoint('It links farmers, ginning, spinning, weaving and exporters '
              'in one value chain.', minLevel: ContentLevel.core),
        ],
        title: 'Cotton Textile Centres',
        description:
            'India\'s largest industry by employment; concentrated where '
            'cotton, power and ports meet.',
        type: LayerType.markers,
        markers: [
          MapMarker('Mumbai', 19.08, 72.88, note: '"Cottonopolis" of India'),
          MapMarker('Ahmedabad', 23.03, 72.58, note: 'Gujarat'),
          MapMarker('Coimbatore', 11.02, 76.96,
              note: 'Tamil Nadu — "Manchester of South India"'),
          MapMarker('Kanpur', 26.45, 80.33, note: 'Uttar Pradesh'),
          MapMarker('Surat', 21.17, 72.83, note: 'Gujarat'),
        ],
      ),
      ThematicLayer(
        id: 'it_hubs',
        keyPoints: const [
          KeyPoint('IT & software is a fast-growing knowledge industry.'),
          KeyPoint('Bengaluru is called the "Silicon Valley of India".'),
          KeyPoint('IT hubs grow where skilled labour, connectivity and '
              'education meet.', minLevel: ContentLevel.core),
        ],
        title: 'IT & Software Hubs',
        description: 'Leading centres of information-technology industry.',
        type: LayerType.markers,
        markers: [
          MapMarker('Bengaluru', 12.97, 77.59,
              note: 'Karnataka — "Silicon Valley of India"'),
          MapMarker('Hyderabad', 17.39, 78.49, note: 'Telangana/AP'),
          MapMarker('Chennai', 13.08, 80.27, note: 'Tamil Nadu'),
          MapMarker('Pune', 18.52, 73.86, note: 'Maharashtra'),
          MapMarker('Noida', 28.54, 77.39, note: 'Uttar Pradesh'),
          MapMarker('Gurugram', 28.46, 77.03, note: 'Haryana'),
        ],
      ),
    ],
  );

  // ----------------------------------------------------------------------
  // Chapter 7 — Lifelines of National Economy
  // ----------------------------------------------------------------------
  static final _ch7 = Chapter(
    number: 7,
    title: 'Lifelines of National Economy',
    summary:
        'Transport and communication tie the economy together. Roadways, '
        'railways, ports and airports move people, goods and ideas.',
    layers: [
      ThematicLayer(
        id: 'ports',
        keyPoints: const [
          KeyPoint('India has 12 major ports handling most of its overseas '
              'trade.'),
          KeyPoint('Mumbai is the busiest port; JNPT is the largest container '
              'port.'),
          KeyPoint('Ports are gateways linking India to global sea routes.',
              minLevel: ContentLevel.core),
        ],
        title: 'Major Sea Ports',
        description:
            'India has 12 major ports handling the bulk of overseas trade.',
        type: LayerType.markers,
        markers: [
          MapMarker('Kandla (Deendayal)', 23.03, 70.22,
              note: 'Gujarat — tidal port'),
          MapMarker('Mumbai', 18.95, 72.84, note: 'Maharashtra — busiest'),
          MapMarker('JNPT (Nhava Sheva)', 18.95, 72.95,
              note: 'Maharashtra — container hub'),
          MapMarker('Marmagao', 15.40, 73.80, note: 'Goa — iron-ore exports'),
          MapMarker('New Mangalore', 12.92, 74.80, note: 'Karnataka'),
          MapMarker('Kochi', 9.97, 76.26, note: 'Kerala — natural harbour'),
          MapMarker('Tuticorin', 8.76, 78.13, note: 'Tamil Nadu'),
          MapMarker('Chennai', 13.08, 80.29,
              note: 'Tamil Nadu — oldest artificial port'),
          MapMarker('Vishakhapatnam', 17.69, 83.30,
              note: 'Andhra Pradesh — deepest landlocked port'),
          MapMarker('Paradip', 20.26, 86.67, note: 'Odisha'),
          MapMarker('Kolkata–Haldia', 22.03, 88.06,
              note: 'West Bengal — riverine port'),
        ],
      ),
      ThematicLayer(
        id: 'airports',
        keyPoints: const [
          KeyPoint('Air transport is the fastest but costliest mode of '
              'travel.'),
          KeyPoint('Delhi (IGI) is India\'s busiest airport.'),
        ],
        title: 'Major International Airports',
        description: 'Principal gateways for air traffic.',
        type: LayerType.markers,
        markers: [
          MapMarker('Delhi (IGI)', 28.56, 77.10, note: 'busiest in India'),
          MapMarker('Mumbai (CSMI)', 19.09, 72.87, note: 'Maharashtra'),
          MapMarker('Bengaluru (KIA)', 13.20, 77.71, note: 'Karnataka'),
          MapMarker('Chennai', 12.99, 80.17, note: 'Tamil Nadu'),
          MapMarker('Kolkata (NSCBI)', 22.65, 88.45, note: 'West Bengal'),
          MapMarker('Hyderabad (RGI)', 17.24, 78.43, note: 'Telangana/AP'),
        ],
      ),
      ThematicLayer(
        id: 'gq',
        keyPoints: const [
          KeyPoint('The Golden Quadrilateral links Delhi, Mumbai, Chennai and '
              'Kolkata by expressway.'),
          KeyPoint('It is built and maintained by the National Highways '
              'Authority of India (NHAI).', minLevel: ContentLevel.core),
          KeyPoint('North-South and East-West corridors complement the '
              'Quadrilateral.', minLevel: ContentLevel.advanced),
        ],
        title: 'Golden Quadrilateral',
        description:
            'Super-highways connecting Delhi–Mumbai–Chennai–Kolkata, the four '
            'mega-cities of India.',
        type: LayerType.highlight,
        highlightColor: Color(0xFFE6A700),
        highlightLabel: 'State on the Golden Quadrilateral corridor',
        highlightStates: {
          'Delhi', 'Haryana', 'Rajasthan', 'Gujarat', 'Maharashtra',
          'Karnataka', 'Andhra Pradesh', 'Tamil Nadu', 'Odisha',
          'West Bengal', 'Jharkhand', 'Bihar', 'Uttar Pradesh',
        },
      ),
      ThematicLayer(
        id: 'bengaluru_metro_wards',
        title: 'Bengaluru Metro: Compare Two Corporations',
        description: 'South has a mapped metro station in 18 of its 72 '
            'wards. West has one in 16 of its 112 wards. Which has the '
            'larger percentage? What percentage do they have together?',
        type: LayerType.markers,
        markers: [
          MapMarker('Bengaluru', 12.97, 77.59,
              note: 'City location. In the November 2026 station snapshot, '
                  '59 of the 369 mapped wards contain a station point.'),
        ],
        stateFacts: {
          'Karnataka': 'A station near a ward boundary can serve people '
              'on both sides. What else would you map to compare access?',
        },
        keyPoints: const [
          KeyPoint('South: 18 ÷ 72 = 25%. West: 16 ÷ 112 ≈ 14.3%.'),
          KeyPoint('Together, 34 of 184 wards contain a station point: '
              'about 18.5%. Adding the counts gives each ward equal weight.',
              minLevel: ContentLevel.core),
          KeyPoint('Ask learners to sketch a station beside a ward boundary. '
              'How would walking routes change their interpretation?',
              minLevel: ContentLevel.educator),
        ],
      ),
    ],
  );
}
