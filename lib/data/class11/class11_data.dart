import 'package:flutter/material.dart';

import '../../models/chapter.dart';
import '../../models/user_profile.dart';

/// NCERT Class 11 Geography — "Fundamentals of Physical Geography".
///
/// The textbook is conceptual and world-scale, but the BhuGyan map is
/// India-only. So every chapter is anchored to genuine Indian examples that
/// the book itself uses (the Deccan Traps, the Indian Plate–Eurasia collision,
/// Himalayan glaciers, the monsoon, Koeppen's Am over the subcontinent, Indian
/// Ocean cyclones, the Western Ghats biodiversity, etc.) plus standard
/// India: Physical Environment facts that an advanced (Class 11 / UPSC) learner
/// is expected to know. Figures are for learning, not statistics.
///
/// State-name keys are taken from the app's canonical list. Every choropleth
/// category appears in its legend. The UI rebuilds automatically.
class Class11Data {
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
    _ch11,
    _ch12,
    _ch13,
    _ch14,
  ];

  // ----------------------------------------------------------------------
  // Chapter 1 — Geography as a Discipline
  // ----------------------------------------------------------------------
  static final _ch1 = Chapter(
    number: 1,
    title: 'Geography as a Discipline',
    summary:
        'Geography studies the earth as the home of humankind, integrating the '
        'physical and human worlds across space and time. The systematic and '
        'regional approaches are complementary. In India, physiographic '
        'barriers like the Himalayas and the long coastline shaped contact, '
        'migration and the spread of ideas — a textbook illustration of '
        'man–environment relationships.',
    layers: [
      ThematicLayer(
        id: 'physical_regions',
        keyPoints: const [
          KeyPoint('Geography studies areal differentiation — how phenomena '
              'vary from place to place across the earth\'s surface.'),
          KeyPoint('The regional approach divides the country into homogeneous '
              'units (here, broad physiographic realms) for systematic study.',
              minLevel: ContentLevel.core),
          KeyPoint('The Himalayas acted as a great barrier yet their passes '
              'were routes for migrants and invaders, while the coast '
              'encouraged maritime contact — geography as the stage of '
              'history.', minLevel: ContentLevel.advanced),
        ],
        title: 'Major Geographical Realms of India',
        description:
            'A regional view: every state placed in its dominant '
            'physiographic realm — the basic spatial units a geographer works '
            'with when applying the regional approach to India.',
        type: LayerType.choropleth,
        legend: const [
          LegendItem('Himalayan Mountains', Color(0xFF4E79A7)),
          LegendItem('Northern Plains', Color(0xFF59A14F)),
          LegendItem('Peninsular Plateau', Color(0xFF9C755F)),
          LegendItem('Desert Realm', Color(0xFFEDC948)),
          LegendItem('Coastal Realm', Color(0xFF76B7B2)),
          LegendItem('Island Realm', Color(0xFFE15759)),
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
          'Rajasthan': 'Desert Realm',
          'Gujarat': 'Coastal Realm',
          'Goa': 'Coastal Realm',
          'Kerala': 'Coastal Realm',
          'Tamil Nadu': 'Coastal Realm',
          'Puducherry': 'Coastal Realm',
          'Daman & Diu': 'Coastal Realm',
          'Dadra & Nagar Haveli': 'Coastal Realm',
          'Andaman & Nicobar': 'Island Realm',
          'Lakshadweep': 'Island Realm',
        },
        stateFacts: {
          'Jammu & Kashmir':
              'Himalayan barrier — protected the subcontinent yet its passes '
              '(e.g. Zoji La) served as routes from Central Asia.',
          'Kerala':
              'Coastal realm — the Malabar coast historically opened India to '
              'trade with West Asia, Europe and East Africa.',
        },
      ),
      ThematicLayer(
        id: 'discipline_centres',
        keyPoints: const [
          KeyPoint('Field study and observation are central to geography — '
              'maps and fieldwork are its core tools.'),
          KeyPoint('Geography is both a physical science and a social science, '
              'studied at universities and survey institutions across India.',
              minLevel: ContentLevel.core),
          KeyPoint('The Survey of India (Dehradun) is the national mapping '
              'agency, underpinning all systematic spatial study of the '
              'country.', minLevel: ContentLevel.advanced),
        ],
        title: 'Centres of Geographical Study',
        description:
            'Key Indian institutions that produce the maps and data the '
            'discipline depends on.',
        type: LayerType.markers,
        markers: [
          MapMarker('Survey of India (Dehradun)', 30.32, 78.03,
              note: 'National mapping & surveying agency, Uttarakhand'),
          MapMarker('IMD HQ (New Delhi)', 28.61, 77.21,
              note: 'India Meteorological Department — weather & climate data'),
          MapMarker('NRSC (Hyderabad)', 17.42, 78.55,
              note: 'National Remote Sensing Centre — satellite mapping'),
          MapMarker('INCOIS (Hyderabad)', 17.46, 78.33,
              note: 'Ocean information services & tsunami warnings'),
        ],
      ),
    ],
  );

  // ----------------------------------------------------------------------
  // Chapter 2 — The Origin and Evolution of the Earth
  // ----------------------------------------------------------------------
  static final _ch2 = Chapter(
    number: 2,
    title: 'The Origin and Evolution of the Earth',
    summary:
        'The earth formed from a nebular cloud about 4.6 billion years ago and '
        'differentiated into crust, mantle and core. India\'s own rocks record '
        'this deep time: the Aravallis are among the oldest fold mountains on '
        'earth, the Deccan Traps were extruded as the Indian Plate drifted '
        'northward, and the peninsular shield is part of ancient Gondwana.',
    layers: [
      ThematicLayer(
        id: 'geological_age',
        keyPoints: const [
          KeyPoint('The earth evolved over 4.6 billion years; different parts '
              'of India formed at very different times.'),
          KeyPoint('The Peninsular shield (Gondwana relic) is the oldest, most '
              'stable landmass; the Himalayas and Northern Plains are the '
              'youngest.', minLevel: ContentLevel.core),
          KeyPoint('The Aravalli Range is among the oldest fold mountains on '
              'earth (Pre-Cambrian), now worn down to residual ridges.',
              minLevel: ContentLevel.advanced),
        ],
        title: 'Relative Geological Age of Indian Land',
        description:
            'States grouped by the age of their dominant terrain — from the '
            'ancient Gondwana shield to the youthful Himalayas and alluvial '
            'plains.',
        type: LayerType.choropleth,
        legend: const [
          LegendItem('Ancient Shield (Gondwana relic)', Color(0xFF9C755F)),
          LegendItem('Old Fold Mountains (Aravalli)', Color(0xFFEDC948)),
          LegendItem('Young Fold Mountains (Himalaya)', Color(0xFF4E79A7)),
          LegendItem('Recent Alluvium', Color(0xFF59A14F)),
        ],
        stateCategories: {
          'Madhya Pradesh': 'Ancient Shield (Gondwana relic)',
          'Chhattisgarh': 'Ancient Shield (Gondwana relic)',
          'Jharkhand': 'Ancient Shield (Gondwana relic)',
          'Odisha': 'Ancient Shield (Gondwana relic)',
          'Maharashtra': 'Ancient Shield (Gondwana relic)',
          'Karnataka': 'Ancient Shield (Gondwana relic)',
          'Andhra Pradesh': 'Ancient Shield (Gondwana relic)',
          'Tamil Nadu': 'Ancient Shield (Gondwana relic)',
          'Goa': 'Ancient Shield (Gondwana relic)',
          'Kerala': 'Ancient Shield (Gondwana relic)',
          'Rajasthan': 'Old Fold Mountains (Aravalli)',
          'Jammu & Kashmir': 'Young Fold Mountains (Himalaya)',
          'Himachal Pradesh': 'Young Fold Mountains (Himalaya)',
          'Uttarakhand': 'Young Fold Mountains (Himalaya)',
          'Sikkim': 'Young Fold Mountains (Himalaya)',
          'Arunachal Pradesh': 'Young Fold Mountains (Himalaya)',
          'Nagaland': 'Young Fold Mountains (Himalaya)',
          'Manipur': 'Young Fold Mountains (Himalaya)',
          'Mizoram': 'Young Fold Mountains (Himalaya)',
          'Meghalaya': 'Young Fold Mountains (Himalaya)',
          'Tripura': 'Young Fold Mountains (Himalaya)',
          'Punjab': 'Recent Alluvium',
          'Haryana': 'Recent Alluvium',
          'Delhi': 'Recent Alluvium',
          'Chandigarh': 'Recent Alluvium',
          'Uttar Pradesh': 'Recent Alluvium',
          'Bihar': 'Recent Alluvium',
          'West Bengal': 'Recent Alluvium',
          'Assam': 'Recent Alluvium',
          'Gujarat': 'Recent Alluvium',
        },
        stateFacts: {
          'Rajasthan':
              'The Aravallis — relic of one of the world\'s oldest orogenies, '
              'now eroded to low residual hills.',
          'Madhya Pradesh':
              'Part of the ancient peninsular shield, a fragment of Gondwana '
              'that records the earth\'s early crustal evolution.',
        },
      ),
      ThematicLayer(
        id: 'deccan_traps',
        keyPoints: const [
          KeyPoint('The earth\'s interior released lava that built the Deccan '
              'Traps — vast layered flood basalts.'),
          KeyPoint('The Traps were extruded ~60 million years ago as the '
              'Indian Plate drifted northward, while the subcontinent was '
              'still near the equator.', minLevel: ContentLevel.core),
          KeyPoint('Today they cover most of the Maharashtra plateau; '
              'weathering of this basalt produces the fertile black regur '
              'soil.', minLevel: ContentLevel.advanced),
        ],
        title: 'Deccan Traps Flood Basalts',
        description:
            'States built largely on Deccan Trap basalt — a giant flood-basalt '
            'province from the earth\'s evolutionary history, cited by the '
            'textbook itself.',
        type: LayerType.highlight,
        highlightColor: Color(0xFF6D4C41),
        highlightLabel: 'Built on Deccan Trap basalt',
        highlightStates: {
          'Maharashtra',
          'Madhya Pradesh',
          'Gujarat',
          'Karnataka',
          'Chhattisgarh',
        },
        stateFacts: {
          'Maharashtra':
              'The Traps cover most of the Maharashtra plateau; individual '
              'lava flows extend for hundreds of kilometres.',
        },
      ),
    ],
  );

  // ----------------------------------------------------------------------
  // Chapter 3 — Interior of the Earth
  // ----------------------------------------------------------------------
  static final _ch3 = Chapter(
    number: 3,
    title: 'Interior of the Earth',
    summary:
        'Seismic waves reveal the crust, mantle and core. Earthquakes are the '
        'key indirect source of this knowledge. India\'s seismicity is highest '
        'along the Himalayan collision belt; the Bureau of Indian Standards '
        'divides the country into seismic zones II–V, with Zone V (the most '
        'active) covering the north-east, parts of the Himalaya and Kachchh.',
    layers: [
      ThematicLayer(
        id: 'seismic_zones',
        keyPoints: const [
          KeyPoint('Earthquakes are the chief indirect source of knowledge of '
              'the earth\'s interior.'),
          KeyPoint('India is divided into seismic zones II–V; Zone V is the '
              'most earthquake-prone.', minLevel: ContentLevel.core),
          KeyPoint('Most tectonic quakes occur along the Himalayan plate '
              'boundary; the 2001 Bhuj (Kachchh) quake showed intra-plate '
              'risk in Zone V Gujarat.', minLevel: ContentLevel.advanced),
        ],
        title: 'Seismic Zones of India',
        description:
            'States grouped by their dominant Bureau of Indian Standards '
            'seismic zone (II–V) — a direct application of the chapter\'s study '
            'of earthquakes and the earth\'s interior.',
        type: LayerType.choropleth,
        legend: const [
          LegendItem('Zone V (Very high)', Color(0xFFB71C1C)),
          LegendItem('Zone IV (High)', Color(0xFFF28E2B)),
          LegendItem('Zone III (Moderate)', Color(0xFFEDC948)),
          LegendItem('Zone II (Low)', Color(0xFFBAB0AC)),
        ],
        stateCategories: {
          'Assam': 'Zone V (Very high)',
          'Arunachal Pradesh': 'Zone V (Very high)',
          'Nagaland': 'Zone V (Very high)',
          'Manipur': 'Zone V (Very high)',
          'Mizoram': 'Zone V (Very high)',
          'Tripura': 'Zone V (Very high)',
          'Meghalaya': 'Zone V (Very high)',
          'Jammu & Kashmir': 'Zone V (Very high)',
          'Himachal Pradesh': 'Zone IV (High)',
          'Uttarakhand': 'Zone IV (High)',
          'Sikkim': 'Zone IV (High)',
          'Delhi': 'Zone IV (High)',
          'Bihar': 'Zone IV (High)',
          'Gujarat': 'Zone IV (High)',
          'Punjab': 'Zone IV (High)',
          'Haryana': 'Zone IV (High)',
          'Uttar Pradesh': 'Zone III (Moderate)',
          'West Bengal': 'Zone III (Moderate)',
          'Maharashtra': 'Zone III (Moderate)',
          'Kerala': 'Zone III (Moderate)',
          'Andaman & Nicobar': 'Zone V (Very high)',
          'Chandigarh': 'Zone IV (High)',
          'Goa': 'Zone III (Moderate)',
          'Jharkhand': 'Zone II (Low)',
          'Odisha': 'Zone II (Low)',
          'Chhattisgarh': 'Zone II (Low)',
          'Madhya Pradesh': 'Zone II (Low)',
          'Rajasthan': 'Zone II (Low)',
          'Karnataka': 'Zone II (Low)',
          'Andhra Pradesh': 'Zone II (Low)',
          'Tamil Nadu': 'Zone II (Low)',
          'Puducherry': 'Zone II (Low)',
          'Lakshadweep': 'Zone III (Moderate)',
          'Dadra & Nagar Haveli': 'Zone III (Moderate)',
          'Daman & Diu': 'Zone III (Moderate)',
        },
        stateFacts: {
          'Gujarat':
              'Kachchh lies in Zone V; the 2001 Bhuj earthquake (M ~7.7) was a '
              'devastating intra-plate event.',
          'Assam':
              'The entire north-east is Zone V — the 1897 and 1950 Assam '
              'earthquakes were among the largest ever recorded.',
        },
      ),
      ThematicLayer(
        id: 'major_quakes',
        keyPoints: const [
          KeyPoint('Earthquake magnitude is measured on the Richter scale; '
              'intensity on the Mercalli scale.'),
          KeyPoint('Tectonic earthquakes — caused by sliding of rocks along '
              'fault planes — are the most common type.',
              minLevel: ContentLevel.core),
          KeyPoint('Major Indian quakes cluster along the Himalayan thrust '
              'and the Kachchh rift, confirming the plate-boundary control of '
              'seismicity.', minLevel: ContentLevel.advanced),
        ],
        title: 'Major Indian Earthquakes',
        description:
            'Epicentres of notable earthquakes — the natural events that let '
            'scientists probe the earth\'s interior.',
        type: LayerType.markers,
        markers: [
          MapMarker('Bhuj (2001)', 23.42, 70.23,
              note: 'Gujarat — M ~7.7 intra-plate quake, Kachchh'),
          MapMarker('Latur (1993)', 18.40, 76.57,
              note: 'Maharashtra — deadly Deccan stable-region quake'),
          MapMarker('Uttarkashi (1991)', 30.73, 78.45,
              note: 'Uttarakhand — Himalayan thrust earthquake'),
          MapMarker('Assam (1950)', 28.50, 96.50,
              note: 'M ~8.6 — one of the largest continental quakes recorded'),
          MapMarker('Sikkim (2011)', 27.72, 88.06,
              note: 'M ~6.9 Himalayan border earthquake'),
        ],
      ),
    ],
  );

  // ----------------------------------------------------------------------
  // Chapter 4 — Distribution of Oceans and Continents
  // ----------------------------------------------------------------------
  static final _ch4 = Chapter(
    number: 4,
    title: 'Distribution of Oceans and Continents',
    summary:
        'Continental drift and plate tectonics explain the present positions '
        'of land and sea. The Indian Plate broke from Gondwana and drifted '
        'north; its collision with the Eurasian Plate (a convergent boundary) '
        'is still raising the Himalayas. The textbook uses the Indian Plate as '
        'its prime example of a moving plate.',
    layers: [
      ThematicLayer(
        id: 'collision_belt',
        keyPoints: const [
          KeyPoint('The Indian Plate drifted north and collided with the '
              'Eurasian Plate.'),
          KeyPoint('This convergent (collision) boundary folded marine '
              'sediments into the Himalayas; the process is still ongoing.',
              minLevel: ContentLevel.core),
          KeyPoint('The Himalayan crust is exceptionally thick (~70 km) — '
              'evidence of the doubling-up of continental crust at the '
              'collision zone.', minLevel: ContentLevel.advanced),
        ],
        title: 'Indian Plate Collision Belt',
        description:
            'The Himalayan and north-eastern states sit on the suture where '
            'the Indian Plate meets Eurasia — the book\'s flagship example of '
            'plate convergence.',
        type: LayerType.highlight,
        highlightColor: Color(0xFF4E79A7),
        highlightLabel: 'On the Indian Plate collision belt',
        highlightStates: {
          'Jammu & Kashmir',
          'Himachal Pradesh',
          'Uttarakhand',
          'Sikkim',
          'Arunachal Pradesh',
          'Nagaland',
          'Manipur',
          'Mizoram',
          'Assam',
          'Meghalaya',
        },
        stateFacts: {
          'Arunachal Pradesh':
              'Eastern syntaxis of the Himalaya, where the Brahmaputra takes '
              'its great U-turn around Namcha Barwa.',
          'Sikkim':
              'Hosts Kanchenjunga (8,598 m), raised by the continuing '
              'India–Eurasia collision.',
        },
      ),
      ThematicLayer(
        id: 'plate_seas',
        keyPoints: const [
          KeyPoint('Oceans surround the continents and merge into one another; '
              'India faces the Indian Ocean on three sides.'),
          KeyPoint('The peninsula is flanked by the Arabian Sea (west) and the '
              'Bay of Bengal (east), with Sri Lanka and the islands beyond.',
              minLevel: ContentLevel.core),
          KeyPoint('Sea-floor spreading at the mid-Indian-Ocean ridge drives '
              'the continuing northward push of the Indian Plate.',
              minLevel: ContentLevel.advanced),
        ],
        title: 'Indian Plate Margins & Seas',
        description:
            'Reference points marking the drift history and the oceanic '
            'setting of the Indian Plate.',
        type: LayerType.markers,
        markers: [
          MapMarker('Namcha Barwa', 29.63, 95.06,
              note: 'Eastern Himalayan syntaxis of the collision belt'),
          MapMarker('Kanniyakumari', 8.08, 77.54,
              note: 'Tip where Arabian Sea, Bay of Bengal & Indian Ocean meet'),
          MapMarker('Kavaratti', 10.57, 72.64,
              note: 'Lakshadweep, Arabian Sea — on the Indian Plate'),
          MapMarker('Port Blair', 11.62, 92.73,
              note: 'Andaman Sea — near the Indo-Burmese subduction arc'),
        ],
      ),
    ],
  );

  // ----------------------------------------------------------------------
  // Chapter 5 — Geomorphic Processes
  // ----------------------------------------------------------------------
  static final _ch5 = Chapter(
    number: 5,
    title: 'Geomorphic Processes',
    summary:
        'Endogenic forces build relief while exogenic forces (weathering, mass '
        'wasting, erosion) wear it down. Weathering type follows climate: '
        'chemical weathering dominates the humid tropics, physical weathering '
        'the cold mountains and hot deserts. India shows the whole range, from '
        'Himalayan frost-shattering and landslides to deep tropical laterite.',
    layers: [
      ThematicLayer(
        id: 'weathering_regimes',
        keyPoints: const [
          KeyPoint('Weathering is the breakdown of rock in place; its type '
              'depends mainly on climate.'),
          KeyPoint('Chemical weathering dominates the warm humid south; '
              'physical (frost/insolation) weathering dominates cold mountains '
              'and hot deserts.', minLevel: ContentLevel.core),
          KeyPoint('Deep chemical weathering of basalt and gneiss under '
              'heavy rain forms laterite — a key India-specific weathering '
              'product.', minLevel: ContentLevel.advanced),
        ],
        title: 'Dominant Weathering Regimes',
        description:
            'States grouped by their dominant weathering process, which the '
            'chapter links directly to climate.',
        type: LayerType.choropleth,
        legend: const [
          LegendItem('Chemical / Laterisation (humid)', Color(0xFF59A14F)),
          LegendItem('Frost & Physical (mountain)', Color(0xFF4E79A7)),
          LegendItem('Insolation / Mechanical (arid)', Color(0xFFEDC948)),
          LegendItem('Mixed (sub-humid plains)', Color(0xFF76B7B2)),
        ],
        stateCategories: {
          'Kerala': 'Chemical / Laterisation (humid)',
          'Goa': 'Chemical / Laterisation (humid)',
          'Karnataka': 'Chemical / Laterisation (humid)',
          'Maharashtra': 'Chemical / Laterisation (humid)',
          'Assam': 'Chemical / Laterisation (humid)',
          'Meghalaya': 'Chemical / Laterisation (humid)',
          'West Bengal': 'Chemical / Laterisation (humid)',
          'Andaman & Nicobar': 'Chemical / Laterisation (humid)',
          'Jammu & Kashmir': 'Frost & Physical (mountain)',
          'Himachal Pradesh': 'Frost & Physical (mountain)',
          'Uttarakhand': 'Frost & Physical (mountain)',
          'Sikkim': 'Frost & Physical (mountain)',
          'Arunachal Pradesh': 'Frost & Physical (mountain)',
          'Nagaland': 'Frost & Physical (mountain)',
          'Manipur': 'Frost & Physical (mountain)',
          'Mizoram': 'Frost & Physical (mountain)',
          'Tripura': 'Frost & Physical (mountain)',
          'Rajasthan': 'Insolation / Mechanical (arid)',
          'Gujarat': 'Insolation / Mechanical (arid)',
          'Haryana': 'Insolation / Mechanical (arid)',
          'Punjab': 'Insolation / Mechanical (arid)',
          'Delhi': 'Insolation / Mechanical (arid)',
          'Uttar Pradesh': 'Mixed (sub-humid plains)',
          'Bihar': 'Mixed (sub-humid plains)',
          'Madhya Pradesh': 'Mixed (sub-humid plains)',
          'Chhattisgarh': 'Mixed (sub-humid plains)',
          'Jharkhand': 'Mixed (sub-humid plains)',
          'Odisha': 'Mixed (sub-humid plains)',
          'Andhra Pradesh': 'Mixed (sub-humid plains)',
          'Tamil Nadu': 'Mixed (sub-humid plains)',
          'Chandigarh': 'Mixed (sub-humid plains)',
          'Puducherry': 'Mixed (sub-humid plains)',
          'Lakshadweep': 'Chemical / Laterisation (humid)',
          'Dadra & Nagar Haveli': 'Chemical / Laterisation (humid)',
          'Daman & Diu': 'Chemical / Laterisation (humid)',
        },
        stateFacts: {
          'Goa':
              'Thick laterite caps form by intense chemical weathering of '
              'basalt under heavy monsoon rain.',
          'Rajasthan':
              'Diurnal heating and cooling drive insolation weathering and '
              'exfoliation of desert rocks.',
        },
      ),
      ThematicLayer(
        id: 'mass_movement',
        keyPoints: const [
          KeyPoint('Mass movement (landslides, slumps) is gravity moving '
              'weathered material down slopes.'),
          KeyPoint('Steep, rain-soaked, tectonically active Himalayan slopes '
              'are highly prone to landslides.', minLevel: ContentLevel.core),
          KeyPoint('The textbook itself illustrates landslide scars in the '
              'Shiwalik ranges near the India–Nepal border.',
              minLevel: ContentLevel.advanced),
        ],
        title: 'Landslide-Prone Mountain States',
        description:
            'The young, fragile Himalayan and north-eastern states where mass '
            'wasting is the leading exogenic hazard.',
        type: LayerType.highlight,
        highlightColor: Color(0xFF9C755F),
        highlightLabel: 'High landslide susceptibility',
        highlightStates: {
          'Jammu & Kashmir',
          'Himachal Pradesh',
          'Uttarakhand',
          'Sikkim',
          'Arunachal Pradesh',
          'Nagaland',
          'Manipur',
          'Mizoram',
          'Meghalaya',
          'Kerala',
        },
        stateFacts: {
          'Uttarakhand':
              'Shiwalik and Lesser Himalaya slopes — frequent monsoon '
              'landslides, as shown in the chapter.',
          'Kerala':
              'Western Ghats slopes suffer debris flows during intense '
              'monsoon spells.',
        },
      ),
    ],
  );

  // ----------------------------------------------------------------------
  // Chapter 6 — Landforms and their Evolution
  // ----------------------------------------------------------------------
  static final _ch6 = Chapter(
    number: 6,
    title: 'Landforms and their Evolution',
    summary:
        'Running water, glaciers, wind, waves and groundwater each sculpt '
        'distinctive landforms. India displays them all: glacial valleys and '
        'cirques in the Himalayas, vast fluvial plains and deltas, barchan '
        'dunes in the Thar, an erosional west coast and a depositional east '
        'coast, and karst caves in limestone country.',
    layers: [
      ThematicLayer(
        id: 'dominant_agent',
        keyPoints: const [
          KeyPoint('Each geomorphic agent — rivers, ice, wind, waves — leaves '
              'a typical suite of landforms.'),
          KeyPoint('Rivers dominate the plains (floodplains, deltas); glaciers '
              'the high Himalaya; wind the Thar.',
              minLevel: ContentLevel.core),
          KeyPoint('The west coast is a high, rocky retreating (erosional) '
              'coast; the east coast is a low, depositional coast — a contrast '
              'the textbook highlights.', minLevel: ContentLevel.advanced),
        ],
        title: 'Dominant Landform-Building Agent',
        description:
            'States grouped by the geomorphic agent that most shapes their '
            'landscape — glacial, fluvial, aeolian or coastal.',
        type: LayerType.choropleth,
        legend: const [
          LegendItem('Glacial (high Himalaya)', Color(0xFF4E79A7)),
          LegendItem('Fluvial (plains & plateau)', Color(0xFF59A14F)),
          LegendItem('Aeolian (desert)', Color(0xFFEDC948)),
          LegendItem('Coastal / Marine', Color(0xFF76B7B2)),
        ],
        stateCategories: {
          'Jammu & Kashmir': 'Glacial (high Himalaya)',
          'Himachal Pradesh': 'Glacial (high Himalaya)',
          'Uttarakhand': 'Glacial (high Himalaya)',
          'Sikkim': 'Glacial (high Himalaya)',
          'Arunachal Pradesh': 'Glacial (high Himalaya)',
          'Punjab': 'Fluvial (plains & plateau)',
          'Haryana': 'Fluvial (plains & plateau)',
          'Delhi': 'Fluvial (plains & plateau)',
          'Chandigarh': 'Fluvial (plains & plateau)',
          'Uttar Pradesh': 'Fluvial (plains & plateau)',
          'Bihar': 'Fluvial (plains & plateau)',
          'Jharkhand': 'Fluvial (plains & plateau)',
          'Madhya Pradesh': 'Fluvial (plains & plateau)',
          'Chhattisgarh': 'Fluvial (plains & plateau)',
          'Assam': 'Fluvial (plains & plateau)',
          'Nagaland': 'Fluvial (plains & plateau)',
          'Manipur': 'Fluvial (plains & plateau)',
          'Mizoram': 'Fluvial (plains & plateau)',
          'Tripura': 'Fluvial (plains & plateau)',
          'Meghalaya': 'Fluvial (plains & plateau)',
          'Maharashtra': 'Fluvial (plains & plateau)',
          'Rajasthan': 'Aeolian (desert)',
          'Gujarat': 'Coastal / Marine',
          'Goa': 'Coastal / Marine',
          'Karnataka': 'Coastal / Marine',
          'Kerala': 'Coastal / Marine',
          'Tamil Nadu': 'Coastal / Marine',
          'Andhra Pradesh': 'Coastal / Marine',
          'Odisha': 'Coastal / Marine',
          'West Bengal': 'Coastal / Marine',
          'Puducherry': 'Coastal / Marine',
          'Andaman & Nicobar': 'Coastal / Marine',
          'Lakshadweep': 'Coastal / Marine',
          'Daman & Diu': 'Coastal / Marine',
          'Dadra & Nagar Haveli': 'Fluvial (plains & plateau)',
        },
        stateFacts: {
          'Rajasthan':
              'Barchans and other dunes form where wind reworks sand in the '
              'Thar — classic aeolian landforms.',
          'West Bengal':
              'The Ganga–Brahmaputra builds the Sundarban delta on the low '
              'depositional east coast.',
          'Kerala':
              'Wave-cut cliffs and the lagoon-backed Malabar coast typify the '
              'erosional/retreating west coast.',
        },
      ),
      ThematicLayer(
        id: 'signature_landforms',
        keyPoints: const [
          KeyPoint('Glaciers carve U-shaped valleys, cirques and horns in the '
              'high mountains.'),
          KeyPoint('The Bhagirathi emerges from Gaumukh, the snout of the '
              'Gangotri glacier — the book\'s own example of glacial '
              'meltwater.', minLevel: ContentLevel.core),
          KeyPoint('Groundwater dissolves limestone to form karst caves; '
              'Meghalaya hosts some of India\'s longest cave systems.',
              minLevel: ContentLevel.advanced),
        ],
        title: 'Signature Indian Landforms',
        description:
            'Landform sites mentioned in or typifying the chapter — glacial '
            'snouts, deltas, dunes, caves and coral.',
        type: LayerType.markers,
        markers: [
          MapMarker('Gaumukh (Gangotri snout)', 30.93, 79.08,
              note: 'Uttarakhand — source of the Bhagirathi (glacial landform)'),
          MapMarker('Siachen Glacier', 35.42, 77.10,
              note: 'J&K — one of the longest glaciers outside the poles'),
          MapMarker('Sundarban Delta', 21.95, 88.90,
              note: 'West Bengal — world\'s largest delta (fluvio-marine)'),
          MapMarker('Thar dunes (Jaisalmer)', 26.92, 70.91,
              note: 'Rajasthan — barchan and longitudinal dunes (aeolian)'),
          MapMarker('Mawsmai Caves', 25.25, 91.72,
              note: 'Meghalaya — limestone karst caverns'),
          MapMarker('Marina / Coromandel coast', 13.05, 80.28,
              note: 'Tamil Nadu — depositional low east coast'),
        ],
      ),
    ],
  );

  // ----------------------------------------------------------------------
  // Chapter 7 — Composition and Structure of Atmosphere
  // ----------------------------------------------------------------------
  static final _ch7 = Chapter(
    number: 7,
    title: 'Composition and Structure of Atmosphere',
    summary:
        'The atmosphere is layered into the troposphere, stratosphere, '
        'mesosphere, thermosphere and exosphere, and composed mainly of '
        'nitrogen and oxygen with variable water vapour, dust and pollutants. '
        'India\'s air-quality and aerosol patterns reveal these variable '
        'constituents: dust over the north-west, haze over the Gangetic plain, '
        'cleaner mountain and island air.',
    layers: [
      ThematicLayer(
        id: 'aerosol_load',
        keyPoints: const [
          KeyPoint('Besides gases, the atmosphere carries water vapour and '
              'solid particles (dust, smoke) that vary from place to place.'),
          KeyPoint('Dust and aerosols concentrate in dry, windy and densely '
              'populated regions; clean air is found over mountains and '
              'oceans.', minLevel: ContentLevel.core),
          KeyPoint('The Indo-Gangetic Plain traps haze in winter as the '
              'shallow boundary layer holds smoke and dust beneath stable '
              'air.', minLevel: ContentLevel.advanced),
        ],
        title: 'Atmospheric Dust & Aerosol Load',
        description:
            'States grouped by typical aerosol/particulate load — an '
            'illustration of the variable solid constituents of the '
            'atmosphere.',
        type: LayerType.choropleth,
        legend: const [
          LegendItem('Very high (plains haze / dust)', Color(0xFFB71C1C)),
          LegendItem('High', Color(0xFFF28E2B)),
          LegendItem('Moderate', Color(0xFFEDC948)),
          LegendItem('Low (clean mountain/island air)', Color(0xFF59A14F)),
        ],
        stateCategories: {
          'Delhi': 'Very high (plains haze / dust)',
          'Haryana': 'Very high (plains haze / dust)',
          'Punjab': 'Very high (plains haze / dust)',
          'Uttar Pradesh': 'Very high (plains haze / dust)',
          'Bihar': 'Very high (plains haze / dust)',
          'Chandigarh': 'Very high (plains haze / dust)',
          'Rajasthan': 'High',
          'West Bengal': 'High',
          'Madhya Pradesh': 'High',
          'Jharkhand': 'High',
          'Gujarat': 'High',
          'Maharashtra': 'Moderate',
          'Chhattisgarh': 'Moderate',
          'Odisha': 'Moderate',
          'Andhra Pradesh': 'Moderate',
          'Karnataka': 'Moderate',
          'Tamil Nadu': 'Moderate',
          'Puducherry': 'Moderate',
          'Daman & Diu': 'Moderate',
          'Dadra & Nagar Haveli': 'Moderate',
          'Kerala': 'Low (clean mountain/island air)',
          'Goa': 'Low (clean mountain/island air)',
          'Jammu & Kashmir': 'Low (clean mountain/island air)',
          'Himachal Pradesh': 'Low (clean mountain/island air)',
          'Uttarakhand': 'Low (clean mountain/island air)',
          'Sikkim': 'Low (clean mountain/island air)',
          'Arunachal Pradesh': 'Low (clean mountain/island air)',
          'Nagaland': 'Low (clean mountain/island air)',
          'Manipur': 'Low (clean mountain/island air)',
          'Mizoram': 'Low (clean mountain/island air)',
          'Meghalaya': 'Low (clean mountain/island air)',
          'Tripura': 'Low (clean mountain/island air)',
          'Assam': 'Moderate',
          'Andaman & Nicobar': 'Low (clean mountain/island air)',
          'Lakshadweep': 'Low (clean mountain/island air)',
        },
        stateFacts: {
          'Delhi':
              'Winter haze over the Indo-Gangetic Plain — variable solid '
              'constituents (dust, smoke) trapped near the surface.',
          'Rajasthan':
              'Pre-monsoon dust storms loft Thar sand high into the '
              'troposphere.',
        },
      ),
      ThematicLayer(
        id: 'atmos_stations',
        keyPoints: const [
          KeyPoint('Weather happens in the lowest layer, the troposphere, '
              'which is deepest over the equator.'),
          KeyPoint('High-altitude observatories sample the cleaner, thinner '
              'air of the upper troposphere.', minLevel: ContentLevel.core),
          KeyPoint('Water vapour — the most variable gas — decreases with both '
              'altitude and latitude, very high over the south coast and low '
              'over Leh.', minLevel: ContentLevel.advanced),
        ],
        title: 'Atmospheric Observation Sites',
        description:
            'Indian stations sampling different atmospheric conditions, from '
            'humid coast to high, thin mountain air.',
        type: LayerType.markers,
        markers: [
          MapMarker('Leh', 34.15, 77.58,
              note: 'J&K — thin, dry high-altitude air (~3,500 m)'),
          MapMarker('Nainital (ARIES)', 29.36, 79.46,
              note: 'Uttarakhand — high-altitude atmospheric observatory'),
          MapMarker('Thiruvananthapuram', 8.52, 76.94,
              note: 'Kerala — high water-vapour coastal air'),
          MapMarker('Delhi', 28.61, 77.21,
              note: 'High aerosol load on the Gangetic plain'),
        ],
      ),
    ],
  );

  // ----------------------------------------------------------------------
  // Chapter 8 — Solar Radiation, Heat Balance and Temperature
  // ----------------------------------------------------------------------
  static final _ch8 = Chapter(
    number: 8,
    title: 'Solar Radiation, Heat Balance and Temperature',
    summary:
        'Insolation received decreases from the equator poleward and is '
        'modified by altitude, distance from the sea and winds. India shows '
        'the controls vividly: searing summers in the north-west interior, '
        'equable coasts, and cold high mountains. In summer the hot, dry '
        '"loo" wind of the northern plains is a textbook case of heat '
        'advection.',
    layers: [
      ThematicLayer(
        id: 'summer_temperature',
        keyPoints: const [
          KeyPoint('Temperature depends on latitude, altitude, distance from '
              'the sea and prevailing winds.'),
          KeyPoint('Interior north-west India heats most in summer; coasts '
              'stay equable because the sea moderates temperature.',
              minLevel: ContentLevel.core),
          KeyPoint('The "loo" — a hot, dry afternoon wind of the northern '
              'plains — is the book\'s named example of heat advection.',
              minLevel: ContentLevel.advanced),
        ],
        title: 'Mean Summer Temperature Bands',
        description:
            'States grouped by typical May–June heat — illustrating how '
            'latitude, continentality and altitude control insolation and '
            'temperature.',
        type: LayerType.choropleth,
        legend: const [
          LegendItem('Very hot (>40°C, interior)', Color(0xFFB71C1C)),
          LegendItem('Hot (35–40°C)', Color(0xFFF28E2B)),
          LegendItem('Warm/Equable (<35°C, coastal)', Color(0xFFEDC948)),
          LegendItem('Cool (high mountains)', Color(0xFF4E79A7)),
        ],
        stateCategories: {
          'Rajasthan': 'Very hot (>40°C, interior)',
          'Haryana': 'Very hot (>40°C, interior)',
          'Delhi': 'Very hot (>40°C, interior)',
          'Punjab': 'Very hot (>40°C, interior)',
          'Uttar Pradesh': 'Very hot (>40°C, interior)',
          'Madhya Pradesh': 'Very hot (>40°C, interior)',
          'Chandigarh': 'Very hot (>40°C, interior)',
          'Bihar': 'Hot (35–40°C)',
          'Jharkhand': 'Hot (35–40°C)',
          'Chhattisgarh': 'Hot (35–40°C)',
          'Gujarat': 'Hot (35–40°C)',
          'Maharashtra': 'Hot (35–40°C)',
          'Andhra Pradesh': 'Hot (35–40°C)',
          'Odisha': 'Hot (35–40°C)',
          'West Bengal': 'Hot (35–40°C)',
          'Karnataka': 'Hot (35–40°C)',
          'Tamil Nadu': 'Warm/Equable (<35°C, coastal)',
          'Kerala': 'Warm/Equable (<35°C, coastal)',
          'Goa': 'Warm/Equable (<35°C, coastal)',
          'Puducherry': 'Warm/Equable (<35°C, coastal)',
          'Daman & Diu': 'Warm/Equable (<35°C, coastal)',
          'Dadra & Nagar Haveli': 'Warm/Equable (<35°C, coastal)',
          'Andaman & Nicobar': 'Warm/Equable (<35°C, coastal)',
          'Lakshadweep': 'Warm/Equable (<35°C, coastal)',
          'Assam': 'Hot (35–40°C)',
          'Meghalaya': 'Warm/Equable (<35°C, coastal)',
          'Nagaland': 'Cool (high mountains)',
          'Manipur': 'Cool (high mountains)',
          'Mizoram': 'Cool (high mountains)',
          'Tripura': 'Hot (35–40°C)',
          'Jammu & Kashmir': 'Cool (high mountains)',
          'Himachal Pradesh': 'Cool (high mountains)',
          'Uttarakhand': 'Cool (high mountains)',
          'Sikkim': 'Cool (high mountains)',
          'Arunachal Pradesh': 'Cool (high mountains)',
        },
        stateFacts: {
          'Rajasthan':
              'Jodhpur and the Thar can touch ~50°C in summer — peak '
              'continental heating.',
          'Kerala':
              'Maritime influence keeps coastal temperatures equable through '
              'the year.',
        },
      ),
      ThematicLayer(
        id: 'temperature_extremes',
        keyPoints: const [
          KeyPoint('Altitude lowers temperature; distance from the sea '
              'increases its range.'),
          KeyPoint('On a single winter night Drass can fall near −45°C while '
              'Thiruvananthapuram stays around 22°C.',
              minLevel: ContentLevel.core),
          KeyPoint('Such contrasts across India illustrate the latitudinal, '
              'altitudinal and continental controls on the heat balance.',
              minLevel: ContentLevel.advanced),
        ],
        title: 'Temperature Extremes',
        description:
            'Stations marking the hottest, coldest and most equable conditions '
            '— the controls of temperature in action.',
        type: LayerType.markers,
        markers: [
          MapMarker('Drass', 34.43, 75.76,
              note: 'J&K — among the coldest inhabited places, near −45°C'),
          MapMarker('Phalodi/Jodhpur', 27.13, 72.36,
              note: 'Rajasthan — extreme summer heat in the Thar'),
          MapMarker('Thiruvananthapuram', 8.52, 76.94,
              note: 'Kerala — equable maritime climate, ~22°C in winter'),
          MapMarker('Shimla', 31.10, 77.17,
              note: 'Himachal Pradesh — cool due to altitude'),
        ],
      ),
    ],
  );

  // ----------------------------------------------------------------------
  // Chapter 9 — Atmospheric Circulation and Weather Systems
  // ----------------------------------------------------------------------
  static final _ch9 = Chapter(
    number: 9,
    title: 'Atmospheric Circulation and Weather Systems',
    summary:
        'Pressure belts and winds organise global circulation; the seasonal '
        'shift of these belts produces the monsoon, most pronounced over South '
        'Asia. India\'s weather is dominated by the south-west summer monsoon '
        'and the north-east winter monsoon, with western disturbances bringing '
        'winter rain and snow to the north-west.',
    layers: [
      ThematicLayer(
        id: 'monsoon_onset',
        keyPoints: const [
          KeyPoint('The monsoon is a seasonal reversal of winds driven by the '
              'shifting of pressure and wind belts.'),
          KeyPoint('The south-west monsoon enters via the Arabian Sea and Bay '
              'of Bengal branches and advances north-westward.',
              minLevel: ContentLevel.core),
          KeyPoint('Onset is around 1 June over Kerala and the monsoon '
              'normally covers the whole country by mid-July, withdrawing from '
              'the north-west first.', minLevel: ContentLevel.advanced),
        ],
        title: 'South-West Monsoon Onset Timing',
        description:
            'States grouped by the typical arrival window of the south-west '
            'monsoon — the seasonal circulation system in action over India.',
        type: LayerType.choropleth,
        legend: const [
          LegendItem('Early (by 5 June)', Color(0xFF1B5E20)),
          LegendItem('Mid (by 15 June)', Color(0xFF66BB6A)),
          LegendItem('Late (by 1 July)', Color(0xFFC5E1A5)),
          LegendItem('Latest (by 15 July)', Color(0xFFEDC948)),
        ],
        stateCategories: {
          'Kerala': 'Early (by 5 June)',
          'Karnataka': 'Early (by 5 June)',
          'Goa': 'Early (by 5 June)',
          'Tamil Nadu': 'Early (by 5 June)',
          'Andaman & Nicobar': 'Early (by 5 June)',
          'Andhra Pradesh': 'Mid (by 15 June)',
          'Maharashtra': 'Mid (by 15 June)',
          'Odisha': 'Mid (by 15 June)',
          'West Bengal': 'Mid (by 15 June)',
          'Assam': 'Mid (by 15 June)',
          'Meghalaya': 'Mid (by 15 June)',
          'Nagaland': 'Mid (by 15 June)',
          'Manipur': 'Mid (by 15 June)',
          'Mizoram': 'Mid (by 15 June)',
          'Tripura': 'Mid (by 15 June)',
          'Arunachal Pradesh': 'Mid (by 15 June)',
          'Chhattisgarh': 'Late (by 1 July)',
          'Jharkhand': 'Late (by 1 July)',
          'Madhya Pradesh': 'Late (by 1 July)',
          'Bihar': 'Late (by 1 July)',
          'Uttar Pradesh': 'Late (by 1 July)',
          'Gujarat': 'Late (by 1 July)',
          'Sikkim': 'Late (by 1 July)',
          'Puducherry': 'Early (by 5 June)',
          'Lakshadweep': 'Early (by 5 June)',
          'Dadra & Nagar Haveli': 'Mid (by 15 June)',
          'Daman & Diu': 'Mid (by 15 June)',
          'Rajasthan': 'Latest (by 15 July)',
          'Punjab': 'Latest (by 15 July)',
          'Haryana': 'Latest (by 15 July)',
          'Delhi': 'Latest (by 15 July)',
          'Chandigarh': 'Latest (by 15 July)',
          'Himachal Pradesh': 'Latest (by 15 July)',
          'Uttarakhand': 'Latest (by 15 July)',
          'Jammu & Kashmir': 'Latest (by 15 July)',
        },
        stateFacts: {
          'Kerala':
              'Official monsoon onset over India is declared here around 1 '
              'June.',
          'Rajasthan':
              'The monsoon reaches the north-west last and withdraws from it '
              'first.',
        },
      ),
      ThematicLayer(
        id: 'western_disturbances',
        keyPoints: const [
          KeyPoint('Travelling low-pressure systems can bring weather far from '
              'their source region.'),
          KeyPoint('Western disturbances are extra-tropical storms from the '
              'Mediterranean that bring winter rain and snow to north-west '
              'India.', minLevel: ContentLevel.core),
          KeyPoint('Their winter rain is vital for rabi crops (wheat) in '
              'Punjab, Haryana and the western Gangetic plain.',
              minLevel: ContentLevel.advanced),
        ],
        title: 'Western Disturbance Belt',
        description:
            'States that receive winter precipitation from eastward-moving '
            'western disturbances — a non-monsoon weather system.',
        type: LayerType.highlight,
        highlightColor: Color(0xFF4E79A7),
        highlightLabel: 'Affected by western disturbances',
        highlightStates: {
          'Jammu & Kashmir',
          'Himachal Pradesh',
          'Uttarakhand',
          'Punjab',
          'Haryana',
          'Delhi',
          'Chandigarh',
          'Rajasthan',
          'Uttar Pradesh',
        },
        stateFacts: {
          'Jammu & Kashmir':
              'Heavy winter snowfall from western disturbances feeds the '
              'Himalayan glaciers and rivers.',
          'Punjab':
              'Winter rain from western disturbances is crucial for the wheat '
              '(rabi) crop.',
        },
      ),
    ],
  );

  // ----------------------------------------------------------------------
  // Chapter 10 — Water in the Atmosphere
  // ----------------------------------------------------------------------
  static final _ch10 = Chapter(
    number: 10,
    title: 'Water in the Atmosphere',
    summary:
        'Humidity, condensation and precipitation move water through the air. '
        'Rainfall type — convectional, orographic or cyclonic — shapes its '
        'distribution. India shows orographic rain on the windward Western '
        'Ghats and Khasi Hills (Mawsynram, the wettest place on earth) and '
        'sharp rain-shadow deserts to leeward.',
    layers: [
      ThematicLayer(
        id: 'rainfall_bands',
        keyPoints: const [
          KeyPoint('Precipitation results from condensation of water vapour; '
              'its amount varies hugely across India.'),
          KeyPoint('Orographic uplift gives the windward Western Ghats and '
              'north-east over 200 cm, while leeward areas lie in rain '
              'shadow.', minLevel: ContentLevel.core),
          KeyPoint('Mawsynram (Meghalaya) records the highest average rainfall '
              'on earth; western Rajasthan gets under 20 cm.',
              minLevel: ContentLevel.advanced),
        ],
        title: 'Annual Rainfall Distribution',
        description:
            'States grouped into rainfall bands — the spatial expression of '
            'atmospheric water and the rainfall-producing mechanisms.',
        type: LayerType.choropleth,
        legend: const [
          LegendItem('Very high (>200 cm)', Color(0xFF1B5E20)),
          LegendItem('High (100–200 cm)', Color(0xFF66BB6A)),
          LegendItem('Moderate (60–100 cm)', Color(0xFFC5E1A5)),
          LegendItem('Scanty (<60 cm)', Color(0xFFEDC948)),
        ],
        stateCategories: {
          'Meghalaya': 'Very high (>200 cm)',
          'Assam': 'Very high (>200 cm)',
          'Arunachal Pradesh': 'Very high (>200 cm)',
          'Kerala': 'Very high (>200 cm)',
          'Goa': 'Very high (>200 cm)',
          'Sikkim': 'Very high (>200 cm)',
          'Andaman & Nicobar': 'Very high (>200 cm)',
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
          'Karnataka': 'High (100–200 cm)',
          'Uttar Pradesh': 'Moderate (60–100 cm)',
          'Madhya Pradesh': 'Moderate (60–100 cm)',
          'Andhra Pradesh': 'Moderate (60–100 cm)',
          'Tamil Nadu': 'Moderate (60–100 cm)',
          'Himachal Pradesh': 'Moderate (60–100 cm)',
          'Delhi': 'Moderate (60–100 cm)',
          'Chandigarh': 'Moderate (60–100 cm)',
          'Puducherry': 'Moderate (60–100 cm)',
          'Daman & Diu': 'Moderate (60–100 cm)',
          'Dadra & Nagar Haveli': 'High (100–200 cm)',
          'Lakshadweep': 'High (100–200 cm)',
          'Rajasthan': 'Scanty (<60 cm)',
          'Gujarat': 'Scanty (<60 cm)',
          'Haryana': 'Scanty (<60 cm)',
          'Punjab': 'Scanty (<60 cm)',
          'Jammu & Kashmir': 'Scanty (<60 cm)',
        },
        stateFacts: {
          'Meghalaya':
              'Mawsynram in the Khasi Hills — highest average rainfall in the '
              'world, by orographic uplift.',
          'Jammu & Kashmir':
              'Leh and Ladakh lie in a high-altitude rain shadow with very '
              'low precipitation.',
        },
      ),
      ThematicLayer(
        id: 'rainfall_extremes',
        keyPoints: const [
          KeyPoint('Mountains force moist air to rise, cool and release '
              'orographic rain on their windward side.'),
          KeyPoint('Mawsynram and Cherrapunji (Meghalaya) are the wettest '
              'places on earth.', minLevel: ContentLevel.core),
          KeyPoint('Just leeward, the Shillong plateau and the Thar show how '
              'rain shadow and descending air suppress precipitation.',
              minLevel: ContentLevel.advanced),
        ],
        title: 'Rainfall Extremes & Stations',
        description:
            'Wettest and driest sites — vivid endpoints of atmospheric water '
            'distribution over India.',
        type: LayerType.markers,
        markers: [
          MapMarker('Mawsynram', 25.30, 91.58,
              note: 'Meghalaya — wettest place on earth (orographic)'),
          MapMarker('Cherrapunji', 25.30, 91.70,
              note: 'Meghalaya — extreme monsoon rainfall'),
          MapMarker('Agumbe', 13.50, 75.09,
              note: 'Karnataka — "Cherrapunji of the South", Western Ghats'),
          MapMarker('Leh', 34.15, 77.58,
              note: 'J&K — cold desert rain shadow, very little rain'),
          MapMarker('Jaisalmer', 26.92, 70.91,
              note: 'Rajasthan — among the driest stations in India'),
        ],
      ),
    ],
  );

  // ----------------------------------------------------------------------
  // Chapter 11 — World Climate and Climate Change
  // ----------------------------------------------------------------------
  static final _ch11 = Chapter(
    number: 11,
    title: 'World Climate and Climate Change',
    summary:
        'Koeppen classified climates by temperature and precipitation, using '
        'letter codes. Most of the Indian peninsula falls in his Am (tropical '
        'monsoon) type. India also records past climate change — Rajasthan was '
        'wet around 8000 BC — and faces present warming, sea-level rise and '
        'glacier retreat.',
    layers: [
      ThematicLayer(
        id: 'koeppen_types',
        keyPoints: const [
          KeyPoint('Koeppen\'s scheme labels climates with capital and small '
              'letters based on temperature and rainfall.'),
          KeyPoint('Most of the Indian peninsula is Am — tropical monsoon — '
              'with heavy summer rain and a dry winter.',
              minLevel: ContentLevel.core),
          KeyPoint('North Indian plains are Cwg (humid subtropical, dry '
              'winter); the Thar is BWh (hot desert); high Himalaya is E '
              '(tundra/ice).', minLevel: ContentLevel.advanced),
        ],
        title: 'Koeppen Climate Types of India',
        description:
            'States grouped by their dominant Koeppen climate type — directly '
            'applying the chapter\'s classification (Am, Aw, BWh, BSh, Cwg, '
            'E).',
        type: LayerType.choropleth,
        legend: const [
          LegendItem('Am – Tropical monsoon', Color(0xFF1B5E20)),
          LegendItem('Aw – Tropical wet & dry', Color(0xFF66BB6A)),
          LegendItem('Cwg – Humid subtropical', Color(0xFF76B7B2)),
          LegendItem('BShw – Semi-arid steppe', Color(0xFFEDC948)),
          LegendItem('BWhw – Hot desert', Color(0xFFF28E2B)),
          LegendItem('E – Mountain tundra/ice', Color(0xFF4E79A7)),
        ],
        stateCategories: {
          'Kerala': 'Am – Tropical monsoon',
          'Goa': 'Am – Tropical monsoon',
          'Karnataka': 'Am – Tropical monsoon',
          'Maharashtra': 'Am – Tropical monsoon',
          'Andaman & Nicobar': 'Am – Tropical monsoon',
          'Lakshadweep': 'Am – Tropical monsoon',
          'Assam': 'Am – Tropical monsoon',
          'Meghalaya': 'Am – Tropical monsoon',
          'Mizoram': 'Am – Tropical monsoon',
          'Tripura': 'Am – Tropical monsoon',
          'Andhra Pradesh': 'Aw – Tropical wet & dry',
          'Tamil Nadu': 'Aw – Tropical wet & dry',
          'Odisha': 'Aw – Tropical wet & dry',
          'Chhattisgarh': 'Aw – Tropical wet & dry',
          'Madhya Pradesh': 'Aw – Tropical wet & dry',
          'Jharkhand': 'Aw – Tropical wet & dry',
          'Puducherry': 'Aw – Tropical wet & dry',
          'Dadra & Nagar Haveli': 'Aw – Tropical wet & dry',
          'Daman & Diu': 'Aw – Tropical wet & dry',
          'Uttar Pradesh': 'Cwg – Humid subtropical',
          'Bihar': 'Cwg – Humid subtropical',
          'West Bengal': 'Cwg – Humid subtropical',
          'Delhi': 'Cwg – Humid subtropical',
          'Chandigarh': 'Cwg – Humid subtropical',
          'Nagaland': 'Cwg – Humid subtropical',
          'Manipur': 'Cwg – Humid subtropical',
          'Arunachal Pradesh': 'Cwg – Humid subtropical',
          'Sikkim': 'Cwg – Humid subtropical',
          'Punjab': 'BShw – Semi-arid steppe',
          'Haryana': 'BShw – Semi-arid steppe',
          'Gujarat': 'BShw – Semi-arid steppe',
          'Rajasthan': 'BWhw – Hot desert',
          'Jammu & Kashmir': 'E – Mountain tundra/ice',
          'Himachal Pradesh': 'E – Mountain tundra/ice',
          'Uttarakhand': 'E – Mountain tundra/ice',
        },
        stateFacts: {
          'Maharashtra':
              'Am — most of the peninsula falls in Koeppen\'s tropical monsoon '
              'type, as the book notes.',
          'Rajasthan':
              'BWhw — the Thar is a hot desert with scanty, erratic rainfall.',
          'Uttarakhand':
              'High Himalaya is Koeppen E — perpetual frost above the '
              'snowline.',
        },
      ),
      ThematicLayer(
        id: 'climate_change_glaciers',
        keyPoints: const [
          KeyPoint('Climate has changed through earth history and is changing '
              'now due to global warming.'),
          KeyPoint('Warming is causing Himalayan glaciers to retreat, '
              'threatening the rivers they feed.',
              minLevel: ContentLevel.core),
          KeyPoint('Rajasthan was wet and cool around 8000 BC and hosted the '
              'Harappans before drying — a recorded natural climate shift.',
              minLevel: ContentLevel.advanced),
        ],
        title: 'Climate Change Indicators',
        description:
            'Sites showing climate change in India — retreating glaciers and '
            'the once-wet Thar of the chapter\'s palaeoclimate example.',
        type: LayerType.markers,
        markers: [
          MapMarker('Gangotri Glacier', 30.93, 79.08,
              note: 'Uttarakhand — measurably retreating Himalayan glacier'),
          MapMarker('Siachen Glacier', 35.42, 77.10,
              note: 'J&K — monitored for warming-driven retreat'),
          MapMarker('Sundarbans (sea-level rise)', 21.95, 88.90,
              note: 'West Bengal — low islands threatened by rising seas'),
          MapMarker('Kalibangan (Thar)', 29.47, 74.13,
              note: 'Rajasthan — Harappan site; region was once wetter'),
        ],
      ),
    ],
  );

  // ----------------------------------------------------------------------
  // Chapter 12 — Water (Oceans)
  // ----------------------------------------------------------------------
  static final _ch12 = Chapter(
    number: 12,
    title: 'Water (Oceans)',
    summary:
        'The oceans occupy the great depressions of the crust and show '
        'distinctive relief and salinity. India borders the Indian Ocean — the '
        'Arabian Sea to the west and the Bay of Bengal to the east — and holds '
        'an Exclusive Economic Zone of about 2 million sq km. The Bay of Bengal '
        'is fresher (river input); the Arabian Sea is saltier.',
    layers: [
      ThematicLayer(
        id: 'maritime_states',
        keyPoints: const [
          KeyPoint('Oceans cover most of the earth and merge into one '
              'another; India faces the Indian Ocean on three sides.'),
          KeyPoint('Nine states and four union territories form India\'s '
              'mainland-and-island coast.', minLevel: ContentLevel.core),
          KeyPoint('The coastline supports a ~2 million sq km Exclusive '
              'Economic Zone (EEZ) with major fisheries and offshore oil '
              '(Mumbai High).', minLevel: ContentLevel.advanced),
        ],
        title: 'Maritime (Coastal) States',
        description:
            'States and union territories that border the sea — the human '
            'interface with India\'s portion of the Indian Ocean.',
        type: LayerType.highlight,
        highlightColor: Color(0xFF1565C0),
        highlightLabel: 'Maritime state / UT',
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
          'Gujarat':
              'Longest coastline of any Indian state; Gulf of Khambhat and '
              'Gulf of Kachchh.',
          'Maharashtra':
              'Mumbai High offshore oilfield lies in its EEZ on the '
              'continental shelf.',
        },
      ),
      ThematicLayer(
        id: 'sea_salinity',
        keyPoints: const [
          KeyPoint('Ocean salinity varies with evaporation, rainfall and '
              'freshwater inflow.'),
          KeyPoint('The Arabian Sea is more saline (high evaporation, little '
              'river input) than the Bay of Bengal.',
              minLevel: ContentLevel.core),
          KeyPoint('Huge discharge from the Ganga–Brahmaputra and Godavari '
              'keeps the northern Bay of Bengal relatively fresh.',
              minLevel: ContentLevel.advanced),
        ],
        title: 'Sea Salinity Around India',
        description:
            'Coastal states grouped by the salinity of their adjoining sea — '
            'the saltier Arabian Sea versus the fresher Bay of Bengal.',
        type: LayerType.choropleth,
        legend: const [
          LegendItem('High salinity (Arabian Sea)', Color(0xFFF28E2B)),
          LegendItem('Lower salinity (Bay of Bengal)', Color(0xFF76B7B2)),
          LegendItem('Interior (no coast)', Color(0xFFBAB0AC)),
        ],
        stateCategories: {
          'Gujarat': 'High salinity (Arabian Sea)',
          'Maharashtra': 'High salinity (Arabian Sea)',
          'Goa': 'High salinity (Arabian Sea)',
          'Karnataka': 'High salinity (Arabian Sea)',
          'Kerala': 'High salinity (Arabian Sea)',
          'Lakshadweep': 'High salinity (Arabian Sea)',
          'Daman & Diu': 'High salinity (Arabian Sea)',
          'Tamil Nadu': 'Lower salinity (Bay of Bengal)',
          'Puducherry': 'Lower salinity (Bay of Bengal)',
          'Andhra Pradesh': 'Lower salinity (Bay of Bengal)',
          'Odisha': 'Lower salinity (Bay of Bengal)',
          'West Bengal': 'Lower salinity (Bay of Bengal)',
          'Andaman & Nicobar': 'Lower salinity (Bay of Bengal)',
          'Rajasthan': 'Interior (no coast)',
          'Punjab': 'Interior (no coast)',
          'Haryana': 'Interior (no coast)',
          'Delhi': 'Interior (no coast)',
          'Chandigarh': 'Interior (no coast)',
          'Uttar Pradesh': 'Interior (no coast)',
          'Bihar': 'Interior (no coast)',
          'Jharkhand': 'Interior (no coast)',
          'Madhya Pradesh': 'Interior (no coast)',
          'Chhattisgarh': 'Interior (no coast)',
          'Uttarakhand': 'Interior (no coast)',
          'Himachal Pradesh': 'Interior (no coast)',
          'Jammu & Kashmir': 'Interior (no coast)',
          'Sikkim': 'Interior (no coast)',
          'Assam': 'Interior (no coast)',
          'Arunachal Pradesh': 'Interior (no coast)',
          'Nagaland': 'Interior (no coast)',
          'Manipur': 'Interior (no coast)',
          'Mizoram': 'Interior (no coast)',
          'Meghalaya': 'Interior (no coast)',
          'Tripura': 'Interior (no coast)',
          'Dadra & Nagar Haveli': 'Interior (no coast)',
        },
        stateFacts: {
          'Gujarat':
              'Bordering the highly saline Arabian Sea; salt is produced along '
              'the Rann and Gulf coasts.',
          'West Bengal':
              'Northern Bay of Bengal is freshened by the enormous '
              'Ganga–Brahmaputra discharge.',
        },
      ),
    ],
  );

  // ----------------------------------------------------------------------
  // Chapter 13 — Movements of Ocean Water
  // ----------------------------------------------------------------------
  static final _ch13 = Chapter(
    number: 13,
    title: 'Movements of Ocean Water',
    summary:
        'Ocean water moves as waves, tides and currents. In the monsoon-driven '
        'northern Indian Ocean, currents reverse seasonally. Tides shape the '
        'Indian coast — the Gulf of Khambhat and Kachchh have among the '
        'highest tidal ranges — and tropical cyclones in the Bay of Bengal '
        'drive destructive storm surges onto the east coast.',
    layers: [
      ThematicLayer(
        id: 'cyclone_risk',
        keyPoints: const [
          KeyPoint('Tropical cyclones form over warm tropical oceans; in the '
              'Indian Ocean they are simply called "cyclones".'),
          KeyPoint('The Bay of Bengal coast is far more cyclone-prone than the '
              'Arabian Sea coast.', minLevel: ContentLevel.core),
          KeyPoint('Storm surges — wind-driven rises in sea level — cause most '
              'cyclone deaths along the low east coast and deltas.',
              minLevel: ContentLevel.advanced),
        ],
        title: 'Coastal Cyclone Risk',
        description:
            'Coastal states grouped by tropical-cyclone exposure — a direct '
            'consequence of ocean and atmosphere interaction.',
        type: LayerType.choropleth,
        legend: const [
          LegendItem('Very high (Bay of Bengal)', Color(0xFFB71C1C)),
          LegendItem('Moderate (Arabian Sea)', Color(0xFFF28E2B)),
          LegendItem('Low / interior', Color(0xFFBAB0AC)),
        ],
        stateCategories: {
          'Odisha': 'Very high (Bay of Bengal)',
          'West Bengal': 'Very high (Bay of Bengal)',
          'Andhra Pradesh': 'Very high (Bay of Bengal)',
          'Tamil Nadu': 'Very high (Bay of Bengal)',
          'Puducherry': 'Very high (Bay of Bengal)',
          'Andaman & Nicobar': 'Very high (Bay of Bengal)',
          'Gujarat': 'Moderate (Arabian Sea)',
          'Maharashtra': 'Moderate (Arabian Sea)',
          'Goa': 'Moderate (Arabian Sea)',
          'Karnataka': 'Moderate (Arabian Sea)',
          'Kerala': 'Moderate (Arabian Sea)',
          'Lakshadweep': 'Moderate (Arabian Sea)',
          'Daman & Diu': 'Moderate (Arabian Sea)',
          'Rajasthan': 'Low / interior',
          'Punjab': 'Low / interior',
          'Haryana': 'Low / interior',
          'Delhi': 'Low / interior',
          'Chandigarh': 'Low / interior',
          'Uttar Pradesh': 'Low / interior',
          'Bihar': 'Low / interior',
          'Jharkhand': 'Low / interior',
          'Madhya Pradesh': 'Low / interior',
          'Chhattisgarh': 'Low / interior',
          'Uttarakhand': 'Low / interior',
          'Himachal Pradesh': 'Low / interior',
          'Jammu & Kashmir': 'Low / interior',
          'Sikkim': 'Low / interior',
          'Assam': 'Low / interior',
          'Arunachal Pradesh': 'Low / interior',
          'Nagaland': 'Low / interior',
          'Manipur': 'Low / interior',
          'Mizoram': 'Low / interior',
          'Meghalaya': 'Low / interior',
          'Tripura': 'Low / interior',
          'Dadra & Nagar Haveli': 'Low / interior',
        },
        stateFacts: {
          'Odisha':
              'Repeatedly struck by severe Bay of Bengal cyclones (e.g. the '
              '1999 Super Cyclone, Fani 2019).',
          'Andhra Pradesh':
              'Long, low Coromandel-type coast highly exposed to cyclonic '
              'storm surges.',
        },
      ),
      ThematicLayer(
        id: 'tides_currents',
        keyPoints: const [
          KeyPoint('Tides are the periodic rise and fall of the sea caused by '
              'the gravitational pull of the moon and sun.'),
          KeyPoint('Funnel-shaped gulfs amplify tides; the Gulf of Khambhat '
              'and Kachchh have among the highest tidal ranges in India.',
              minLevel: ContentLevel.core),
          KeyPoint('Northern Indian Ocean currents reverse with the monsoon — '
              'a circulation unique to this seasonally driven basin.',
              minLevel: ContentLevel.advanced),
        ],
        title: 'Tides, Surges & Currents',
        description:
            'Sites of notable ocean-water movement — high-tidal gulfs, '
            'cyclone landfalls and the tsunami of 2004.',
        type: LayerType.markers,
        markers: [
          MapMarker('Gulf of Khambhat', 21.50, 72.50,
              note: 'Gujarat — among the highest tidal ranges in India'),
          MapMarker('Gulf of Kachchh', 22.60, 69.80,
              note: 'Gujarat — strong tides; proposed tidal power sites'),
          MapMarker('Paradip', 20.27, 86.61,
              note: 'Odisha — frequent Bay of Bengal cyclone landfalls'),
          MapMarker('Indira Point', 6.75, 93.84,
              note: 'A&N — submerged by the 2004 Indian Ocean tsunami'),
          MapMarker('Nagapattinam', 10.77, 79.84,
              note: 'Tamil Nadu — heavy 2004 tsunami impact'),
        ],
      ),
    ],
  );

  // ----------------------------------------------------------------------
  // Chapter 14 — Life on the Earth (Biodiversity)
  // ----------------------------------------------------------------------
  static final _ch14 = Chapter(
    number: 14,
    title: 'Life on the Earth (Biodiversity)',
    summary:
        'The biosphere links the lithosphere, atmosphere and hydrosphere, and '
        'biodiversity sustains all life. India is a mega-diverse country with '
        'four global biodiversity hotspots, eighteen biosphere reserves, and '
        'endemic-rich realms like the Western Ghats. The Wildlife (Protection) '
        'Act, 1972 underpins conservation.',
    layers: [
      ThematicLayer(
        id: 'biodiversity_hotspots',
        keyPoints: const [
          KeyPoint('Biodiversity is the variety of life; some regions are '
              'exceptionally rich "hotspots".'),
          KeyPoint('India has four global biodiversity hotspots: the '
              'Himalaya, the Western Ghats, the Indo-Burma region and '
              'Sundaland (Nicobar).', minLevel: ContentLevel.core),
          KeyPoint('Hotspots are defined by high endemism plus severe habitat '
              'loss; the Western Ghats hosts many endemic species, as the '
              'chapter illustrates.', minLevel: ContentLevel.advanced),
        ],
        title: 'Biodiversity Hotspot Regions',
        description:
            'States grouped by the global biodiversity hotspot they belong to '
            '— India\'s contribution to "Life on the Earth".',
        type: LayerType.choropleth,
        legend: const [
          LegendItem('Himalaya hotspot', Color(0xFF4E79A7)),
          LegendItem('Western Ghats hotspot', Color(0xFF59A14F)),
          LegendItem('Indo-Burma hotspot', Color(0xFFB07AA1)),
          LegendItem('Sundaland (Nicobar) hotspot', Color(0xFFE15759)),
          LegendItem('Outside hotspot', Color(0xFFBAB0AC)),
        ],
        stateCategories: {
          'Jammu & Kashmir': 'Himalaya hotspot',
          'Himachal Pradesh': 'Himalaya hotspot',
          'Uttarakhand': 'Himalaya hotspot',
          'Sikkim': 'Himalaya hotspot',
          'Arunachal Pradesh': 'Himalaya hotspot',
          'Kerala': 'Western Ghats hotspot',
          'Karnataka': 'Western Ghats hotspot',
          'Goa': 'Western Ghats hotspot',
          'Maharashtra': 'Western Ghats hotspot',
          'Tamil Nadu': 'Western Ghats hotspot',
          'Assam': 'Indo-Burma hotspot',
          'Meghalaya': 'Indo-Burma hotspot',
          'Nagaland': 'Indo-Burma hotspot',
          'Manipur': 'Indo-Burma hotspot',
          'Mizoram': 'Indo-Burma hotspot',
          'Tripura': 'Indo-Burma hotspot',
          'Andaman & Nicobar': 'Sundaland (Nicobar) hotspot',
          'Punjab': 'Outside hotspot',
          'Haryana': 'Outside hotspot',
          'Delhi': 'Outside hotspot',
          'Chandigarh': 'Outside hotspot',
          'Uttar Pradesh': 'Outside hotspot',
          'Bihar': 'Outside hotspot',
          'Jharkhand': 'Outside hotspot',
          'West Bengal': 'Outside hotspot',
          'Odisha': 'Outside hotspot',
          'Chhattisgarh': 'Outside hotspot',
          'Madhya Pradesh': 'Outside hotspot',
          'Rajasthan': 'Outside hotspot',
          'Gujarat': 'Outside hotspot',
          'Andhra Pradesh': 'Outside hotspot',
          'Puducherry': 'Outside hotspot',
          'Lakshadweep': 'Outside hotspot',
          'Daman & Diu': 'Outside hotspot',
          'Dadra & Nagar Haveli': 'Western Ghats hotspot',
        },
        stateFacts: {
          'Kerala':
              'Western Ghats — exceptionally rich endemism; the book shows a '
              'rare endemic tree of the southern Western Ghats.',
          'Arunachal Pradesh':
              'Eastern Himalaya hotspot — a global centre of plant and animal '
              'diversity.',
        },
      ),
      ThematicLayer(
        id: 'biosphere_reserves',
        keyPoints: const [
          KeyPoint('Biosphere reserves and national parks protect ecosystems '
              'and species.'),
          KeyPoint('The Wildlife (Protection) Act, 1972 created the legal '
              'basis for parks, sanctuaries and biosphere reserves in India.',
              minLevel: ContentLevel.core),
          KeyPoint('India set up eighteen biosphere reserves; Lakshadweep and '
              'the Gulf of Mannar protect coral-reef biodiversity.',
              minLevel: ContentLevel.advanced),
        ],
        title: 'Biosphere Reserves & Reefs',
        description:
            'A selection of India\'s biosphere reserves and coral-reef sites '
            'conserving "Life on the Earth".',
        type: LayerType.markers,
        markers: [
          MapMarker('Nilgiri Biosphere', 11.50, 76.60,
              note: 'TN/Kerala/Karnataka — India\'s first biosphere reserve'),
          MapMarker('Nanda Devi Biosphere', 30.42, 79.97,
              note: 'Uttarakhand — Himalayan high-altitude reserve'),
          MapMarker('Sundarbans Biosphere', 21.95, 88.90,
              note: 'West Bengal — mangroves, Royal Bengal tiger'),
          MapMarker('Gulf of Mannar', 9.10, 79.10,
              note: 'Tamil Nadu — coral reefs and marine biodiversity'),
          MapMarker('Great Nicobar Biosphere', 7.00, 93.83,
              note: 'A&N — Sundaland hotspot, evergreen rainforest'),
          MapMarker('Agasthyamalai', 8.62, 77.27,
              note: 'Kerala/TN — southern Western Ghats endemism'),
          MapMarker('Lakshadweep reefs', 10.57, 72.64,
              note: 'Coral atolls — reef biodiversity in the Arabian Sea'),
        ],
      ),
    ],
  );
}
