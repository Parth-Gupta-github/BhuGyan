import 'package:flutter/material.dart';

import '../../models/chapter.dart';
import '../../models/user_profile.dart';
import '../../theme/app_theme.dart';

/// NCERT Class 12 Geography — "Fundamentals of Human Geography".
///
/// This is a WORLD / conceptual human-geography textbook, but the BhuGyan map
/// is INDIA-only. So each chapter's concepts are anchored to genuine Indian
/// examples and patterns so the ideas can be mapped on the states of India.
/// Figures (Census 2011 density, HDI-type rankings, port traffic, industrial
/// and IT hubs) are used for educational mapping and exam preparation, not as
/// live statistics. State assignments are simplified to the dominant or most
/// notable case. The UI rebuilds automatically when layers change.
class Class12Data {
  static final List<Chapter> chapters = [
    _ch1,
    _ch2,
    _ch3,
    _ch4,
    _ch5,
    _ch6,
    _ch7,
    _ch8,
  ];

  // ----------------------------------------------------------------------
  // Chapter 1 — Human Geography: Nature and Scope
  // ----------------------------------------------------------------------
  static final _ch1 = Chapter(
    number: 1,
    title: 'Human Geography: Nature and Scope',
    summary:
        'Human geography studies the inter-relationship between the physical '
        'environment and the socio-cultural environment created by humans. '
        'Early societies adapted to nature (environmental determinism); with '
        'better technology they created possibilities (possibilism); Griffith '
        'Taylor\'s neo-determinism ("stop and go determinism") is the middle '
        'path. India shows the full range — from forest tribes living with '
        'nature to humanised metropolitan landscapes.',
    layers: [
      ThematicLayer(
        id: 'human_environment_adaptation',
        keyPoints: const [
          KeyPoint('Human geography studies the relationship between human '
              'societies and the earth\'s surface (Ratzel, Semple, Vidal de la '
              'Blache).'),
          KeyPoint('Environmental determinism — primitive societies with low '
              'technology adapt to nature; possibilism — humans create '
              'possibilities from nature\'s resources.',
              minLevel: ContentLevel.core),
          KeyPoint('Griffith Taylor\'s neo-determinism (stop-and-go '
              'determinism) is the "Madhyam Marg": humans conquer nature by '
              'obeying it, developing only within ecological limits.',
              minLevel: ContentLevel.advanced),
          KeyPoint('Free-run development by industrial economies caused the '
              'greenhouse effect, ozone depletion, global warming and '
              'receding glaciers.', minLevel: ContentLevel.advanced),
        ],
        title: 'Naturalised vs Humanised Landscapes',
        description:
            'Indian regions grouped by their dominant human–environment '
            'relationship: forest/tribal regions still close to "Mother '
            'Nature", transitional adapting regions, and heavily humanised '
            'industrial-urban regions bearing the imprint of technology.',
        type: LayerType.choropleth,
        legend: [
          const LegendItem(
              'Naturalised (forest/tribal, adapting)', Color(0xFF1B5E20)),
          const LegendItem('Transitional (agrarian)', Color(0xFF66BB6A)),
          LegendItem('Humanised (industrial-urban)', AppTheme.categorical[0]),
        ],
        stateCategories: {
          'Chhattisgarh': 'Naturalised (forest/tribal, adapting)',
          'Jharkhand': 'Naturalised (forest/tribal, adapting)',
          'Odisha': 'Naturalised (forest/tribal, adapting)',
          'Arunachal Pradesh': 'Naturalised (forest/tribal, adapting)',
          'Nagaland': 'Naturalised (forest/tribal, adapting)',
          'Mizoram': 'Naturalised (forest/tribal, adapting)',
          'Manipur': 'Naturalised (forest/tribal, adapting)',
          'Meghalaya': 'Naturalised (forest/tribal, adapting)',
          'Tripura': 'Naturalised (forest/tribal, adapting)',
          'Sikkim': 'Naturalised (forest/tribal, adapting)',
          'Andaman & Nicobar': 'Naturalised (forest/tribal, adapting)',
          'Madhya Pradesh': 'Transitional (agrarian)',
          'Bihar': 'Transitional (agrarian)',
          'Uttar Pradesh': 'Transitional (agrarian)',
          'Rajasthan': 'Transitional (agrarian)',
          'Assam': 'Transitional (agrarian)',
          'Uttarakhand': 'Transitional (agrarian)',
          'Himachal Pradesh': 'Transitional (agrarian)',
          'Jammu & Kashmir': 'Transitional (agrarian)',
          'Kerala': 'Transitional (agrarian)',
          'Andhra Pradesh': 'Transitional (agrarian)',
          'Maharashtra': 'Humanised (industrial-urban)',
          'Gujarat': 'Humanised (industrial-urban)',
          'Tamil Nadu': 'Humanised (industrial-urban)',
          'Karnataka': 'Humanised (industrial-urban)',
          'West Bengal': 'Humanised (industrial-urban)',
          'Haryana': 'Humanised (industrial-urban)',
          'Punjab': 'Humanised (industrial-urban)',
          'Delhi': 'Humanised (industrial-urban)',
          'Chandigarh': 'Humanised (industrial-urban)',
          'Goa': 'Humanised (industrial-urban)',
          'Puducherry': 'Humanised (industrial-urban)',
        },
        stateFacts: {
          'Chhattisgarh':
              'The Abujh Maad area (story of Benda) — tribes still practise '
              'shifting cultivation and revere the spirit of the forest.',
          'Maharashtra':
              'Mumbai\'s humanised landscape — services like the dabbawala '
              'network show technology overcoming nature\'s constraints.',
          'Mizoram':
              'Women gathering oranges and jhum (shifting) cultivation '
              'illustrate direct dependence on the forest.',
        },
      ),
      ThematicLayer(
        id: 'cultural_landscapes',
        keyPoints: const [
          KeyPoint('Humans create cultural landscapes — health resorts on '
              'highlands, urban sprawls, fields, orchards, ports and routes.'),
          KeyPoint('Technology loosens the shackles of the environment; '
              'knowledge of natural laws (friction, DNA, aerodynamics) drives '
              'cultural development.', minLevel: ContentLevel.core),
          KeyPoint('Each cultural imprint marks a stage of the human-nature '
              'dialogue — from a hill station to a hi-tech business park.',
              minLevel: ContentLevel.advanced),
        ],
        title: 'Imprints of Human Endeavour',
        description:
            'Examples across India of the cultural landscape humans create on '
            'the stage provided by the physical environment — hill resorts, '
            'humanised farmland and great urban centres.',
        type: LayerType.markers,
        markers: [
          MapMarker('Shimla', 31.10, 77.17,
              note: 'Himachal Pradesh — health resort on the highlands'),
          MapMarker('Mumbai', 19.08, 72.88,
              note: 'Maharashtra — huge urban sprawl; the dabbawala service'),
          MapMarker('Delhi', 28.61, 77.21,
              note: 'A humanised metropolitan landscape'),
          MapMarker('Jagiroad', 26.10, 92.18,
              note: 'Assam — Jon Beel Mela, barter still alive (human-nature '
                  'exchange)'),
          MapMarker('Kavaratti', 10.57, 72.64,
              note: 'Lakshadweep — coral-island living adapted to the sea'),
        ],
      ),
    ],
  );

