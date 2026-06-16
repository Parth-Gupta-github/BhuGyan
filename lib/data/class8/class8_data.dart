import 'package:flutter/material.dart';

import '../../models/chapter.dart';
import '../../models/user_profile.dart';
import '../../theme/app_theme.dart';

/// NCERT Class 8 Geography — "Resources and Development".
///
/// The textbook covers both the world and India. Because the app map is
/// India-only, every layer here is built from the INDIA-relevant content of
/// each chapter. Facts, figures and place names are taken from the textbook;
/// where the book lists examples without exact boundaries, the dominant or
/// textbook-named state is used. Figures are for learning, not statistics.
class Class8Data {
  static final List<Chapter> chapters = [
    _ch1,
    _ch2,
    _ch3,
    _ch4,
    _ch5,
    _ch6,
  ];

  // ----------------------------------------------------------------------
  // Chapter 1 — Resources
  // ----------------------------------------------------------------------
  static final _ch1 = Chapter(
    number: 1,
    title: 'Resources',
    summary:
        'Anything with utility and value is a resource. Resources are '
        'classified into natural (renewable / non-renewable), human made and '
        'human. Using resources carefully and saving them for the future is '
        'resource conservation, the heart of sustainable development.',
    layers: [
      ThematicLayer(
        id: 'resource_examples',
        title: 'Resources in the Book (India examples)',
        description:
            'Indian places the chapter actually mentions while explaining what '
            'a resource is and why conservation matters — from a town that '
            'must buy its water to a village hit by a landslide.',
        type: LayerType.markers,
        markers: [
          MapMarker('Amreli', 21.60, 71.22,
              note:
                  'Saurashtra town of about 1.25 lakh people that depends '
                  'entirely on buying water from nearby talukas — a "water '
                  'market".'),
          MapMarker('Pangi (Reckong Peo)', 31.54, 78.27,
              note:
                  'Village in Kinnaur, Himachal Pradesh, hit by a massive '
                  'landslide that damaged National Highway-22 — a case study '
                  'in resource and land hazards.'),
        ],
        keyPoints: const [
          KeyPoint('A resource is anything that can be used to satisfy a '
              'need — it must have utility and value.'),
          KeyPoint('People are the most important resource; their ideas and '
              'skills turn things into resources.', minLevel: ContentLevel.core),
          KeyPoint('Even renewable resources like water can become scarce if '
              'used carelessly, as in towns that must buy water.',
              minLevel: ContentLevel.core),
          KeyPoint('Sustainable development means meeting present needs '
              'without harming future generations.',
              minLevel: ContentLevel.advanced),
        ],
      ),
      ThematicLayer(
        id: 'resource_conservation',
        title: 'Conserving Renewable Resources',
        description:
            'The chapter warns that careless use can exhaust resources. These '
            'highlighted states show large stretches of India\'s most '
            'over-used renewable resources — water and forests — that need '
            'conservation, reuse and recycling.',
        type: LayerType.highlight,
        highlightColor: const Color(0xFF2E7D32),
        highlightLabel: 'Region where conserving water / forests is stressed',
        highlightStates: {
          'Rajasthan',
          'Gujarat',
          'Maharashtra',
          'Madhya Pradesh',
          'Chhattisgarh',
          'Jharkhand',
          'Odisha',
        },
        keyPoints: const [
          KeyPoint('Conserving resources means using them carefully and '
              'giving them time to renew.'),
          KeyPoint('Each person can help by reducing consumption, reusing and '
              'recycling things.'),
          KeyPoint('Balancing the use of resources with saving them for the '
              'future is sustainable development.',
              minLevel: ContentLevel.core),
        ],
      ),
    ],
  );

