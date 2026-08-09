---
--- Core.lua - Localisation française de l'interface
---
--- @compatible World of Warcraft 1.12
---

if GetLocale() ~= "frFR" then return end

AtlasCFMSortIgnore = { "the (.+)", "le (.+)", "la (.+)", "les (.+)", "l'(.+)" }

AtlasCFMZoneSubstitutions = {
    ["Le Temple d'Atal'Hakkar"] = "Temple englouti"
}

BINDING_HEADER_AtlasCFM_TITLE = "Raccourcis Atlas-CFM"
BINDING_NAME_AtlasCFM_TOGGLE = "Afficher/masquer Atlas-CFM"
BINDING_NAME_AtlasCFM_OPTIONS = "Afficher/masquer les options"
BINDING_HEADER_AtlasCFMLOOT_TITLE = "Raccourcis du butin Atlas-CFM"
BINDING_NAME_AtlasCFMLOOT_QL1 = "Aperçu rapide 1"
BINDING_NAME_AtlasCFMLOOT_QL2 = "Aperçu rapide 2"
BINDING_NAME_AtlasCFMLOOT_QL3 = "Aperçu rapide 3"
BINDING_NAME_AtlasCFMLOOT_QL4 = "Aperçu rapide 4"
BINDING_NAME_AtlasCFMLOOT_QL5 = "Aperçu rapide 5"
BINDING_NAME_AtlasCFMLOOT_QL6 = "Aperçu rapide 6"
BINDING_NAME_AtlasCFMLOOT_WISHLIST = "Liste de souhaits"

AtlasCFM = AtlasCFM or {}

AtlasCFM.AssocDefaults = {
    ["Hache-tripes"] = "DireMaulNorth",
    ["Pic Blackrock"] = "BlackrockSpireLower",
    ["Monastère écarlate"] = "ScarletMonasteryEnt"
}

AtlasCFM.SubZoneAssoc = {
    ["DireMaulNorth"] = "Hache-tripes",
    ["DireMaulEast"] = "Hache-tripes",
    ["DireMaulWest"] = "Hache-tripes",
    ["DireMaulEnt"] = "Hache-tripes",
    ["BlackrockSpireLower"] = "Pic Blackrock",
    ["BlackrockSpireUpper"] = "Pic Blackrock",
    ["BlackrockMountainEnt"] = "Pic Blackrock",
    ["ScarletMonasteryGraveyard"] = "Monastère écarlate",
    ["ScarletMonasteryLibrary"] = "Monastère écarlate",
    ["ScarletMonasteryArmory"] = "Monastère écarlate",
    ["ScarletMonasteryCathedral"] = "Monastère écarlate",
    ["ScarletMonasteryEnt"] = "Monastère écarlate"
}

AtlasCFM.SubZoneData = {
    ["Salles de la Destruction"] = "DireMaulNorth",
    ["Siège des Gordok"] = "DireMaulNorth",
    ["Quartier Crochebois"] = "DireMaulEast",
    ["Hall des Racines"] = "DireMaulEast",
    ["Conservatorium"] = "DireMaulEast",
    ["Sanctuaire d'Eldretharr"] = "DireMaulEast",
    ["Jardins de la capitale"] = "DireMaulWest",
    ["Cour des Bien-nés"] = "DireMaulWest",
    ["Prison d'Immol'thar"] = "DireMaulWest",
    ["L'Athenaeum"] = "DireMaulWest",
    ["Mok'Doom"] = "BlackrockSpireLower",
    ["Tazz'Alaor"] = "BlackrockSpireLower",
    ["Tunnels Tissebasse"] = "BlackrockSpireLower",
    ["L'entrepôt"] = "BlackrockSpireLower",
    ["Chambre de bataille"] = "BlackrockSpireLower",
    ["Hall du pic du Dragon"] = "BlackrockSpireUpper",
    ["Hall des liens"] = "BlackrockSpireUpper",
    ["La Colonie"] = "BlackrockSpireUpper",
    ["Hall Main-Noire"] = "BlackrockSpireUpper",
    ["Stade Blackrock"] = "BlackrockSpireUpper",
    ["La Fournaise"] = "BlackrockSpireUpper",
    ["Hordemar"] = "BlackrockSpireUpper",
    ["Trône du pic"] = "BlackrockSpireUpper",
    ["Chambre de l'Expiation"] = "ScarletMonasteryGraveyard",
    ["Cloître abandonné"] = "ScarletMonasteryGraveyard",
    ["Tombe de l'honneur"] = "ScarletMonasteryGraveyard",
    ["Cloître du chasseur"] = "ScarletMonasteryLibrary",
    ["Galerie des trésors"] = "ScarletMonasteryLibrary",
    ["Athenaeum"] = "ScarletMonasteryLibrary",
    ["Terrain d'entraînement"] = "ScarletMonasteryArmory",
    ["Armurerie des fantassins"] = "ScarletMonasteryArmory",
    ["Armurerie des croisés"] = "ScarletMonasteryArmory",
    ["Hall des champions"] = "ScarletMonasteryArmory",
    ["Jardins de la chapelle"] = "ScarletMonasteryCathedral",
    ["Chapelle des croisés"] = "ScarletMonasteryCathedral",
    ["Le grand vestibule"] = "ScarletMonasteryEnt"
}