  // ----------------------------------------------------------------------
  // Chapter 2 — The World Population: Distribution, Density and Growth
  // ----------------------------------------------------------------------
  static final _ch2 = Chapter(
    number: 2,
    title: 'The World Population: Distribution, Density and Growth',
    summary:
        'Population is unevenly distributed — "many places where people are '
        'few and few places where people are very many" (Cressey). Density is '
        'persons per sq km. Geographical factors (water, landforms, climate, '
        'soils) and economic factors (minerals, urbanisation, '
        'industrialisation) drive distribution. India\'s Ganga plains are '
        'among the most densely populated areas on earth; Himalayan and '
        'desert margins are sparse.',
    layers: [
      ThematicLayer(
        id: 'india_density_bands',
        keyPoints: const [
          KeyPoint('Density of population = total population ÷ area, measured '
              'in persons per sq km.'),
          KeyPoint('River valleys and flat fertile plains (the Ganga plains) '
              'are densely populated; mountains and deserts are sparse.',
              minLevel: ContentLevel.core),
          KeyPoint('Census 2011: Bihar was the most densely populated state '
              '(1,102/sq km); Arunachal Pradesh the least (17/sq km).',
              minLevel: ContentLevel.advanced),
          KeyPoint('Globally about 90% of people live on only 10% of the land '
              '— the same uneven logic applies within India.',
              minLevel: ContentLevel.advanced),
        ],
        title: 'India: Population Density Bands',
        description:
            'States grouped into density bands following Census 2011 patterns '
            '— very high in the Ganga plains and Kerala, very low in the '
            'rugged north-eastern hills and the desert margins.',
        type: LayerType.choropleth,
        legend: const [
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
          'Dadra & Nagar Haveli': 'High (250–500/sq km)',
          'Daman & Diu': 'High (250–500/sq km)',
          'Maharashtra': 'Moderate (100–250/sq km)',
          'Andhra Pradesh': 'Moderate (100–250/sq km)',
          'Karnataka': 'Moderate (100–250/sq km)',
          'Gujarat': 'Moderate (100–250/sq km)',
          'Odisha': 'Moderate (100–250/sq km)',
          'Madhya Pradesh': 'Moderate (100–250/sq km)',
          'Tripura': 'Moderate (100–250/sq km)',
          'Lakshadweep': 'Moderate (100–250/sq km)',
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
              'Highest population density in India — 1,102 persons per sq km '
              '(Census 2011), on the fertile Ganga plain.',
          'Arunachal Pradesh':
              'Lowest population density in India — 17 persons per sq km; '
              'rugged Himalayan terrain hinders settlement.',
          'Kerala':
              'High density despite the south — flat plains, fertile soils and '
              'abundant rainfall (water availability factor).',
        },
      ),
      ThematicLayer(
        id: 'most_populous_states',
        keyPoints: const [
          KeyPoint('A country is known by its people — they are its real '
              'wealth and resource.'),
          KeyPoint('Uttar Pradesh is India\'s most populous state; almost half '
              'of India lives in five states — UP, Maharashtra, Bihar, West '
              'Bengal and Andhra Pradesh.', minLevel: ContentLevel.core),
          KeyPoint('Population change has three components — births, deaths and '
              'migration; push factors repel and pull factors attract '
              'migrants.', minLevel: ContentLevel.advanced),
        ],
        title: 'Most Populous States',
        description:
            'Almost half of India\'s population is concentrated in just these '
            'five states — a striking case of uneven distribution within one '
            'country.',
        type: LayerType.highlight,
        highlightColor: const Color(0xFFB07AA1),
        highlightLabel: 'Among India\'s five most populous states',
        highlightStates: {
          'Uttar Pradesh',
          'Maharashtra',
          'Bihar',
          'West Bengal',
          'Andhra Pradesh',
        },
        stateFacts: {
          'Uttar Pradesh':
              'India\'s most populous state — the great market and labour pool '
              'of the Ganga plain.',
          'Maharashtra':
              'Second most populous — urbanisation and industrialisation '
              '(Mumbai-Pune) act as strong pull factors.',
        },
      ),
    ],
  );