  // ----------------------------------------------------------------------
  // Chapter 2 — Land, Soil, Water, Natural Vegetation and Wildlife
  // ----------------------------------------------------------------------
  static final _ch2 = Chapter(
    number: 2,
    title: 'Land, Soil, Water, Natural Vegetation and Wildlife',
    summary:
        'Differences in land, soil, water, vegetation and wildlife make '
        'places differ. The book notes that in India soils may be alluvial, '
        'black, red, laterite, desertic or mountain soil, and that national '
        'parks, sanctuaries and biosphere reserves protect our wildlife.',
    layers: [
      ThematicLayer(
        id: 'soil_types',
        title: 'Soil Types of India',
        description:
            'The chapter lists India\'s soils as alluvial, black, red, '
            'laterite, desertic and mountain soil. Each state is shaded by its '
            'dominant soil (simplified for learning).',
        type: LayerType.choropleth,
        legend: [
          LegendItem('Alluvial', AppTheme.categorical[0]),
          LegendItem('Black', AppTheme.categorical[7]),
          LegendItem('Red', AppTheme.categorical[3]),
          LegendItem('Laterite', AppTheme.categorical[1]),
          LegendItem('Desertic', AppTheme.categorical[6]),
          LegendItem('Mountain', AppTheme.categorical[2]),
        ],
        stateCategories: {
          'Punjab': 'Alluvial',
          'Haryana': 'Alluvial',
          'Delhi': 'Alluvial',
          'Chandigarh': 'Alluvial',
          'Uttar Pradesh': 'Alluvial',
          'Bihar': 'Alluvial',
          'West Bengal': 'Alluvial',
          'Assam': 'Alluvial',
          'Maharashtra': 'Black',
          'Madhya Pradesh': 'Black',
          'Gujarat': 'Black',
          'Chhattisgarh': 'Red',
          'Jharkhand': 'Red',
          'Odisha': 'Red',
          'Andhra Pradesh': 'Red',
          'Tamil Nadu': 'Red',
          'Karnataka': 'Red',
          'Kerala': 'Laterite',
          'Goa': 'Laterite',
          'Meghalaya': 'Laterite',
          'Rajasthan': 'Desertic',
          'Jammu & Kashmir': 'Mountain',
          'Himachal Pradesh': 'Mountain',
          'Uttarakhand': 'Mountain',
          'Sikkim': 'Mountain',
          'Arunachal Pradesh': 'Mountain',
          'Manipur': 'Mountain',
          'Mizoram': 'Mountain',
          'Nagaland': 'Mountain',
          'Tripura': 'Mountain',
        },
        stateFacts: {
          'Punjab':
              'Fertile alluvial soil of the northern plains — supports two '
              'crops a year such as wheat and rice.',
          'Maharashtra':
              'Black soil of the Deccan — retains moisture and is well suited '
              'to cotton.',
          'Rajasthan':
              'Desertic (sandy) soil — dry, low in moisture, with sparse '
              'vegetation.',
          'Kerala':
              'Laterite soil — formed in high temperature and heavy rainfall.',
        },
        keyPoints: const [
          KeyPoint('Soil is the thin grainy layer covering the earth; it takes '
              'hundreds of years to make just one centimetre.'),
          KeyPoint('In India soils may be alluvial, black, red, laterite, '
              'desertic or mountain soil.'),
          KeyPoint('Parent rock and climate are the major factors of soil '
              'formation.', minLevel: ContentLevel.core),
          KeyPoint('Soil erosion is checked by mulching, contour barriers, '
              'terrace farming and shelter belts.',
              minLevel: ContentLevel.advanced),
        ],
      ),
      ThematicLayer(
        id: 'wildlife',
        title: 'Wildlife & Conservation',
        description:
            'The book says national parks, wildlife sanctuaries and biosphere '
            'reserves protect our vegetation and wildlife. These are protected '
            'areas and species the chapter actually names.',
        type: LayerType.markers,
        markers: [
          MapMarker('Kaziranga National Park', 26.58, 93.17,
              note:
                  'Assam — shown in the chapter with a herd of elephants; '
                  'famous habitat in the humid north-east.'),
          MapMarker('Great Nicobar', 7.00, 93.83,
              note:
                  'Andaman & Nicobar — the book pictures the loss of '
                  'rainforest here after the tsunami.'),
          MapMarker('Brahma Kamal (Himalaya)', 30.73, 79.07,
              note:
                  'A Himalayan medicinal herb shown in the chapter; grows in '
                  'the mountains of Uttarakhand.'),
          MapMarker('North-East bamboo belt', 25.57, 91.88,
              note:
                  'Eastern and north-eastern humid India where bamboo grows '
                  'in plenty (used for baskets, lamp shades, chairs).'),
        ],
        keyPoints: const [
          KeyPoint('Plants and animals are valuable resources that keep the '
              'ecosystem in balance.'),
          KeyPoint('National parks, wildlife sanctuaries and biosphere '
              'reserves protect our wildlife.'),
          KeyPoint('In India it is illegal to kill lions, tigers, deer, great '
              'Indian bustards and peacocks.', minLevel: ContentLevel.core),
          KeyPoint('Poaching, deforestation, forest fires and landslides push '
              'species towards extinction; CITES bans trade in many of them.',
              minLevel: ContentLevel.advanced),
        ],
      ),
      ThematicLayer(
        id: 'overpopulated_plain',
        title: 'A Densely Settled Plain',
        description:
            'The chapter\'s exercise calls the Ganga–Brahmaputra plain of '
            'India an over-populated region — fertile land and water draw '
            'large numbers of people here.',
        type: LayerType.highlight,
        highlightColor: const Color(0xFFB07AA1),
        highlightLabel: 'Ganga–Brahmaputra plain (densely settled)',
        highlightStates: {
          'Punjab',
          'Haryana',
          'Delhi',
          'Uttar Pradesh',
          'Bihar',
          'West Bengal',
          'Assam',
        },
        keyPoints: const [
          KeyPoint('Plains and river valleys offer good land for farming, so '
              'they are densely populated.'),
          KeyPoint('The Ganga–Brahmaputra plain of India is an over-populated '
              'region.', minLevel: ContentLevel.core),
        ],
      ),
    ],
  );