AtlasCFM.OutdoorZoneToAtlas = {
    ["Orneval"] = "BlackfathomDeepsEnt",
    ["Terres ingrates"] = "UldamanEnt",
    ["Mont Blackrock"] = "BlackrockMountainEnt",
    ["Steppes ardentes"] = "HateforgeQuarry",
    ["Défilé de Deuillevent"] = "KarazhanCrypt",
    ["Désolace"] = "MaraudonEnt",
    ["Dun Morogh"] = "GnomereganEnt",
    ["Féralas"] = "DireMaulEnt",
    ["Gorge des Vents brûlants"] = "BlackrockMountainEnt",
    ["Marais des Chagrins"] = "TheSunkenTempleEnt",
    ["Tanaris"] = "ZulFarrak",
    ["Les Tarides"] = "WailingCavernsEnt",
    ["Gilnéas"] = "GilneasCity",
    ["Clairières de Tirisfal"] = "ScarletMonasteryEnt",
    ["Marche de l'Ouest"] = "TheDeadminesEnt",
    ["Orgrimmar"] = "RagefireChasm",
    ["Marécage d'Âprefange"] = "OnyxiasLair",
    ["Silithus"] = "TheTempleofAhnQiraj",
    ["Maleterres de l'ouest"] = "Scholomance",
    ["Forêt des Pins-Argentés"] = "ShadowfangKeep",
    ["Maleterres de l'est"] = "Stratholme",
    ["Hurlevent"] = "TheStockade",
    ["Vallée de Strangleronce"] = "ZulGurub",
    ["Balor"] = "StormwroughtRuins",
    ["Les Paluns"] = "DragonmawRetreat"
}