  // ----------------------------------------------------------------------
  // Chapter 3 — Human Development
  // ----------------------------------------------------------------------
  static final _ch3 = Chapter(
    number: 3,
    title: 'Human Development',
    summary:
        'Human development (Mahbub-ul-Haq, Amartya Sen) enlarges people\'s '
        'choices through health, education and access to resources, resting on '
        'four pillars — equity, sustainability, productivity and empowerment. '
        'HDI scores attainments from 0 to 1. The book notes that within India, '
        'Kerala performs much better than Punjab and Gujarat despite lower '
        'per-capita income — a key map insight.',
    layers: [
      ThematicLayer(
        id: 'india_hdi_bands',
        keyPoints: const [
          KeyPoint('Human development = enlarging people\'s choices to lead '
              'long, healthy and meaningful lives.'),
          KeyPoint('HDI combines health (life expectancy), education (literacy '
              '+ enrolment) and access to resources, each weighted 1/3.',
              minLevel: ContentLevel.core),
          KeyPoint('Per-capita income does not directly determine human '
              'development: the book stresses Kerala beats richer Punjab and '
              'Gujarat in human development.', minLevel: ContentLevel.advanced),
          KeyPoint('The four pillars are equity, sustainability, productivity '
              'and empowerment; Amartya Sen\'s capability approach is central.',
              minLevel: ContentLevel.advanced),
        ],
        title: 'India: Human Development Bands',
        description:
            'States grouped by relative human development following the book\'s '
            'comparison logic — Kerala leads, followed by the southern and '
            'western states, with lower bands in the central "BIMARU"-type '
            'states.',
        type: LayerType.choropleth,
        legend: const [
          LegendItem('Relatively high', Color(0xFF1B5E20)),
          LegendItem('Medium', Color(0xFF66BB6A)),
          LegendItem('Relatively lower', Color(0xFFEFCBA4)),
        ],
        stateCategories: {
          'Kerala': 'Relatively high',
          'Goa': 'Relatively high',
          'Delhi': 'Relatively high',
          'Chandigarh': 'Relatively high',
          'Puducherry': 'Relatively high',
          'Sikkim': 'Relatively high',
          'Himachal Pradesh': 'Relatively high',
          'Tamil Nadu': 'Relatively high',
          'Punjab': 'Medium',
          'Maharashtra': 'Medium',
          'Karnataka': 'Medium',
          'Gujarat': 'Medium',
          'Haryana': 'Medium',
          'Uttarakhand': 'Medium',
          'Mizoram': 'Medium',
          'Manipur': 'Medium',
          'Nagaland': 'Medium',
          'Tripura': 'Medium',
          'Andhra Pradesh': 'Medium',
          'West Bengal': 'Medium',
          'Jammu & Kashmir': 'Medium',
          'Meghalaya': 'Medium',
          'Lakshadweep': 'Medium',
          'Andaman & Nicobar': 'Medium',
          'Arunachal Pradesh': 'Medium',
          'Bihar': 'Relatively lower',
          'Uttar Pradesh': 'Relatively lower',
          'Madhya Pradesh': 'Relatively lower',
          'Rajasthan': 'Relatively lower',
          'Jharkhand': 'Relatively lower',
          'Chhattisgarh': 'Relatively lower',
          'Odisha': 'Relatively lower',
          'Assam': 'Relatively lower',
          'Daman & Diu': 'Medium',
          'Dadra & Nagar Haveli': 'Relatively lower',
        },
        stateFacts: {
          'Kerala':
              'The textbook\'s flagship example — performs much better than '
              'Punjab and Gujarat in human development despite lower per-capita '
              'income (high literacy and life expectancy).',
          'Bihar':
              'Lower human development band — illustrates how low social-sector '
              'investment limits choices and capabilities.',
        },
      ),
      ThematicLayer(
        id: 'meaningful_life_initiatives',
        keyPoints: const [
          KeyPoint('A meaningful life is not just a long one — it has purpose, '
              'health, talent and freedom.'),
          KeyPoint('Equity means equal access to opportunities irrespective of '
              'gender, caste, race or income; Beti Bachao Beti Padhao tackles '
              'the child sex ratio.', minLevel: ContentLevel.core),
          KeyPoint('Sending girls to school is the book\'s example of '
              'sustainability — securing choices for future generations.',
              minLevel: ContentLevel.advanced),
        ],
        title: 'Equity & Empowerment Hubs',
        description:
            'States highlighted for the book\'s human-development themes — '
            'high literacy/equity outcomes and empowerment of disadvantaged '
            'groups (Kerala leads; Beti Bachao Beti Padhao addresses equity).',
        type: LayerType.highlight,
        highlightColor: const Color(0xFF59A14F),
        highlightLabel: 'High equity / empowerment outcomes',
        highlightStates: {
          'Kerala',
          'Goa',
          'Tamil Nadu',
          'Himachal Pradesh',
          'Sikkim',
          'Mizoram',
        },
        stateFacts: {
          'Kerala':
              'Near-universal literacy and high female participation — equity '
              'and empowerment in action.',
          'Mizoram':
              'One of India\'s highest literacy rates — strong on the '
              'education dimension of human development.',
        },
      ),
    ],
  );