  // ----------------------------------------------------------------------
  // Chapter 3 — Mineral and Power Resources
  // ----------------------------------------------------------------------
  static final _ch3 = Chapter(
    number: 3,
    title: 'Mineral and Power Resources',
    summary:
        'Minerals are non-renewable and unevenly distributed. Power resources '
        'are conventional (firewood, coal, petroleum, gas, hydel) or '
        'non-conventional (solar, wind, nuclear, geothermal, tidal). The book '
        'names many Indian sites for each.',
    layers: [
      ThematicLayer(
        id: 'fossil_fuels',
        title: 'Conventional Energy Sites',
        description:
            'India\'s coal, petroleum and natural-gas locations exactly as '
            'named in the chapter — coal is "buried sunshine", petroleum the '
            '"black gold".',
        type: LayerType.markers,
        markers: [
          MapMarker('Jharia–Dhanbad–Bokaro', 23.75, 86.42,
              note:
                  'Jharkhand — coal areas of India (with Raniganj nearby in '
                  'West Bengal).'),
          MapMarker('Digboi', 27.39, 95.62,
              note: 'Assam — a leading petroleum producer named in the book.'),
          MapMarker('Bombay High', 19.50, 71.30,
              note: 'Offshore Mumbai — petroleum and offshore natural gas.'),
          MapMarker('Krishna–Godavari Delta', 16.30, 81.70,
              note:
                  'Andhra Pradesh — petroleum from the deltas and natural gas '
                  'resources.'),
          MapMarker('Jaisalmer', 26.92, 70.91,
              note: 'Rajasthan — natural gas resource named in the chapter.'),
          MapMarker('Tripura gas fields', 23.84, 91.28,
              note: 'Tripura — natural gas resource named in the chapter.'),
        ],
        keyPoints: const [
          KeyPoint('Conventional sources have been used for a long time — '
              'firewood and fossil fuels (coal, petroleum, natural gas).'),
          KeyPoint('Electricity made from coal is called thermal power; coal '
              'is called "buried sunshine".', minLevel: ContentLevel.core),
          KeyPoint('Petroleum is drilled from oil fields and refined into '
              'diesel, petrol, kerosene, wax and plastics — it is "black '
              'gold".', minLevel: ContentLevel.core),
        ],
      ),
      ThematicLayer(
        id: 'power_stations',
        title: 'Hydel & Nuclear Power Stations',
        description:
            'Hydel and nuclear power stations of India named in the chapter, '
            'plus the uranium- and thorium-bearing regions that fuel them.',
        type: LayerType.markers,
        markers: [
          MapMarker('Bhakra Nangal', 31.41, 76.43,
              note: 'Punjab/Himachal — hydel power project on the Sutlej.'),
          MapMarker('Gandhi Sagar', 24.70, 75.55,
              note: 'Madhya Pradesh — hydel power on the Chambal.'),
          MapMarker('Nagarjunsagar', 16.57, 79.31,
              note: 'Andhra Pradesh — hydel power on the Krishna.'),
          MapMarker('Damodar Valley', 23.79, 86.82,
              note: 'Jharkhand/West Bengal — hydel power projects.'),
          MapMarker('Salal Project', 33.14, 74.81,
              note: 'Jammu & Kashmir — hydroelectric project shown in book.'),
          MapMarker('Kalpakkam', 12.56, 80.17,
              note: 'Tamil Nadu — nuclear power station.'),
          MapMarker('Tarapur', 19.83, 72.65,
              note: 'Maharashtra — nuclear power station.'),
          MapMarker('Rana Pratap Sagar (Kota)', 24.92, 75.59,
              note: 'Rajasthan — nuclear power station near Kota.'),
          MapMarker('Narora', 28.16, 78.41,
              note: 'Uttar Pradesh — nuclear power station.'),
          MapMarker('Kaiga', 14.86, 74.43,
              note: 'Karnataka — nuclear power station.'),
        ],
        keyPoints: const [
          KeyPoint('Hydel power uses water stored in dams to turn turbines '
              'and make electricity.'),
          KeyPoint('Nuclear power comes from uranium and thorium; India has '
              'uranium in Rajasthan and Jharkhand.', minLevel: ContentLevel.core),
          KeyPoint('Thorium is found in large quantities in the monazite '
              'sands of Kerala.', minLevel: ContentLevel.advanced),
        ],
      ),
      ThematicLayer(
        id: 'non_conventional',
        title: 'Non-conventional Energy in India',
        description:
            'Clean, renewable alternatives the chapter highlights with Indian '
            'examples — geothermal hot springs and a tidal-energy site.',
        type: LayerType.markers,
        markers: [
          MapMarker('Manikaran', 32.03, 77.35,
              note: 'Himachal Pradesh — geothermal energy from hot springs.'),
          MapMarker('Puga Valley', 33.22, 78.32,
              note: 'Ladakh region — geothermal energy site named in book.'),
          MapMarker('Gulf of Kachchh', 22.60, 69.50,
              note: 'Gujarat — huge tidal mill farms (tidal energy).'),
        ],
        keyPoints: const [
          KeyPoint('Non-conventional sources — solar, wind, tidal — are '
              'renewable and cleaner than fossil fuels.'),
          KeyPoint('Geothermal energy is heat from inside the earth; in India '
              'it is tapped at Manikaran and the Puga Valley.',
              minLevel: ContentLevel.core),
          KeyPoint('Tidal energy is harnessed by dams at narrow sea openings, '
              'as at the Gulf of Kachchh.', minLevel: ContentLevel.advanced),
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
        'Agriculture is a primary activity on which two-thirds of India still '
        'depends. Farming is subsistence (intensive / primitive) or '
        'commercial (grain, mixed, plantation). The book names where shifting '
        'cultivation, nomadic herding and plantation crops occur in India.',
    layers: [
      ThematicLayer(
        id: 'farming_types',
        title: 'Types of Farming in India',
        description:
            'Where the textbook places India\'s farming types: jhumming '
            '(shifting cultivation) in the north-east, nomadic herding in the '
            'dry north-west, and intensive subsistence rice farming in the '
            'wet, crowded plains.',
        type: LayerType.choropleth,
        legend: const [
          LegendItem('Shifting (Jhumming)', Color(0xFF59A14F)),
          LegendItem('Nomadic Herding', Color(0xFFEDC948)),
          LegendItem('Intensive Subsistence', Color(0xFF4E79A7)),
        ],
        stateCategories: {
          'Arunachal Pradesh': 'Shifting (Jhumming)',
          'Nagaland': 'Shifting (Jhumming)',
          'Manipur': 'Shifting (Jhumming)',
          'Mizoram': 'Shifting (Jhumming)',
          'Meghalaya': 'Shifting (Jhumming)',
          'Tripura': 'Shifting (Jhumming)',
          'Assam': 'Shifting (Jhumming)',
          'Rajasthan': 'Nomadic Herding',
          'Jammu & Kashmir': 'Nomadic Herding',
          'Uttar Pradesh': 'Intensive Subsistence',
          'Bihar': 'Intensive Subsistence',
          'West Bengal': 'Intensive Subsistence',
          'Punjab': 'Intensive Subsistence',
        },
        stateFacts: {
          'Mizoram':
              'Jhumming — a plot is cleared by slash and burn, cropped, then '
              'left to recover.',
          'Rajasthan':
              'Nomadic herding — herders move with sheep, camel and goats in '
              'search of fodder and water.',
          'West Bengal':
              'Intensive subsistence farming of rice; two to three crops a '
              'year in the favourable climate.',
        },
        keyPoints: const [
          KeyPoint('Subsistence farming feeds the farmer\'s own family; '
              'commercial farming grows crops for sale.'),
          KeyPoint('Shifting cultivation (slash and burn) is called jhumming '
              'in North-East India.'),
          KeyPoint('Nomadic herding is practised in dry parts of India like '
              'Rajasthan and Jammu & Kashmir.', minLevel: ContentLevel.core),
          KeyPoint('Intensive subsistence farming grows rice and more than '
              'one crop a year on small plots in the crowded monsoon plains.',
              minLevel: ContentLevel.advanced),
        ],
      ),
      ThematicLayer(
        id: 'food_crops',
        title: 'Rice & Wheat Belts',
        description:
            'The two staple food crops the chapter describes for India: rice '
            'needs heat, humidity and rainfall; wheat is grown in winter in '
            'well-drained loamy soil.',
        type: LayerType.highlight,
        highlightColor: const Color(0xFF2E7D32),
        highlightLabel: 'Major rice / wheat region',
        highlightStates: {
          'West Bengal',
          'Punjab',
          'Haryana',
          'Uttar Pradesh',
          'Bihar',
          'Tamil Nadu',
          'Andhra Pradesh',
        },
        stateFacts: {
          'West Bengal':
              'Two to three rice crops a year in favourable climate (like '
              'Bangladesh nearby).',
          'Punjab': 'Wheat grown in winter on fertile well-drained land.',
        },
        keyPoints: const [
          KeyPoint('Rice needs high temperature, high humidity and rainfall '
              'and grows best in clayey alluvial soil.'),
          KeyPoint('India is the second largest rice producer after China.',
              minLevel: ContentLevel.core),
          KeyPoint('Wheat needs moderate temperature and rainfall and bright '
              'sunshine at harvest; in India it is grown in winter.',
              minLevel: ContentLevel.core),
        ],
      ),
      ThematicLayer(
        id: 'plantation_crops',
        title: 'Plantation Crops (Tea & Coffee)',
        description:
            'Plantation farming grows a single crop on hill slopes with much '
            'labour and capital. The book names tea and coffee as Indian '
            'plantation crops.',
        type: LayerType.highlight,
        highlightColor: const Color(0xFF1B7A5A),
        highlightLabel: 'Major tea / coffee plantation state',
        highlightStates: {
          'Assam',
          'West Bengal',
          'Kerala',
          'Karnataka',
          'Tamil Nadu',
        },
        keyPoints: const [
          KeyPoint('In plantation farming a single crop like tea, coffee or '
              'rubber is grown with much labour and capital.'),
          KeyPoint('Tea is a beverage crop grown on plantations; India is '
              'among the best tea producers in the world.',
              minLevel: ContentLevel.core),
          KeyPoint('Coffee needs warm wet climate and hill slopes; India is a '
              'leading producer after Brazil and Colombia.',
              minLevel: ContentLevel.advanced),
        ],
      ),
    ],
  );

  // ----------------------------------------------------------------------
  // Chapter 5 — Industries
  // ----------------------------------------------------------------------
  static final _ch5 = Chapter(
    number: 5,
    title: 'Industries',
    summary:
        'Industry turns raw materials into more valuable goods. Industries are '
        'classified by raw material (agro / mineral / marine / forest based), '
        'size and ownership. The book names India\'s steel and textile '
        'centres and its major industrial regions.',
    layers: [
      ThematicLayer(
        id: 'steel_centres',
        title: 'Iron & Steel Centres',
        description:
            'Iron and steel is the "backbone of modern industry" — a mineral '
            'based industry. These are the steel centres the chapter names, '
            'most clustered near coal and iron ore in the east.',
        type: LayerType.markers,
        markers: [
          MapMarker('Jamshedpur (TISCO)', 22.80, 86.18,
              note:
                  'Jharkhand — first iron and steel plant (TISCO, 1907 at '
                  'Sakchi), most conveniently situated.'),
          MapMarker('Bhilai', 21.21, 81.43, note: 'Chhattisgarh — steel centre.'),
          MapMarker('Durgapur', 23.52, 87.31, note: 'West Bengal — steel centre.'),
          MapMarker('Burnpur', 23.68, 86.95, note: 'West Bengal — steel centre.'),
          MapMarker('Rourkela', 22.26, 84.85, note: 'Odisha — steel centre.'),
          MapMarker('Bokaro', 23.67, 86.15, note: 'Jharkhand — steel centre.'),
          MapMarker('Bhadravati', 13.85, 75.71,
              note: 'Karnataka — steel centre using local resources.'),
          MapMarker('Vijay Nagar', 15.18, 76.42,
              note: 'Karnataka — steel centre using local resources.'),
          MapMarker('Vishakhapatnam', 17.69, 83.22,
              note: 'Andhra Pradesh — steel centre.'),
          MapMarker('Salem', 11.66, 78.15, note: 'Tamil Nadu — steel centre.'),
        ],
        keyPoints: const [
          KeyPoint('Mineral based industries use mineral ores; iron and steel '
              'is the backbone of modern industry.'),
          KeyPoint('Inputs are iron ore, coal and limestone, which are smelted '
              'in a blast furnace into steel.', minLevel: ContentLevel.core),
          KeyPoint('Bhilai, Durgapur, Burnpur, Jamshedpur, Rourkela and Bokaro '
              'lie across West Bengal, Jharkhand, Odisha and Chhattisgarh.',
              minLevel: ContentLevel.advanced),
        ],
      ),
      ThematicLayer(
        id: 'textile_centres',
        title: 'Cotton Textile Centres',
        description:
            'Cotton textile is an agro based industry. The chapter names '
            'Mumbai (first mill 1854), Ahmedabad (the "Manchester of India") '
            'and many other Indian centres.',
        type: LayerType.markers,
        markers: [
          MapMarker('Mumbai', 19.08, 72.88,
              note:
                  'Maharashtra — first successful mechanised textile mill '
                  '(1854); warm moist climate and a port.'),
          MapMarker('Ahmedabad', 23.03, 72.58,
              note:
                  'Gujarat — on the Sabarmati; the "Manchester of India", '
                  'close to cotton-growing areas.'),
          MapMarker('Coimbatore', 11.02, 76.96, note: 'Tamil Nadu — textile centre.'),
          MapMarker('Chennai', 13.08, 80.27, note: 'Tamil Nadu — textile centre.'),
          MapMarker('Kanpur', 26.45, 80.33, note: 'Uttar Pradesh — textile centre.'),
          MapMarker('Kolkata', 22.57, 88.36,
              note: 'West Bengal — textile centre (Fort Gloster mill, 1818).'),
          MapMarker('Ludhiana', 30.90, 75.85, note: 'Punjab — textile centre.'),
          MapMarker('Panipat', 29.39, 76.97, note: 'Haryana — textile centre.'),
          MapMarker('Puducherry', 11.91, 79.81, note: 'Puducherry — textile centre.'),
        ],
        keyPoints: const [
          KeyPoint('Agro based industries use plant and animal products; '
              'cotton textile is one of the oldest industries.'),
          KeyPoint('The first mechanised cotton mill came up in Mumbai in '
              '1854; Ahmedabad is the "Manchester of India".',
              minLevel: ContentLevel.core),
          KeyPoint('The industry first grew in Maharashtra and Gujarat due to '
              'humid climate, then spread as humidity could be made '
              'artificially.', minLevel: ContentLevel.advanced),
        ],
      ),
      ThematicLayer(
        id: 'industrial_regions',
        title: 'Industrial Regions of India',
        description:
            'The chapter lists India\'s industrial regions — clusters of '
            'industries that share the benefits of being close together. '
            'States covered by those named clusters are highlighted.',
        type: LayerType.highlight,
        highlightColor: const Color(0xFFF28E2B),
        highlightLabel: 'State within a named industrial region',
        highlightStates: {
          'Maharashtra',
          'Karnataka',
          'Tamil Nadu',
          'West Bengal',
          'Gujarat',
          'Jharkhand',
          'Andhra Pradesh',
          'Haryana',
          'Delhi',
          'Uttar Pradesh',
          'Kerala',
        },
        stateFacts: {
          'Maharashtra': 'Part of the Mumbai-Pune industrial cluster.',
          'Jharkhand': 'Part of the Chottanagpur industrial belt.',
          'Gujarat': 'Part of the Ahmedabad-Baroda industrial region.',
        },
        keyPoints: const [
          KeyPoint('An industrial region forms when many industries locate '
              'close together and share benefits.'),
          KeyPoint('Named regions include Mumbai-Pune, Bangalore-Tamil Nadu, '
              'Hugli, Ahmedabad-Baroda and the Chottanagpur belt.',
              minLevel: ContentLevel.core),
          KeyPoint('The Bhopal gas tragedy (1984) at the Union Carbide '
              'pesticide factory shows why industries need safety measures.',
              minLevel: ContentLevel.advanced),
        ],
      ),
    ],
  );

  // ----------------------------------------------------------------------
  // Chapter 6 — Human Resources
  // ----------------------------------------------------------------------
  static final _ch6 = Chapter(
    number: 6,
    title: 'Human Resources',
    summary:
        'People are a nation\'s greatest resource. Population is spread very '
        'unevenly: topography, climate, soil, water and minerals plus social, '
        'cultural and economic factors decide where people live. India\'s '
        'average density is 382 persons per square km.',
    layers: [
      ThematicLayer(
        id: 'population_density',
        title: 'Where People Live (Density)',
        description:
            'The chapter explains uneven population distribution. Fertile, '
            'well-watered plains are crowded; deserts, high mountains and '
            'dense forests are sparsely settled. States are banded by relative '
            'density (simplified).',
        type: LayerType.choropleth,
        legend: const [
          LegendItem('Very High', Color(0xFFE15759)),
          LegendItem('High', Color(0xFFF28E2B)),
          LegendItem('Moderate', Color(0xFFEDC948)),
          LegendItem('Low (sparse)', Color(0xFF76B7B2)),
        ],
        stateCategories: {
          'Bihar': 'Very High',
          'West Bengal': 'Very High',
          'Uttar Pradesh': 'Very High',
          'Delhi': 'Very High',
          'Punjab': 'High',
          'Haryana': 'High',
          'Kerala': 'High',
          'Tamil Nadu': 'High',
          'Maharashtra': 'Moderate',
          'Gujarat': 'Moderate',
          'Andhra Pradesh': 'Moderate',
          'Karnataka': 'Moderate',
          'Assam': 'Moderate',
          'Jharkhand': 'Moderate',
          'Odisha': 'Moderate',
          'Madhya Pradesh': 'Moderate',
          'Rajasthan': 'Low (sparse)',
          'Chhattisgarh': 'Low (sparse)',
          'Jammu & Kashmir': 'Low (sparse)',
          'Himachal Pradesh': 'Low (sparse)',
          'Uttarakhand': 'Low (sparse)',
          'Sikkim': 'Low (sparse)',
          'Arunachal Pradesh': 'Low (sparse)',
          'Nagaland': 'Low (sparse)',
          'Manipur': 'Low (sparse)',
          'Mizoram': 'Low (sparse)',
          'Meghalaya': 'Low (sparse)',
          'Tripura': 'Low (sparse)',
        },
        stateFacts: {
          'Bihar':
              'Part of the Ganga plains — among the most densely populated '
              'areas of the world.',
          'Rajasthan':
              'The Sahara-like desert and dry climate keep population sparse.',
          'Arunachal Pradesh':
              'Rugged mountains and thick forests mean very few people.',
        },
        keyPoints: const [
          KeyPoint('Population density is the number of people living in a '
              'unit area, usually per square km.'),
          KeyPoint('India\'s average density of population is 382 persons per '
              'square km.', minLevel: ContentLevel.core),
          KeyPoint('The Ganga plains are among the most densely populated '
              'areas of the world; mountains and deserts are sparse.',
              minLevel: ContentLevel.core),
        ],
      ),
      ThematicLayer(
        id: 'population_attractors',
        title: 'What Draws People (India examples)',
        description:
            'The chapter gives Indian examples of social, cultural and '
            'economic factors that attract people: good facilities (Pune), '
            'religious importance (Varanasi) and jobs (Mumbai).',
        type: LayerType.markers,
        markers: [
          MapMarker('Pune', 18.52, 73.86,
              note:
                  'Social factor — better housing, education and health '
                  'facilities attract people.'),
          MapMarker('Varanasi', 25.32, 82.97,
              note:
                  'Cultural factor — religious and cultural significance '
                  'draws people.'),
          MapMarker('Mumbai', 19.08, 72.88,
              note:
                  'Economic factor — industries provide jobs, making it '
                  'densely populated.'),
        ],
        keyPoints: const [
          KeyPoint('Healthy, educated and motivated people are the ultimate '
              'resource of a nation.'),
          KeyPoint('Social (Pune), cultural (Varanasi) and economic (Mumbai) '
              'factors all pull people to an area.', minLevel: ContentLevel.core),
          KeyPoint('India\'s population pyramid is broad at the base, meaning '
              'a young and expanding labour force.',
              minLevel: ContentLevel.advanced),
        ],
      ),
    ],
  );
}