AtlasCFM.Localization:RegisterNamespace("UI", "frFR", {
    --************************************************
    -- Common UI Strings
    --************************************************
    ["Currently Equipped"] = "Actuellement équipé",
    ["Rank Pattern"] = " %a+ %d+$",
    ["Options"] = "Possibilités",
    ["Search"] = "Chercher",
    ["Clear"] = "Effacer",
    ["Demons"] = "Démons",
    ["Done"] = "Ok",
    ["Yes"] = "Oui",
    ["No"] = "Non",
    ["All"] = "Tous",
    ["Type"] = "Type",
    ["Level"] = "Niveau",
    ["Player Limit"] = "Limite de joueurs",
    ["Damage"] = "Dégâts",
    ["Location"] = "Lieu",
    ["Continent"] = "Continent",
    ["Instance"] = "Instance",
    ["Quest"] = "Quête",
    ["Quests"] = "Quêtes",
    ["Loot"] = "Butin",
    ["Previous"] = "Précédent",
    ["Next"] = "Suivant",
    ["Group by Source"] = "Grouper par source",
    ["Default"] = "Par défaut",
    ["Check Completed Quests"] = "Vérifier les quêtes terminées",
    ["Enable Profession Info"] = "Afficher les informations de métier",
    ["Lockpicking"] = "Crochetage",
    ["Doors"] = "Portes",
    ["Night"] = "Nuit",
    ["Day"] = "Jour",
    ["Winter"] = "Hiver",

    --************************************************
    -- Colors
    --************************************************
    ["Purple"] = "Violet",
    ["Red"] = "Rouge",
    ["Orange"] = "Orange",
    ["White"] = "Blanc",

    --************************************************
    -- Mob Types
    --************************************************
    ["Boss"] = "Boss",
    ["Rare"] = "Rare",
    ["Mini Bosses"] = "Mini-boss",
    ["Trash Mobs"] = "Ennemis ordinaires",
    ["Bat"] = "Chauve-souris",
    ["Snake"] = "Serpent",
    ["Raptor"] = "Raptor",
    ["Spider"] = "Araignée",
    ["Tiger"] = "Tigre",
    ["Panther"] = "Panthère",
    ["Pet"] = "Familier",
    ["Rare Mobs"] = "Créatures rares",

    --************************************************
    -- Damage Types
    --************************************************
    ["Fire"] = "Feu",
    ["Nature"] = "Nature",
    ["Frost"] = "Givre",
    ["Shadow"] = "Ombre",
    ["Arcane"] = "Arcanes",
    ["Physical"] = "Physique",

    --************************************************
    -- Directions
    --************************************************
    ["East"] = "Est",
    ["North"] = "Nord",
    ["South"] = "Sud",
    ["West"] = "Ouest",
    ["Lower"] = "Inférieur",
    ["Upper"] = "Supérieur",
    ["Front"] = "Avant",
    ["Back"] = "Arrière",
    ["Side"] = "Côté",
    ["Outside"] = "Extérieur",

    --************************************************
    -- Instance Types
    --************************************************
    ["Dungeons"] = "Donjons",
    ["Raids"] = "Raids",
    ["RAID"] = "RAID",
    ["Battlegrounds"] = "Champs de bataille",
    ["Entrances"] = "Entrées",
    ["Transport Routes"] = "Itinéraires de transport",

    --************************************************
    -- Level Ranges
    --************************************************
    ["Instances level 15-29"] = "Instances de niveau 15 à 29",
    ["Instances level 30-39"] = "Instances de niveau 30 à 39",
    ["Instances level 40-49"] = "Instances de niveau 40 à 49",
    ["Instances level 50-59"] = "Instances de niveau 50 à 59",
    ["Instances 60 level"] = "Instances de niveau 60",

    --************************************************
    -- Party Size
    --************************************************
    ["Party Size"] = "Taille du groupe",
    ["Instances for 5 Players"] = "Instances pour 5 joueurs",
    ["Instances for 10 Players"] = "Instances pour 10 joueurs",
    ["Instances for 20 Players"] = "Instances pour 20 joueurs",
    ["Instances for 40 Players"] = "Instances pour 40 joueurs",

    --************************************************
    -- Continents
    --************************************************
    ["Kalimdor Instances"] = "Instances de Kalimdor",
    ["Eastern Kingdoms Instances"] = "Instances des Royaumes de l'Est",

    --************************************************
    -- Settings
    --************************************************
    ["Select Category"] = "Choisir la catégorie",
    ["Select Map"] = "Choisir la carte",
    ["Select Loot Table"] = "Choisir la table",
    ["Show the Quest Panel with AtlasCFM"] = "Afficher le panneau des quêtes avec Atlas-CFM",
    ["Show Quest Panel on the Left"] = "Afficher le panneau des quêtes à gauche",
    ["Show Quest Panel on the Right"] = "Afficher le panneau des quêtes à droite",
    ["Color Quests by Level"] = "Colorer les quêtes selon leur niveau",
    ["Color Quests from the Questlog"] = "Colorer les quêtes du journal de quêtes",
    ["Auto-Query Unknown Items"] = "Interroger automatiquement les objets inconnus",
    ["Show Loot Panel with AtlasCFM"] = "Afficher le panneau de butin avec Atlas-CFM",
    ["Sort Instance by:"] = "Trier les instances par :",
    ["Server:"] = "Serveur :",
    ["Show Button on Minimap"] = "Afficher le bouton sur la minicarte",
    ["Auto-Select Instance Map"] = "Sélectionner automatiquement la carte de l'instance",
    ["Transparency"] = "Transparence",
    ["Right-Click for World Map"] = "Clic droit pour la carte du monde",
    ["Show Acronyms"] = "Afficher les acronymes",
    ["Clamp window to screen"] = "Garder la fenêtre à l'écran",
    ["Show Cursor Coordinates on Map"] = "Afficher les coordonnées du curseur sur la carte",
    ["Enable pfUI Styling"] = "Activer le style pfUI",
    ["Show Map Markers"] = "Afficher les marqueurs sur la carte",
    ["pfUI styling enabled. Type /reload to apply changes."] = "Style pfUI activé. Tapez /reload pour appliquer les changements.",
    ["pfUI styling disabled. Type /reload to apply changes."] = "Style pfUI désactivé. Tapez /reload pour appliquer les changements.",
    ["Scale"] = "Échelle",
    ["Welcome to Atlas-CFM Edition. Please take a moment to set your preferences."] = "Bienvenue dans Atlas-CFM. Prenez un instant pour régler vos préférences.",

    --************************************************
    -- Quest Related
    --************************************************
    ["Quest finished:"] = "Quête terminée :",
    ["No Quests"] = "Aucune quête",
    ["No Rewards"] = "Aucune récompense",
    ["Quest Item"] = "Objet de quête",
    ["Quest Reward"] = "Récompense de quête",
    ["This Item Begins a Quest"] = "Cet objet permet de lancer une quête",
    ["Attain: "] = "Accessible : ",
    ["Level: "] = "Niveau : ",
    ["Requires"] = "Requiert",
    ["Tools: "] = "Outils : ",
    ["Reagents: "] = "Composants : ",
    ["Starts at: \n"] = "Débute auprès de : \n",
    ["Objective: \n"] = "Objectif : \n",
    ["Note: \n"] = "Note : \n",
    ["Prequest: "] = "Quête précédente : ",
    ["Quest follows: "] = "Quête suivante : ",
    ["Story"] = "Histoire",
    ["Need quest"] = "Quête requise",

    --************************************************
    -- Search & Results
    --************************************************
    ["Search Unavailable"] = "Recherche indisponible",
    ["Not Available"] = "Indisponible",
    ["Search Result: %s"] = "Résultat de la recherche : %s",
    ["Search Result"] = "Résultat de la recherche",
    ["Last Result"] = "Dernier résultat",
    ["Search options"] = "Options de recherche",
    ["Partial matching"] = "Correspondance partielle",
    ["If checked, AtlasCFMLoot searches item names for a partial match."] = "Si cette option est cochée, AtlasCFMLoot recherche les correspondances partielles dans les noms d'objets.",
    ["Predict search"] = "Recherche prédictive",
    ["If checked, AtlasCFMLoot predicts search results."] = "Si cette option est cochée, AtlasCFMLoot propose des résultats pendant la saisie.",
    ["No match found for"] = "Aucun résultat trouvé pour",

    --************************************************
    -- Items & Loot
    --************************************************
    ["This item is not safe!"] = "Cet objet n'est pas sûr !",
    ["Item not found in cache"] = "Objet absent du cache",
    ["The content patch isn't out yet"] = "Cette mise à jour de contenu n'est pas encore disponible",
    ["Old version of SuperWoW detected..."] = "Ancienne version de SuperWoW détectée...",
    ["Slot Bag"] = "Emplacement de sac",
    ["Various Locations"] = "Lieux divers",
    ["Vendor"] = "Vendeur",
    ["Pickpocketed"] = "Vol à la tire",
    ["Random stats"] = "Caractéristiques aléatoires",
    ["<Random enchantment>"] = "<Enchantement aléatoire>",
    ["Shared"] = "Partagé",
    ["Unique"] = "Unique",
    ["Charges"] = "Charges",

    --************************************************
    -- AtlasCFM Loot
    --************************************************
    ["Loot Panel"] = "Butin",
    ["Filter: No Filter"] = "Filtre : aucun",
    ["Filter: My Class"] = "Filtre : ma classe",
    ["Filter: Available"] = "Filtre : disponible",
    ["WishList"] = "Liste souhaits",
    ["ALT+Click to clear"] = "ALT+clic pour effacer",
    ["QuickLook"] = "Rapide",
    ["Add to QuickLooks"] = "Ajouter aux aperçus rapides",
    ["Assign this loot table to QuickLook"] = "Associer cette table de butin à un aperçu rapide",
    ["ALT+Click on item to add or remove it from WishList"] = "ALT+clic sur un objet pour l'ajouter ou le retirer de la liste de souhaits",
    [" added to the WishList."] = " ajouté à la liste de souhaits.",
    [" already in the WishList!"] = " est déjà dans la liste de souhaits !",
    [" deleted from the WishList."] = " supprimé de la liste de souhaits.",
    [" not found in the WishList."] = " introuvable dans la liste de souhaits.",

    --************************************************
    -- Settings & Configuration
    --************************************************
    ["Button Position"] = "Position du bouton",
    ["Button Radius"] = "Rayon du bouton",
    ["Reset Position"] = "Réinitialiser la position",
    ["has been reset!"] = "a été réinitialisé !",
    ["Reset Settings"] = "Réinitialiser les réglages",
    ["Default settings applied!"] = "Réglages par défaut appliqués !",
    ["Use EquipCompare"] = "Utiliser EquipCompare",
    ["Make Loot Table Opaque"] = "Rendre la table de butin opaque",
    ["Show Source on Tooltips"] = "Afficher la source dans les infobulles",
    ["Show IDs in Tooltips"] = "Afficher les identifiants dans les infobulles",
    ["Show Icon in Tooltips"] = "Afficher l'icône dans les infobulles",

    --************************************************
    -- Version & Updates
    --************************************************
    ["Update available"] = "Mise à jour disponible",
    ["Version: %s"] = "Version : %s",
    ["Version check sent to %s"] = "Vérification de version envoyée à %s",
    ["NewVersionAvailableFmt"] = "|cffff0000Nouvelle version disponible !|r |cff00ff00Téléchargement :|r %s",
    [" |cffA52A2Aloaded."] = " |cffA52A2Achargé.",
    ["NoticeText"] = "Si vous remarquez un élément manquant, signalez-le ici :|r",
    ["NoticeLink"] = "AvisLien",
    ["Link"] = "Lien",

    --************************************************
    -- Categories & Menus
    --************************************************
    ["Collections"] = "Collections",
    ["Factions"] = "Factions",
    ["World Events"] = "Évents",
    ["Crafting"] = "Artisanat",
    ["Sets"] = "Ensembles",
    ["Misc"] = "Divers",
    ["Dungeons & Raids"] = "Donjons et raids",
    ["Weapon Skills"] = "Compétences d'armes",
    ["Trainers"] = "Maîtres de métiers",

    --************************************************
    -- Minimap Tooltip
    --************************************************
    ["Left-click to open Atlas-CFM.\nMiddle-click for Atlas-CFM options.\nRight-click and drag to move this button."] = "Clic gauche pour ouvrir Atlas-CFM.\nClic du milieu pour ouvrir les options.\nClic droit maintenu pour déplacer ce bouton.",

    --************************************************
    -- Instance Locations
    --************************************************
    ["Instances"] = "Instances",

    --************************************************
    -- Common Terms
    --************************************************
    ["Entrance"] = "Entrée",
    ["Exit"] = "Sortie",
    ["Portal"] = "Portail",
    ["Teleport"] = "Téléportation",
    ["Key"] = "Clé",
    ["Ghost"] = "Fantôme",
    ["Meeting Stone"] = "Pierre de rencontre",
    ["Summon"] = "Invocation",
    ["Random"] = "Aléatoire",
    ["Optional"] = "Facultatif",
    ["Reputation"] = "Réputation",
    ["Rescued"] = "Secouru",
    ["Unknown"] = "Inconnu",
    ["Varies"] = "Variable",
    ["Wanders"] = "Se déplace",
    ["Connection"] = "Connexion",
    ["Connections"] = "Connexions",
    ["Elevator"] = "Ascenseur",
    ["Attunement Required"] = "Accès requis",
    ["Chase Begins"] = "Début de la poursuite",
    ["Chase Ends"] = "Fin de la poursuite",
    ["Open Portal"] = "Ouvre un portail",
    ["Moonwell"] = "Puits de lune",
    ["through "] = "via ",
    ["Severs"] = "Serveurs",

    --************************************************
    -- Crafting & Item Info
    --************************************************
    ["To cast "] = "Pour lancer ",
    [" the following items are needed:"] = ", les objets suivants sont nécessaires :",
    [" you need this: "] = ", il vous faut : ",
    ["To craft "] = "Pour fabriquer ",
    [" the following reagents are needed:"] = ", les composants suivants sont nécessaires :",
    ["Setup"] = "Configuration",
    ["Drop Rate:"] = "Taux de butin :",
    ["ItemID:"] = "ID de l'objet :",
    ["SpellID:"] = "ID du sort :",
    ["Gemology Plans"] = "Plans de gemmologie",
    ["Goldsmithing Plans"] = "Plans d'orfèvrerie",
    ["Skill:"] = "Compétence :",

    --************************************************
    -- Class Sets Categories
    --************************************************
    ["Priest Sets"] = "Ensembles de prêtre",
    ["Mage Sets"] = "Ensembles de mage",
    ["Warlock Sets"] = "Ensembles de démoniste",
    ["Rogue Sets"] = "Ensembles de voleur",
    ["Druid Sets"] = "Ensembles de druide",
    ["Hunter Sets"] = "Ensembles de chasseur",
    ["Shaman Sets"] = "Ensembles de chaman",
    ["Paladin Sets"] = "Ensembles de paladin",
    ["Warrior Sets"] = "Ensembles de guerrier",

    --************************************************
    -- Item Types & Categories
    --************************************************
    ["Mount"] = "Monture",
    ["a mount"] = "une monture",
    ["Glyph"] = "Glyphe",
    ["Enchant"] = "Enchantement",
    ["Trade Goods"] = "Artisanat",
    ["Book"] = "Livre",
    ["Cloak"] = "Cape",
    ["Weapon"] = "Arme",
    ["Weapons"] = "Armes",
    ["Classes"] = "Classes",
    ["Right Half"] = "Moitié droite",
    ["Left Half"] = "Moitié gauche",
    ["Prizes"] = "Prix",
    ["Decks"] = "Suites",
    ["Container"] = "Conteneur",
    ["Consumable"] = "Consommable",
    ["World"] = "Monde",
    ["Used to summon boss"] = "Sert à invoquer le boss",
    ["Doll"] = "Poupée",
    ["Earth"] = "Terre",
    ["Air"] = "Air",
    ["Master Angler"] = "Maître pêcheur",
    ["First Prize"] = "Premier prix",
    ["Rare Fish Rewards"] = "Récompenses des poissons rares",
    ["Rare Fish"] = "Poissons rares",
    ["a companion"] = "un compagnon",
    ["Cache"] = "Cache",
    ["Zul'Gurub Rings"] = "Anneaux de Zul'Gurub",
    ["Pre 60 Sets"] = "Ensembles avant le niveau 60",
    ["Crafted Sets"] = "Ensembles fabriqués",
    ["Crafted Epic Weapons"] = "Armes épiques fabriquées",
    ["Tier 0.5"] = "Palier 0,5",
    ["Tier 0.5 Summonable"] = "Invocations du palier 0,5",
    ["PvP Rewards"] = "JcJ",
    ["PvP Armor Sets"] = "Ensembles d'armure JcJ",
    ["PvP Weapons"] = "Armes JcJ",
    ["PvP Accessories"] = "Accessoires JcJ",
    ["Collector's Edition"] = "Édition Collector",
    ["Epic Set"] = "Ensemble épique",
    ["Rare Set"] = "Ensemble rare",
    ["Legendary Items"] = "Objets légendaires",
    ["Artifact Items"] = "Objets prodigieux",
    ["Fire Resistance Gear"] = "Équipement de résistance au Feu",
    ["Arcane Resistance Gear"] = "Équipement de résistance aux Arcanes",
    ["Nature Resistance Gear"] = "Équipement de résistance à la Nature",
    ["Rare Pets"] = "Familiers rares",
    ["Rare Mounts"] = "Montures rares",
    ["Old Mounts"] = "Anciennes montures",
    ["PvP Mounts"] = "Montures JcJ",
    ["Tabards"] = "Tabards",
    ["World Epics"] = "Objets épiques mondiaux",
    ["World Enchants"] = "Enchantements mondiaux",
    ["World Blues"] = "Objets rares mondiaux",
    ["Keys"] = "Clés",
    ["Level One Lunatic Challenge"] = "Défi dément du niveau 1",
    ["Honor: "] = "Honneur : ",           --1.18.1
    ["Conquest Points: "] = "Points de conquête : ", --1.18.1
    --************************************************
    -- Events & Holidays
    --************************************************
    ["Children's Week"] = "Semaine des enfants",
    ["Elemental Invasion"] = "Invasion élémentaire",
    ["Feast of Winter Veil"] = "Voile d'hiver",
    ["Harvest Festival"] = "Fête des moissons",
    ["Love is in the Air"] = "De l'amour dans l'air",
    ["Midsummer Fire Festival"] = "Solstice d'été",
    ["Noblegarden"] = "Jardin des nobles",
    ["Scourge Invasion"] = "Invasion du Fléau",
    ["Hallow's End"] = "Sanssaint",
    ["Lunar Festival"] = "Fête lunaire",

    --************************************************
    -- Professions & Ranks
    --************************************************
    ["Apprentice"] = "Apprenti",
    ["Journeyman"] = "Compagnon",
    ["Expert"] = "Expert",
    ["Artisan"] = "Artisan",
    ["Master Axesmith"] = "Maître fabricant de haches",
    ["Master Hammersmith"] = "Maître fabricant de marteaux",
    ["Master Swordsmith"] = "Maître fabricant d'épées",
    ["Gnomish Engineering"] = "Ingénierie gnome",
    ["Goblin Engineering"] = "Ingénierie gobeline",
    ["Rank"] = "Rang",
    ["Engineer"] = "Ingénieur",
    ["Woodcutting"] = "Bûcheronnage",

    --************************************************
    -- Equipment Slots & Types
    --************************************************
    ["Head"] = "Tête",
    ["Neck"] = "Cou",
    ["Shoulder"] = "Épaules",
    ["Chest"] = "Torse",
    ["Shirt"] = "Chemise",
    ["Tabard"] = "Tabard",
    ["Wrist"] = "Poignets",
    ["Hands"] = "Mains",
    ["Waist"] = "Taille",
    ["Legs"] = "Jambes",
    ["Feet"] = "Pieds",
    ["Ring"] = "Anneau",
    ["Finger"] = "Doigt",
    ["BackEquip"] = "Dos",
    ["Trinket"] = "Bijou",
    ["Held In Off-hand"] = "Tenu en main gauche",
    ["Relic"] = "Relique",
    ["Relics"] = "Reliques",
    ["One-Hand"] = "À une main",
    ["Two-Hand"] = "À deux mains",
    ["Main Hand"] = "Main droite",
    ["Off Hand"] = "Main gauche",
    ["Ranged"] = "À distance",
    ["Axe"] = "Hache",
    ["Bow"] = "Arc",
    ["Crossbow"] = "Arbalète",
    ["Dagger"] = "Dague",
    ["Gun"] = "Arme à feu",
    ["Mace"] = "Masse",
    ["Polearm"] = "Arme d'hast",
    ["Shield"] = "Bouclier",
    ["Staff"] = "Bâton",
    ["Sword"] = "Épée",
    ["Thrown"] = "Arme de jet",
    ["Wand"] = "Baguette",
    ["Fist Weapon"] = "Arme de pugilat",
    ["Idol"] = "Idole",
    ["Totem"] = "Totem",
    ["Libram"] = "Libram",
    ["Arrow"] = "Flèche",
    ["Bullet"] = "Balle",
    ["Quiver"] = "Carquois",
    ["Ammo Pouch"] = "Giberne",
    ["Bag"] = "Sac",
    ["Potion"] = "Potion",
    ["Reagent"] = "Composant",
    ["Darkmoon Faire Card"] = "Carte de la foire de Sombrelune",
    ["Fishing Pole"] = "Canne à pêche",
    ["Gemstones"] = "Gemmes",
    ["Token of Blood Rewards"] = "Récompenses des marques de sang",
    ["Cooking Fire"] = "Feu de cuisine",
    ["Anvil"] = "Enclume",
    ["Black Anvil"] = "Enclume noire",
    ["Forge"] = "Forge",
    ["Black Forge"] = "Forge noire",
    ["Smokywood Pastures Special Gift"] = "Cadeau spécial des Gourmandises Fumebois",
    ["Smokywood Pastures"] = "Gourmandises Fumebois",
    ["Projectile"] = "Projectile",
    ["One-Handed Swords"] = "Épées à une main",
    ["One-Handed Axes"] = "Haches à une main",
    ["One-Handed Maces"] = "Masses à une main",
    ["Two-Handed Swords"] = "Épées à deux mains",
    ["Two-Handed Axes"] = "Haches à deux mains",
    ["Two-Handed Maces"] = "Masses à deux mains",
    ["Daggers"] = "Dagues",
    ["Fist Weapons"] = "Armes de pugilat",
    ["Polearms"] = "Armes d'hast",
    ["Staves"] = "Bâtons",
    ["Bows"] = "Arcs",
    ["Crossbows"] = "Arbalètes",
    ["Guns"] = "Armes à feu",
    ["Shields"] = "Boucliers",
    ["Wands"] = "Baguettes",
    ["Rings"] = "Anneaux",
    ["Gloves"] = "Gants",
    ["Boots"] = "Bottes",
    ["2H Weapon"] = "Arme à deux mains",
    ["Flasks"] = "Flacons",
    ["Protection Potions"] = "Potions de protection",
    ["Healing and Mana Potions"] = "Potions de soins et de mana",
    ["Transmutes"] = "Transmutations",
    ["Transmogrification"] = "Transmogrification",
    ["Defensive Potions and Elixirs"] = "Potions et élixirs défensifs",
    ["Offensive Potions and Elixirs"] = "Potions et élixirs offensifs",
    ["Miscellaneous"] = "Divers",
    ["Helm"] = "Casque",
    ["Shoulders"] = "Épaules",
    ["Bracers"] = "Bracelets",
    ["Bracer"] = "Bracelet",
    ["Belt"] = "Ceinture",
    ["Pants"] = "Jambières",
    ["Bags"] = "Sacs",
    ["Axes"] = "Haches",
    ["Swords"] = "Épées",
    ["Maces"] = "Masses",
    ["Fist"] = "Pugilat",
    ["Belt Buckles"] = "Boucles de ceinture",
    ["Equipment"] = "Équipement",
    ["Trinkets"] = "Bijoux",
    ["Explosives"] = "Explosifs",
    ["Parts"] = "Composants",
    ["Amulets"] = "Amulettes",
    ["Scales"] = "Écailles",
    ["Special"] = "Spécial",
    ["Enchant weapon"] = "Enchanter une arme",
    ["mana oil"] = "huile de mana",
    ["wizard oil"] = "huile de sorcier",

    --************************************************
    -- Set Categories
    --************************************************
    ["Tier 0/0.5 Sets"] = "Ensembles de palier 0/0,5",
    ["Zul'Gurub Sets"] = "Ensembles de Zul'Gurub",
    ["Zul'Gurub Enchants"] = "Enchantements de Zul'Gurub",
    ["Ruins of Ahn'Qiraj Sets"] = "Ensembles des ruines d'Ahn'Qiraj",
    ["Temple of Ahn'Qiraj Sets"] = "Ensembles du temple d'Ahn'Qiraj",
    ["Tier 1 Sets"] = "Ensembles de palier 1",
    ["Tier 2 Sets"] = "Ensembles de palier 2",
    ["Tier 3 Sets"] = "Ensembles de palier 3",
    ["Item Level"] = "Niveau d'objet",
    ["Disenchanting"] = "Désenchantement",
    ["Reagent Tooltip Options"] = "Options d'infobulle des composants",
    ["Reagent Rows"] = "Lignes de composants",
    ["Other"] = "Autre",
    ["... %d more"] = "... %d de plus",
    ["Recipe #%d"] = "Recette nº %d",
})