  // ----------------------------------------------------------------------
  // Chapter 4 — Primary Activities
  // ----------------------------------------------------------------------
  static final _ch4 = Chapter(
    number: 4,
    title: 'Primary Activities',
    summary:
        'Primary activities directly use the earth\'s resources — gathering, '
        'pastoralism, agriculture, fishing, forestry and mining. People in '
        'them are "red-collar" workers. In India: jhum (shifting cultivation) '
        'in the north-east, transhumance by Gujjars/Bakarwals/Gaddis/Bhotiyas '
        'in the Himalayas, intensive wet-paddy in the monsoon plains, tea '
        'plantations in the hills, and major mineral mining belts.',
    layers: [
      ThematicLayer(
        id: 'primary_activity_types',
        keyPoints: const [
          KeyPoint('Primary activities use land, water, vegetation and '
              'minerals directly; workers are called red-collar workers.'),
          KeyPoint('Shifting cultivation is called jhum in the north-east; '
              'intensive subsistence wet-paddy dominates the densely populated '
              'monsoon plains.', minLevel: ContentLevel.core),
          KeyPoint('Mining is surface (open-cast) or underground (shaft); the '
              'mineral belt of the Chhotanagpur plateau drives India\'s heavy '
              'industry.', minLevel: ContentLevel.advanced),
          KeyPoint('Transhumance — Gujjars, Bakarwals, Gaddis and Bhotiyas '
              'move between Himalayan summer pastures and the plains in '
              'winter.', minLevel: ContentLevel.advanced),
        ],
        title: 'Dominant Primary Activity',
        description:
            'States grouped by their dominant primary activity from the '
            'chapter\'s categories — shifting cultivation, plantation, '
            'intensive subsistence/commercial agriculture, and mineral '
            'mining belts.',
        type: LayerType.choropleth,
        legend: const [
          LegendItem('Shifting cultivation (jhum)', Color(0xFF9C755F)),
          LegendItem('Plantation agriculture', Color(0xFF1B5E20)),
          LegendItem('Intensive / commercial farming', Color(0xFFEDC948)),
          LegendItem('Mineral mining belt', Color(0xFFBAB0AC)),
        ],
        stateCategories: {
          'Arunachal Pradesh': 'Shifting cultivation (jhum)',
          'Nagaland': 'Shifting cultivation (jhum)',
          'Mizoram': 'Shifting cultivation (jhum)',
          'Manipur': 'Shifting cultivation (jhum)',
          'Meghalaya': 'Shifting cultivation (jhum)',
          'Tripura': 'Shifting cultivation (jhum)',
          'Assam': 'Plantation agriculture',
          'Kerala': 'Plantation agriculture',
          'Karnataka': 'Plantation agriculture',
          'Tamil Nadu': 'Plantation agriculture',
          'Sikkim': 'Plantation agriculture',
          'West Bengal': 'Plantation agriculture',
          'Punjab': 'Intensive / commercial farming',
          'Haryana': 'Intensive / commercial farming',
          'Uttar Pradesh': 'Intensive / commercial farming',
          'Bihar': 'Intensive / commercial farming',
          'Andhra Pradesh': 'Intensive / commercial farming',
          'Gujarat': 'Intensive / commercial farming',
          'Maharashtra': 'Intensive / commercial farming',
          'Madhya Pradesh': 'Intensive / commercial farming',
          'Rajasthan': 'Intensive / commercial farming',
          'Uttarakhand': 'Intensive / commercial farming',
          'Himachal Pradesh': 'Intensive / commercial farming',
          'Jammu & Kashmir': 'Intensive / commercial farming',
          'Delhi': 'Intensive / commercial farming',
          'Chandigarh': 'Intensive / commercial farming',
          'Puducherry': 'Intensive / commercial farming',
          'Goa': 'Mineral mining belt',
          'Jharkhand': 'Mineral mining belt',
          'Chhattisgarh': 'Mineral mining belt',
          'Odisha': 'Mineral mining belt',
          'Andaman & Nicobar': 'Plantation agriculture',
          'Lakshadweep': 'Plantation agriculture',
          'Daman & Diu': 'Intensive / commercial farming',
          'Dadra & Nagar Haveli': 'Intensive / commercial farming',
        },
        stateFacts: {
          'Mizoram':
              'Jhum (shifting / slash-and-burn) cultivation; the book pictures '
              'women gathering oranges here.',
          'Assam':
              'Large British-era tea gardens — classic plantation agriculture '
              'using hill slopes.',
          'Jharkhand':
              'Heart of the Chhotanagpur mineral belt — coal and iron ore '
              'mining feed the steel industry.',
          'Punjab':
              'Intensive, mechanised commercial farming — wheat in the '
              'Indo-Gangetic plain.',
        },
      ),
      ThematicLayer(
        id: 'mining_centres',
        keyPoints: const [
          KeyPoint('Mining profitability depends on physical factors (size, '
              'grade, mode of occurrence) and economic factors (demand, '
              'technology, transport).'),
          KeyPoint('Open-cast mining is cheap for shallow ores; deep ores need '
              'risky shaft mining (mine fires and flooding occur in Indian coal '
              'mines).', minLevel: ContentLevel.core),
          KeyPoint('Developing countries with large labour forces are becoming '
              'more important in mining as developed economies retreat.',
              minLevel: ContentLevel.advanced),
        ],
        title: 'Major Mining & Mineral Centres',
        description:
            'Notable mineral-mining centres of India illustrating the '
            'chapter\'s discussion of mining as a primary activity.',
        type: LayerType.markers,
        markers: [
          MapMarker('Jharia', 23.74, 86.41,
              note: 'Jharkhand — coalfield famous for underground mine fires'),
          MapMarker('Bailadila', 18.66, 81.23,
              note: 'Chhattisgarh — high-grade iron ore (open-cast)'),
          MapMarker('Singareni', 17.50, 80.30,
              note: 'Andhra Pradesh — major coal belt of the south'),
          MapMarker('Keonjhar', 21.63, 85.58,
              note: 'Odisha — iron and manganese ore mining'),
          MapMarker('Khetri', 28.00, 75.78,
              note: 'Rajasthan — copper mining belt'),
          MapMarker('Korba', 22.36, 82.74,
              note: 'Chhattisgarh — coalfield and power hub'),
        ],
      ),
    ],
  );

