import '../../domain/entities/additive.dart';

final List<Additive> additiveRiskList = [
  // High-risk / strictly flagged (mostly synthetic dyes & controversial additives)
  Additive(
    id: "e102",
    name: "Tartrazine (Yellow 5)",
    description: "Synthetic dye — linked to allergies and behavioral effects.",
    penalty: 9,
  ),
  Additive(
    id: "e104",
    name: "Quinoline Yellow",
    description: "Synthetic dye — allergy & behavioral concerns.",
    penalty: 9,
  ),
  Additive(
    id: "e110",
    name: "Sunset Yellow (Yellow 6)",
    description: "Synthetic dye — behavioral and animal study concerns.",
    penalty: 9,
  ),
  Additive(
    id: "e122",
    name: "Carmoisine / Azorubine",
    description: "Red dye — allergy & hyperactivity links.",
    penalty: 9,
  ),
  Additive(
    id: "e123",
    name: "Amaranth",
    description: "Red dye — banned in some countries; flagged in studies.",
    penalty: 9,
  ),
  Additive(
    id: "e124",
    name: "Ponceau 4R",
    description: "Synthetic red dye — allergy & behavioral concerns.",
    penalty: 9,
  ),
  Additive(
    id: "e127",
    name: "Erythrosine",
    description: "Red dye — thyroid and behavior concerns in some studies.",
    penalty: 9,
  ),
  Additive(
    id: "e129",
    name: "Allura Red AC (Red 40)",
    description: "Common artificial red dye — linked to behavior issues.",
    penalty: 9,
  ),

  // Medium-high synthetic dyes
  Additive(
    id: "e131",
    name: "Patent Blue",
    description: "Coal-tar blue dye; flagged in some sources.",
    penalty: 5,
  ),
  Additive(
    id: "e132",
    name: "Indigo Carmine",
    description: "Synthetic blue dye; potential toxicity notes.",
    penalty: 5,
  ),
  Additive(
    id: "e133",
    name: "Brilliant Blue FCF",
    description: "Artificial blue dye included in 'avoid' lists.",
    penalty: 5,
  ),
  Additive(
    id: "e151",
    name: "Brilliant Black BN",
    description: "Synthetic black dye (coal-tar family).",
    penalty: 5,
  ),
  Additive(
    id: "e140",
    name: "Chlorophyllin (when synthetic)",
    description: "Some forms controversial; flagged sometimes.",
    penalty: 5,
  ),

  // Preservatives / antioxidants / nitrites (medium to high)
  Additive(
    id: "e210",
    name: "Benzoic acid",
    description: "Precursor to sodium benzoate; concern with vit C.",
    penalty: 5,
  ),
  Additive(
    id: "e211",
    name: "Sodium Benzoate",
    description: "Can form benzene with vitamin C; concern.",
    penalty: 5,
  ),
  Additive(
    id: "e219",
    name: "Sodium ethyl para-hydroxybenzoate",
    description: "Paraben-like preservative (flagged).",
    penalty: 5,
  ),
  Additive(
    id: "e249",
    name: "Potassium nitrite",
    description: "Nitrite — nitrosamine formation risk.",
    penalty: 9,
  ),
  Additive(
    id: "e250",
    name: "Sodium nitrite",
    description: "Nitrite — linked to nitrosamines and cancer risk.",
    penalty: 9,
  ),
  Additive(
    id: "e251",
    name: "Sodium nitrate",
    description: "Nitrate — processed meat concern.",
    penalty: 9,
  ),

  // Antioxidants suspected problematic
  Additive(
    id: "e320",
    name: "BHA",
    description:
        "Butylated hydroxyanisole — possible carcinogen/endocrine disruptor.",
    penalty: 5,
  ),
  Additive(
    id: "e321",
    name: "BHT",
    description: "Butylated hydroxytoluene — similar concerns.",
    penalty: 5,
  ),

  // Emulsifiers / thickeners / stabilizers (flagged by some studies)
  Additive(
    id: "e407",
    name: "Carrageenan",
    description: "Thickener; linked to digestive inflammation in some studies.",
    penalty: 5,
  ),
  Additive(
    id: "e471",
    name: "Mono- and diglycerides of fatty acids",
    description: "Emulsifier — controversial in ultra-processed foods.",
    penalty: 2,
  ),
  Additive(
    id: "e472",
    name: "Esters of mono- and diglycerides",
    description: "Emulsifiers: some flagged for gut effects in studies.",
    penalty: 2,
  ),
  Additive(
    id: "e473",
    name: "Sucrose esters",
    description: "Emulsifier family; limited concern.",
    penalty: 2,
  ),
  Additive(
    id: "e474",
    name: "Sucrose esters of fatty acids",
    description: "Emulsifier family; limited concern.",
    penalty: 2,
  ),

  // Flavor enhancers & nucleotide boosters
  Additive(
    id: "e621",
    name: "MSG (Monosodium glutamate)",
    description:
        "Flavor enhancer — controversial; some sensitive people react.",
    penalty: 2,
  ),
  Additive(
    id: "e627",
    name: "Disodium guanylate",
    description: "Flavor enhancer — often used with MSG; additive effect.",
    penalty: 5,
  ),
  Additive(
    id: "e631",
    name: "Disodium inosinate",
    description: "Flavor enhancer — used with MSG; flagged sometimes.",
    penalty: 5,
  ),
  Additive(
    id: "e635",
    name: "Disodium 5'-ribonucleotides",
    description: "Flavor booster often used with MSG.",
    penalty: 5,
  ),

  // Artificial sweeteners & sugar substitutes (flagged by some sources)
  Additive(
    id: "e950",
    name: "Acesulfame K",
    description: "Artificial sweetener; debated safety/tolerance.",
    penalty: 5,
  ),
  Additive(
    id: "e951",
    name: "Aspartame",
    description: "Artificial sweetener; controversial, some regulatory limits.",
    penalty: 5,
  ),
  Additive(
    id: "e952",
    name: "Cyclamate",
    description: "Banned in some countries historically; flagged.",
    penalty: 5,
  ),
  Additive(
    id: "e955",
    name: "Sucralose",
    description: "Artificial sweetener; gut microbiome questions.",
    penalty: 5,
  ),
  Additive(
    id: "e967",
    name: "Xylitol (when as additive)",
    description: "Sugar alcohol; safe for most but toxic to pets.",
    penalty: 2,
  ),

  // Other controversial additives / processing aids
  Additive(
    id: "e338",
    name: "Phosphoric acid",
    description:
        "Acidulant; high intake linked to bone & kidney concerns in some studies.",
    penalty: 2,
  ),
  Additive(
    id: "e338",
    name: "Phosphates family (general)",
    description: "Phosphate additives; diet impact when excessive.",
    penalty: 2,
  ),
  Additive(
    id: "e422",
    name: "Glycerol",
    description: "Humectant — limited concern but processed.",
    penalty: 2,
  ),
  Additive(
    id: "e220",
    name: "Sulphur dioxide",
    description: "Sulfite preservative — allergy risk for sensitive people.",
    penalty: 5,
  ),

  // Packaging migration / processing residues often flagged
  Additive(
    id: "e920",
    name: "L-cysteine (when from human/animal sources)",
    description:
        "Processing aid – sources can be controversial; some firms avoid it.",
    penalty: 2,
  ),
  Additive(
    id: "e524",
    name: "Sodium hydroxide",
    description: "Anti-caking agent; may be flagged by some scoring systems.",
    penalty: 5,
  ),
  Additive(
    id: "e375",
    name: "Nicotinamide (Vitamin B3)",
    description:
        "Fortification vitamin; sometimes flagged in additive scoring.",
    penalty: 2,
  ),
  Additive(
    id: "e101",
    name: "Riboflavin (Vitamin B2)",
    description:
        "Vitamin added for fortification; mild concern in scoring systems.",
    penalty: 2,
  ),

  // Add more entries as you need...
];