  // ----------------------------------------------------------------------
  // Chapter 5 — Secondary Activities
  // ----------------------------------------------------------------------
  static final _ch5 = Chapter(
    number: 5,
    title: 'Secondary Activities',
    summary:
        'Secondary activities add value by transforming raw materials into '
        'finished goods — manufacturing, processing and construction. '
        'Industrial location depends on access to market, raw material, '
        'labour, energy, transport and agglomeration. India\'s great iron and '
        'steel and manufacturing centres — Jamshedpur, Bhilai, Mumbai, '
        'Ahmedabad, Surat, Bengaluru — show these factors at work.',
    layers: [
      ThematicLayer(
        id: 'industrial_intensity',
        keyPoints: const [
          KeyPoint('Secondary activities add value: cotton becomes yarn and '
              'cloth; iron ore becomes steel.'),
          KeyPoint('Industries locate to minimise cost — near market, raw '
              'material, energy, labour and transport; agglomeration economies '
              'cluster them.', minLevel: ContentLevel.core),
          KeyPoint('Weight-losing, bulky raw materials (iron and steel, sugar, '
              'cement) pull industry to the raw-material source; footloose '
              'industries depend mainly on road access.',
              minLevel: ContentLevel.advanced),
        ],
        title: 'Industrial Intensity of States',
        description:
            'States grouped by manufacturing intensity — the major industrial '
            'states where large-scale industry clusters, versus moderate and '
            'low-industrialisation states.',
        type: LayerType.choropleth,
        legend: const [
          LegendItem('Major industrial state', Color(0xFFE15759)),
          LegendItem('Moderate industry', Color(0xFFF28E2B)),
          LegendItem('Low industrialisation', Color(0xFFEDC948)),
        ],
        stateCategories: {
          'Maharashtra': 'Major industrial state',
          'Gujarat': 'Major industrial state',
          'Tamil Nadu': 'Major industrial state',
          'Karnataka': 'Major industrial state',
          'West Bengal': 'Major industrial state',
          'Jharkhand': 'Major industrial state',
          'Chhattisgarh': 'Major industrial state',
          'Uttar Pradesh': 'Moderate industry',
          'Haryana': 'Moderate industry',
          'Punjab': 'Moderate industry',
          'Andhra Pradesh': 'Moderate industry',
          'Madhya Pradesh': 'Moderate industry',
          'Odisha': 'Moderate industry',
          'Rajasthan': 'Moderate industry',
          'Delhi': 'Moderate industry',
          'Kerala': 'Moderate industry',
          'Bihar': 'Low industrialisation',
          'Assam': 'Low industrialisation',
          'Uttarakhand': 'Low industrialisation',
          'Himachal Pradesh': 'Low industrialisation',
          'Jammu & Kashmir': 'Low industrialisation',
          'Goa': 'Moderate industry',
          'Chandigarh': 'Moderate industry',
          'Puducherry': 'Moderate industry',
          'Sikkim': 'Low industrialisation',
          'Arunachal Pradesh': 'Low industrialisation',
          'Nagaland': 'Low industrialisation',
          'Manipur': 'Low industrialisation',
          'Mizoram': 'Low industrialisation',
          'Meghalaya': 'Low industrialisation',
          'Tripura': 'Low industrialisation',
          'Andaman & Nicobar': 'Low industrialisation',
          'Lakshadweep': 'Low industrialisation',
          'Daman & Diu': 'Moderate industry',
          'Dadra & Nagar Haveli': 'Moderate industry',
        },
        stateFacts: {
          'Jharkhand':
              'Jamshedpur (Tata Steel) — iron and steel located near the '
              'Chhotanagpur coal and iron ore (raw-material-oriented).',
          'West Bengal':
              'Cheap water transport on the Hugli supported the jute mill '
              'industry — a classic locational example from the book.',
          'Maharashtra':
              'Mumbai — cotton textiles, petrochemicals and a vast market; '
              'a port town that attracted industry.',
        },
      ),
      ThematicLayer(
        id: 'industrial_centres',
        keyPoints: const [
          KeyPoint('Iron and steel, textiles, automobiles, petrochemicals and '
              'electronics are the world\'s key manufacturing industries.'),
          KeyPoint('Steel plants locate near coal and iron ore; port towns in '
              'India have attracted industries.', minLevel: ContentLevel.core),
          KeyPoint('High-tech industries form technopolies; planned business '
              'parks for start-ups are part of regional development schemes.',
              minLevel: ContentLevel.advanced),
        ],
        title: 'Major Industrial Centres',
        description:
            'Major manufacturing centres of India — integrated steel plants '
            'and great industrial cities illustrating the chapter\'s location '
            'factors.',
        type: LayerType.markers,
        markers: [
          MapMarker('Jamshedpur', 22.80, 86.18,
              note: 'Jharkhand — Tata Steel; near coal and iron ore'),
          MapMarker('Bhilai', 21.21, 81.38,
              note: 'Chhattisgarh — integrated steel plant'),
          MapMarker('Mumbai', 19.08, 72.88,
              note: 'Maharashtra — textiles, petrochemicals, large market'),
          MapMarker('Ahmedabad', 23.03, 72.58,
              note: 'Gujarat — cotton textile centre ("Manchester of India")'),
          MapMarker('Surat', 21.17, 72.83,
              note: 'Gujarat — textiles and diamond cutting'),
          MapMarker('Bengaluru', 12.97, 77.59,
              note: 'Karnataka — aircraft, electronics and machinery'),
          MapMarker('Rourkela', 22.26, 84.85,
              note: 'Odisha — integrated steel plant'),
        ],
      ),
    ],
  );

  // ----------------------------------------------------------------------
  // Chapter 6 — Tertiary and Quaternary Activities
  // ----------------------------------------------------------------------
  static final _ch6 = Chapter(
    number: 6,
    title: 'Tertiary and Quaternary Activities',
    summary:
        'Tertiary activities are services (trade, transport, communication, '
        'professional and personal services). Quaternary activities are '
        'knowledge-based (research, IT, information). Quinary activities are '
        'top decision-making "gold-collar" work. India is a leader in '
        'outsourcing/BPO–KPO and medical tourism; its IT hubs — Bengaluru, '
        'Hyderabad, Pune, Chennai, Gurugram, Noida — anchor the knowledge '
        'economy.',
    layers: [
      ThematicLayer(
        id: 'service_economy_orientation',
        keyPoints: const [
          KeyPoint('Tertiary activities provide services; in developed '
              'economies most workers are in services.'),
          KeyPoint('Quaternary activities are knowledge-based (IT, research); '
              'quinary activities are the highest "gold-collar" decision '
              'making.', minLevel: ContentLevel.core),
          KeyPoint('Outsourcing/off-shoring brought BPOs and KPOs to India; a '
              'GIS project for the USA may be done in Hyderabad — comparative '
              'advantage at lower cost.', minLevel: ContentLevel.advanced),
          KeyPoint('The digital divide is uneven ICT access — metropolitan '
              'centres are better connected than peripheral rural areas.',
              minLevel: ContentLevel.advanced),
        ],
        title: 'Service & Knowledge Economy',
        description:
            'States grouped by their tertiary/quaternary orientation — leading '
            'IT & services hubs, growing service states, and largely '
            'primary/secondary economies (reflecting the digital divide).',
        type: LayerType.choropleth,
        legend: const [
          LegendItem('Leading IT & services hub', Color(0xFF4E79A7)),
          LegendItem('Growing service economy', Color(0xFF76B7B2)),
          LegendItem('Primary / secondary led', Color(0xFFEDC948)),
        ],
        stateCategories: {
          'Karnataka': 'Leading IT & services hub',
          'Andhra Pradesh': 'Leading IT & services hub',
          'Tamil Nadu': 'Leading IT & services hub',
          'Maharashtra': 'Leading IT & services hub',
          'Delhi': 'Leading IT & services hub',
          'Haryana': 'Leading IT & services hub',
          'Uttar Pradesh': 'Growing service economy',
          'Kerala': 'Growing service economy',
          'Gujarat': 'Growing service economy',
          'West Bengal': 'Growing service economy',
          'Punjab': 'Growing service economy',
          'Goa': 'Growing service economy',
          'Chandigarh': 'Growing service economy',
          'Puducherry': 'Growing service economy',
          'Rajasthan': 'Growing service economy',
          'Madhya Pradesh': 'Primary / secondary led',
          'Bihar': 'Primary / secondary led',
          'Jharkhand': 'Primary / secondary led',
          'Chhattisgarh': 'Primary / secondary led',
          'Odisha': 'Primary / secondary led',
          'Assam': 'Primary / secondary led',
          'Uttarakhand': 'Growing service economy',
          'Himachal Pradesh': 'Growing service economy',
          'Jammu & Kashmir': 'Growing service economy',
          'Sikkim': 'Growing service economy',
          'Arunachal Pradesh': 'Primary / secondary led',
          'Nagaland': 'Primary / secondary led',
          'Manipur': 'Primary / secondary led',
          'Mizoram': 'Primary / secondary led',
          'Meghalaya': 'Primary / secondary led',
          'Tripura': 'Primary / secondary led',
          'Andaman & Nicobar': 'Primary / secondary led',
          'Lakshadweep': 'Primary / secondary led',
          'Daman & Diu': 'Primary / secondary led',
          'Dadra & Nagar Haveli': 'Primary / secondary led',
        },
        stateFacts: {
          'Karnataka':
              'Bengaluru — India\'s leading technopolis; medical '
              'transcription and GIS/IT outsourcing for global clients.',
          'Andhra Pradesh':
              'Hyderabad — a major IT/ITeS hub doing knowledge work for the '
              'USA and Japan (the book\'s example).',
          'Bihar':
              'Largely primary/secondary economy — the rural side of the '
              'digital divide.',
        },
      ),
      ThematicLayer(
        id: 'it_service_hubs',
        keyPoints: const [
          KeyPoint('India is the leading country of medical tourism; world-'
              'class hospitals in metros treat overseas patients.'),
          KeyPoint('Quaternary work — software, research and data interpretation '
              '— is concentrated in a few IT cities.',
              minLevel: ContentLevel.core),
          KeyPoint('Mumbai\'s dabbawala service (≈1,75,000 customers) is the '
              'book\'s example of an organised personal service.',
              minLevel: ContentLevel.advanced),
        ],
        title: 'IT, Services & Quaternary Hubs',
        description:
            'India\'s leading IT, services and quaternary centres named in '
            'the chapter\'s themes — Bengaluru, Hyderabad, Pune, Chennai, '
            'Gurugram and Noida.',
        type: LayerType.markers,
        markers: [
          MapMarker('Bengaluru', 12.97, 77.59,
              note: 'Karnataka — IT capital; the book\'s "medical '
                  'transcriptionist at Bangalore"'),
          MapMarker('Hyderabad', 17.39, 78.49,
              note: 'Andhra Pradesh — GIS/IT work for the USA & Japan'),
          MapMarker('Pune', 18.52, 73.86,
              note: 'Maharashtra — IT and education services hub'),
          MapMarker('Chennai', 13.08, 80.27,
              note: 'Tamil Nadu — IT/ITeS and BPO centre'),
          MapMarker('Gurugram', 28.46, 77.03,
              note: 'Haryana — call centres / BPO and corporate offices'),
          MapMarker('Noida', 28.54, 77.39,
              note: 'Uttar Pradesh — IT/ITeS and BPO hub near Delhi'),
          MapMarker('Mumbai', 19.08, 72.88,
              note: 'Maharashtra — finance and the dabbawala service'),
        ],
      ),
    ],
  );

  // ----------------------------------------------------------------------
  // Chapter 7 — Transport and Communication
  // ----------------------------------------------------------------------
  static final _ch7 = Chapter(
    number: 7,
    title: 'Transport and Communication',
    summary:
        'Transport links producing and consuming centres by land, water and '
        'air, plus pipelines; communication transmits words and ideas, now '
        'via OFC, satellites and the Internet. India\'s Golden Quadrilateral '
        'super-expressway connects Delhi, Mumbai, Chennai and Kolkata; the '
        'Mediterranean–Indian Ocean sea route uses Mumbai; major airports and '
        'ports anchor the network.',
    layers: [
      ThematicLayer(
        id: 'golden_quadrilateral',
        keyPoints: const [
          KeyPoint('Several places (nodes) joined by routes (links) form a '
              'transport network; more links mean better connection.'),
          KeyPoint('In India the Golden Quadrilateral (Super Expressway) '
              'connects the four metros — New Delhi, Mumbai, Chennai and '
              'Kolkata.', minLevel: ContentLevel.core),
          KeyPoint('Roads give door-to-door service over short distances; '
              'railways are best for bulky freight over long distances; '
              'high-value perishables go by air.', minLevel: ContentLevel.advanced),
        ],
        title: 'Golden Quadrilateral States',
        description:
            'States linked by the Golden Quadrilateral super-expressway and '
            'its corridors connecting Delhi, Mumbai, Chennai and Kolkata.',
        type: LayerType.highlight,
        highlightColor: const Color(0xFFEDC948),
        highlightLabel: 'On the Golden Quadrilateral corridor',
        highlightStates: {
          'Delhi',
          'Haryana',
          'Rajasthan',
          'Gujarat',
          'Maharashtra',
          'Karnataka',
          'Andhra Pradesh',
          'Tamil Nadu',
          'Odisha',
          'West Bengal',
          'Jharkhand',
          'Bihar',
          'Uttar Pradesh',
        },
        stateFacts: {
          'Delhi':
              'A corner metro of the Golden Quadrilateral and India\'s '
              'highway hub.',
          'Maharashtra':
              'Mumbai anchors the western corner of the Golden Quadrilateral.',
        },
      ),
      ThematicLayer(
        id: 'major_ports',
        keyPoints: const [
          KeyPoint('Ports are gateways providing docking, loading, unloading '
              'and storage; cargo handled indicates the hinterland\'s '
              'development.'),
          KeyPoint('Kolkata is an inland river port on the Hugli; the '
              'Mediterranean–Indian Ocean route uses Mumbai.',
              minLevel: ContentLevel.core),
          KeyPoint('Kochi and Karwar are naval ports — strategic ports with '
              'repair workshops for warships.', minLevel: ContentLevel.advanced),
        ],
        title: 'Major Ports & Airports',
        description:
            'India\'s major sea ports and gateway airports that anchor its '
            'land–water–air transport network.',
        type: LayerType.markers,
        markers: [
          MapMarker('Mumbai (JNPT)', 18.95, 72.95,
              note: 'Maharashtra — largest container port; on the '
                  'Mediterranean–Indian Ocean route'),
          MapMarker('Kolkata', 22.55, 88.31,
              note: 'West Bengal — inland river port on the Hugli'),
          MapMarker('Chennai', 13.10, 80.30,
              note: 'Tamil Nadu — major eastern-coast port and airport'),
          MapMarker('Kochi', 9.97, 76.28,
              note: 'Kerala — port and naval base (book example)'),
          MapMarker('Visakhapatnam', 17.69, 83.22,
              note: 'Andhra Pradesh — deep natural harbour'),
          MapMarker('Kandla', 23.03, 70.22,
              note: 'Gujarat — major tidal port serving the north-west'),
          MapMarker('Delhi (IGI Airport)', 28.56, 77.10,
              note: 'A nodal point where inter-continental air routes converge'),
        ],
      ),
    ],
  );

  // ----------------------------------------------------------------------
  // Chapter 8 — International Trade
  // ----------------------------------------------------------------------
  static final _ch8 = Chapter(
    number: 8,
    title: 'International Trade',
    summary:
        'International trade is the exchange of goods and services across '
        'national boundaries, based on comparative advantage. Balance of '
        'trade may be favourable or unfavourable; trade can be bilateral or '
        'multi-lateral; the WTO (1995, founder member India) governs rules. '
        'Ports are the chief gateways — India\'s great sea ports handle the '
        'bulk of its overseas trade.',
    layers: [
      ThematicLayer(
        id: 'coastal_trade_gateways',
        keyPoints: const [
          KeyPoint('Ports are the chief gateways of international trade — they '
              'provide docking, loading, unloading and storage.'),
          KeyPoint('International trade rests on comparative advantage, '
              'complementarity and transferability; it may be bilateral or '
              'multi-lateral.', minLevel: ContentLevel.core),
          KeyPoint('India is a founder member of the WTO (formed 1995 from '
              'GATT); cargo handled by a port indicates its hinterland\'s '
              'development.', minLevel: ContentLevel.advanced),
          KeyPoint('Kochi and Karwar are naval ports; Kolkata is an inland '
              'river port — the book\'s Indian port examples.',
              minLevel: ContentLevel.advanced),
        ],
        title: 'Coastal Trade Gateway States',
        description:
            'States that act as India\'s gateways to international trade — the '
            'coastal and island states/UTs with major sea ports, versus the '
            'landlocked interior.',
        type: LayerType.choropleth,
        legend: const [
          LegendItem('Major-port maritime state', Color(0xFF4E79A7)),
          LegendItem('Other coastal/island state', Color(0xFF76B7B2)),
          LegendItem('Landlocked (trade via ports)', Color(0xFFBAB0AC)),
        ],
        stateCategories: {
          'Gujarat': 'Major-port maritime state',
          'Maharashtra': 'Major-port maritime state',
          'Tamil Nadu': 'Major-port maritime state',
          'West Bengal': 'Major-port maritime state',
          'Andhra Pradesh': 'Major-port maritime state',
          'Kerala': 'Major-port maritime state',
          'Karnataka': 'Major-port maritime state',
          'Odisha': 'Major-port maritime state',
          'Goa': 'Other coastal/island state',
          'Puducherry': 'Other coastal/island state',
          'Andaman & Nicobar': 'Other coastal/island state',
          'Lakshadweep': 'Other coastal/island state',
          'Daman & Diu': 'Other coastal/island state',
          'Dadra & Nagar Haveli': 'Other coastal/island state',
          'Punjab': 'Landlocked (trade via ports)',
          'Haryana': 'Landlocked (trade via ports)',
          'Delhi': 'Landlocked (trade via ports)',
          'Chandigarh': 'Landlocked (trade via ports)',
          'Rajasthan': 'Landlocked (trade via ports)',
          'Uttar Pradesh': 'Landlocked (trade via ports)',
          'Madhya Pradesh': 'Landlocked (trade via ports)',
          'Bihar': 'Landlocked (trade via ports)',
          'Jharkhand': 'Landlocked (trade via ports)',
          'Chhattisgarh': 'Landlocked (trade via ports)',
          'Uttarakhand': 'Landlocked (trade via ports)',
          'Himachal Pradesh': 'Landlocked (trade via ports)',
          'Jammu & Kashmir': 'Landlocked (trade via ports)',
          'Assam': 'Landlocked (trade via ports)',
          'Arunachal Pradesh': 'Landlocked (trade via ports)',
          'Nagaland': 'Landlocked (trade via ports)',
          'Manipur': 'Landlocked (trade via ports)',
          'Mizoram': 'Landlocked (trade via ports)',
          'Meghalaya': 'Landlocked (trade via ports)',
          'Tripura': 'Landlocked (trade via ports)',
          'Sikkim': 'Landlocked (trade via ports)',
        },
        stateFacts: {
          'Maharashtra':
              'Mumbai/JNPT — handles the largest share of India\'s container '
              'trade; a comprehensive port.',
          'West Bengal':
              'Kolkata — an inland river port on the Hugli, the book\'s '
              'example of an inland port.',
          'Punjab':
              'Landlocked — its overseas trade must flow through the western '
              'ports.',
        },
      ),
      ThematicLayer(
        id: 'major_trade_ports',
        keyPoints: const [
          KeyPoint('Comprehensive ports handle bulk and general cargo in large '
              'volumes — most of the world\'s great ports.'),
          KeyPoint('Ports are also classified by location (inland, out-port) '
              'and function (oil, naval, entrepot, ports of call).',
              minLevel: ContentLevel.core),
          KeyPoint('A negative balance of trade (imports > exports) drains a '
              'country\'s financial reserves over time.',
              minLevel: ContentLevel.advanced),
        ],
        title: 'Major Trade-Handling Sea Ports',
        description:
            'India\'s major sea ports that handle the bulk of its '
            'international trade — the practical gateways described in the '
            'chapter.',
        type: LayerType.markers,
        markers: [
          MapMarker('Mumbai / JNPT', 18.95, 72.95,
              note: 'Maharashtra — India\'s largest container port'),
          MapMarker('Kandla', 23.03, 70.22,
              note: 'Gujarat — major tidal port for the north-west hinterland'),
          MapMarker('Chennai', 13.10, 80.30,
              note: 'Tamil Nadu — leading eastern-coast trade port'),
          MapMarker('Visakhapatnam', 17.69, 83.22,
              note: 'Andhra Pradesh — deep harbour handling bulk cargo'),
          MapMarker('Kolkata', 22.55, 88.31,
              note: 'West Bengal — inland river port on the Hugli'),
          MapMarker('Kochi', 9.97, 76.28,
              note: 'Kerala — trade port and naval port'),
          MapMarker('Paradip', 20.27, 86.67,
              note: 'Odisha — bulk cargo (iron ore, coal) export port'),
          MapMarker('Mormugao', 15.40, 73.80,
              note: 'Goa — iron-ore export port'),
        ],
      ),
    ],
  );
}
