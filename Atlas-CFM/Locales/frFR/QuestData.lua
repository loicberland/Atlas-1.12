---
--- QuestData_frFR.lua - Atlas quest data definitions pour la localisation française
---
--- This file contains all quest data definitions for Atlas-CFM en français.
--- It includes quest information, rewards, locations, and requirements
--- for all instances and zones supported by Atlas-CFM.
---
--- Features:
--- - Complete quest database for all instances
--- - Quest reward definitions
--- - Quest location and NPC information
--- - Quest inheritance system
--- - Localized quest data for English
---
--- @compatible World of Warcraft 1.12
---

local _G = getfenv()
AtlasCFM = _G.AtlasCFM

if GetLocale() ~= "frFR" then return end

---------------
--- COLOURS ---
---------------
local red = AtlasCFM.Colors.RED
local white = AtlasCFM.Colors.WHITE
local green = AtlasCFM.Colors.GREEN2
local blue = AtlasCFM.Colors.BLUE
local yellow = AtlasCFM.Colors.YELLOW2

----------------------------------------------
------------- Quest Instance Data ------------
----------------------------------------------

local kQuestInstanceData = {}

---
--- Creates an inherited quest object using metatable inheritance
--- @param baseQuest table The base quest object to inherit from
--- @param overrides table The quest-specific overrides to apply
--- @return table The new quest object with inheritance
--- @usage local newQuest = createInheritedQuest(baseQuest, { Title = "New Title" })
---
local function createInheritedQuest(baseQuest, overrides)
    local metatable = { __index = baseQuest }
    setmetatable(overrides, metatable)
    return overrides
end

--------------- The Deadmines ---------------
kQuestInstanceData.TheDeadmines = {
    Story =
    "Autrefois le plus grand centre de production d'or des terres humaines, les Mortemines ont été abandonnées lorsque la Horde a rasé la ville de Hurlevent pendant la Première Guerre. Maintenant, la Confrérie des Défias y a pris résidence et a transformé les tunnels sombres en leur sanctuaire privé. On dit que les voleurs ont enrôlé de rusés gobs pour les aider à construire quelque chose de terrible au fond des mines - mais ce que cela pourrait être reste encore incertain. La rumeur dit que l'entrée des Mortemines passe par le village calme et discret de Ruisseval.",
    Caption = "Les mortemines",
    Alliance = {},
    Horde = {}
}
kQuestInstanceData.TheDeadmines.Alliance[1] = {
    Title = "Les masques rouges en soie",
    Id = 214,
    Level = 17,
    Attain = 14,
    Aim = "L'Eclaireur Riell de la tour de la Colline des sentinelles veut que vous lui rapportiez 10 Masques rouges en soie.",
    Location = "Éclaireuse Riell (Marche de l'Ouest - Colline des Sentinelles " .. yellow .. "56, 47" .. white .. ")",
    Note =
    "Vous pouvez obtenir les Bandanas de soie rouge auprès des mineurs dans les Mortemines ou dans la ville où se trouve l'instance. La quête devient disponible après avoir complété la suite de quêtes de la Confrérie des Défias, jusqu'au moment où vous devez tuer Edwin VanCleef.",
    Prequest = "La Confrérie des Défias",
    Rewards = {
        Text = "Récompense : Choisissez-en une",
        { id = 2074 }, --Solid Shortblade One-Hand, Sword
        { id = 2089 }, --Scrimshaw Dagger One-Hand, Dagger
        { id = 6094 }, --Piercing Axe Two-Hand, Axe
    }
}
kQuestInstanceData.TheDeadmines.Alliance[2] = {
    Title = "À la recherche de cartes du syndicat des mineurs",
    Id = 168,
    Level = 18,
    Attain = 14,
    Aim = "Récupérer 4 Cartes du syndicat des mineurs et les apporter à Wilder Crispechardon à Hurlevent.",
    Location = "Wilder Chardonelame (Hurlevent - Quartier des Nains " .. yellow .. "65, 21" .. white .. ")",
    Note = "Les cartes tombent des monstres morts-vivants à l'extérieur de l'instance, dans la zone près de " ..
        yellow .. "[3]" .. white .. " sur la carte d'entrée.",
    Rewards = {
        Text = "Récompense : Choisissez-en une",
        { id = 2037 }, --Tunneler's Boots Feet, Mail
        { id = 2036 }, --Dusty Mining Gloves Hands, Leather
    }
}
kQuestInstanceData.TheDeadmines.Alliance[3] = {
    Title = "Adieu mon frère…",
    Id = 167,
    Level = 20,
    Attain = 15,
    Aim = "Apporter l'Insigne de la Ligue des Explorateurs du contremaître Crispechardon à Wilder Crispechardon à Hurlevent.",
    Location = "Wilder Chardonelame (Hurlevent - Quartier des Nains " .. yellow .. "65,21" .. white .. ")",
    Note = "Le Contremaître Chardonelame se trouve à l'extérieur de l'instance, dans la zone des morts-vivants à " ..
        yellow .. "[3]" .. white .. " sur la carte d'entrée.",
    Rewards = {
        Text = "Récompense :",
        { id = 1893 }, --Miner's Revenge Two-Hand, Axe
    }
}
kQuestInstanceData.TheDeadmines.Alliance[4] = {
    Title = "Assaut souterrain",
    Id = 2040,
    Level = 20,
    Attain = 15,
    Aim = "Récupérez l'Indicateur Gnoam dans les mortemines et rapportez-le à Shoni la Silencieuse, à Hurlevent.",
    Location = "Shoni le Silencieux (Hurlevent - Quartier des Nains " .. yellow .. "55,12" .. white .. ")",
    Note = "La préquête peut être obtenue auprès de Gnoarn (Dun Morogh - Installation de Récupération de Gnomeregan " ..
        yellow ..
        "24.5,30.4" .. white .. ").\nLe Déchiqueteur de Sneed laisse tomber le Sprecklesprocket " .. yellow .. "[3]" .. white .. ".",
    Prequest = "Parlez à Shoni",
    Rewards = {
        Text = "Récompense : Choisissez-en une",
        { id = 7606 }, --Polar Gauntlets Hands, Mail
        { id = 7607 }, --Sable Wand Wand
    }
}
kQuestInstanceData.TheDeadmines.Alliance[5] = {
    Title = "La Confrérie défias",
    Id = 166,
    Level = 22,
    Attain = 14,
    Aim = "Tuer Edwin VanCleef et apporter sa Tête à Gryan Roidemantel.",
    Location = "Gryan Mantegros (Marche de l'Ouest - Colline des Sentinelles " .. yellow .. "56,47" .. white .. ")",
    Note = "Vous commencez cette suite de quêtes auprès de Gryan Mantegros (Marche de l'Ouest - Colline des Sentinelles " ..
        yellow ..
        "56,47" ..
        white ..
        ").\nEdwin VanCleef est le dernier boss des Mortemines. Vous pouvez le trouver au sommet de son navire " ..
        yellow .. "[6]" .. white .. ".",
    Prequest = "La Confrérie des Défias",
    Rewards = {
        Text = "Récompense : Choisissez-en une",
        { id = 6087 }, --Chausses of Westfall Legs, Mail
        { id = 2041 }, --Tunic of Westfall Chest, Leather
        { id = 2042 }, --Staff of Westfall Staff
    }
}
kQuestInstanceData.TheDeadmines.Alliance[6] = {
    Title = "Le test de droiture",
    Id = 1654,
    Level = 22,
    Attain = 20,
    Aim =
    "Utiliser les Notes sur les armes de Jordan, trouver du Bois de chêne de blanchepierre, la Cargaison de Minerai raffiné de Bailor, le Marteau de forge de Jordan et une Gemme de Kor, puis revenir voir Jordan Morpuits à Forgefer.",
    Location = "Jordan Stilwell (Dun Morogh - Entrée de Forgefer " .. yellow .. "52,36" .. white .. ")",
    Note = red ..
        "Paladin uniquement" ..
        white .. ": Pour voir la note, cliquez sur " .. yellow .. "[Informations sur le Test de la Justice]" .. white .. ".",
    Prequest = "Le Tome de la Vaillance -> Le Test de la Justice",
    Folgequest = "L'Épreuve de la Justice",
    Rewards = {
        Text = "Récompense :",
        { id = 6953 }, --Verigan's Fist Two-Hand, Mace
    },
    Page = { 2, "Seuls les Paladins peuvent obtenir cette quête!\n\n1. Vous obtenez le Bois de Chêne Pierreblanche auprès des Scieurs Gobelins dans " .. yellow .. "[Les Mortemines]" .. white .. " près de " .. yellow .. "[3]" .. white .. ".\n\n2. Pour obtenir l'Envoi de Minerai Raffiné de Bailor, vous devez parler à Bailor Mains-de-Pierre (Loch Modan - Thelsamar " .. yellow .. "35,44" .. white .. "). Il vous donne la quête 'Envoi de Minerai de Bailor'. Vous trouvez l'Envoi de Minerai de Jordan derrière un arbre à " .. yellow .. "71,21" .. white .. "\n\n3. Vous obtenez le Marteau de Forge de Jordan dans " .. yellow .. "[Donjon d’Ombrefange]" .. white .. " à " .. yellow .. "[3]" .. white .. ".\n\n4. Pour obtenir un Joyau Kor, vous devez aller voir Thundris Tissevent (Sombrivage - Auberdine " .. yellow .. "37,40" .. white .. ") et faire la quête 'À la recherche du Joyau Kor'. Pour cette quête, vous devez tuer des oracles ou des prêtresses de Brassenoire avant " .. yellow .. "[Profondeurs de Brassenoire]" .. white .. ". Ils lâchent un Joyau Kor corrompu. Thundris Tissevent le purifiera pour vous.", },
}
kQuestInstanceData.TheDeadmines.Alliance[7] = {
    Title = "La lettre non envoyée",
    Id = 373,
    Level = 22,
    Attain = 16,
    Aim = "Livrer la lettre pour l'Architecte de la Cité à Baros Alexston à Hurlevent.",
    Location = "Une Lettre Non Envoyée (dépôt d'Edwin VanCleef " .. yellow .. "[6]" .. white .. ")",
    Note = "Baros Alexston est dans la ville de Hurlevent, à côté de la Cathédrale de la Lumière à " .. yellow .. "49,30" .. white .. ".",
    Folgequest = "Bazil Thredd",

}
kQuestInstanceData.TheDeadmines.Alliance[8] = {
    Servers = { AtlasCFM.Server.TURTLE1 },
    Title = "La Vengeance du Capitaine Grayson",
    Id = 40396,
    Level = 22,
    Attain = 15,
    Aim = "Terminez Cookie, apportez le Pendentif de Grayson",
    Location = "Capitaine Grayson (Marche de l’Ouest - Phare " .. yellow .. "30,86" .. white .. ")",
    Note = "Vous commencez cette série de quêtes sur l'île nord-ouest de la Marche de l’Ouest ; Livre rouge sur le sol " ..
        yellow .. "26.1,16.5" .. white .. ").\n",
    Prequest = "Nourriture pour Réflexions Maritimes?",
    Rewards = {
        Text = "Récompense :",
        { id = 70070 }, --Grayson's Hat Head, Cloth
    }
}
kQuestInstanceData.TheDeadmines.Alliance[9] = {
    Servers = { AtlasCFM.Server.TURTLE1 },
    Title = "Le Mystère du Golem de Récolte",
    Id = 40478,
    Level = 19,
    Attain = 15,
    Aim =
    "Aventurez-vous dans les Mortemines et tuez le Moissonneur de Chef-d'œuvre. Une fois terminé, retournez voir Maltimor Gartside à la Parcelle Gartside dans la Marche de l’Ouest.",
    Location = "Maltimor Gartside (Marche de l’Ouest - au nord de la Carrière de la Côte d’Or " .. yellow .. "31.3,37.6" .. white .. ")",
    Note = "Vous commencez cette série de quêtes auprès de Christopher Hewen (Marche de l’Ouest - Auberge de la Colline des Sentinelles " ..
        yellow ..
        "52.3,52.8" ..
        white ..
        ").\nLa chaîne de quêtes comporte 16 quêtes. Récompense finale objets bleus : 1) Objet secondaire Int/résistance à l'Ombre/dégâts et soins, 2) Épaulières en mailles Force/Endurance, 3) Gants en cuir Force/Agilité/Endurance\nLe Maître Récolteur se trouve à " ..
        yellow .. "[6]" .. white .. ".",
    Prequest = "Le Mystère du Golem de Récolte VIII",
    Folgequest = "Le Mystère du Golem de Récolte X",
    Rewards = {
        Text = "Récompense : Choisissez-en une",
        { id = 60684 }, --Tinkering Belt Waist, Leather
        { id = 60685 }, --Safety Wraps Wrist, Cloth
        { id = 60686 }, --Harvest Golem Arm Two-Hand, Mace
    }
}
kQuestInstanceData.TheDeadmines.Alliance[10] = {
    Servers = { AtlasCFM.Server.TURTLE1 },
    Title = "Fermer le robinet",
    Id = 41392,
    Level = 20,
    Attain = 14,
    Aim = "Infiltrez les Mortemines à Marche de l’Ouest et récupérez la Bière Bouillante de Voss.",
    Location = "Renzik 'Le Couteau' (Hurlevent - Vieille Ville " .. yellow .. "76, 60" .. white .. ")",
    Note = "Vous commencez cette chaîne de quêtes au même PNJ. Le butin de Jared Voss est à " .. yellow .. "[1]" .. white .. ".",
    Prequest = "Drones à Marche de l’Ouest -> Livraison de l’Entreprise",
    Rewards = {
        Text = "Récompense : Choisissez-en une",
        { id = 70239 }, --Operative Cloak Back
        { id = 70240 }, --Cuffs of Integrity Wrist, Cloth
    }
}
kQuestInstanceData.TheDeadmines.Horde[1] = {
    Servers = { AtlasCFM.Server.TURTLE1 },
    Title = "Vol du Prototype",
    Id = 55005,
    Level = 18,
    Attain = 16,
    Aim = "Apportez le schéma du Broyeur Prototype X0-1 à Wrix Ozzlenut.",
    Location = "Wrix Ozzlenut (Durotar - Port Sparkwater " .. yellow .. "58.3,25.7" .. white .. ")",
    Note = "Sneed fait tomber le schéma du Broyeur Prototype X0-1 " .. yellow .. "[3]" .. white .. ".",
    Rewards = {
        Text = "Récompense : Choisissez-en une",
        { id = 81316 }, --Foe Chopper Two-Hand, Axe
        { id = 81317 }, --Shining Electro-lantern Held In Off-hand
    }
}
kQuestInstanceData.TheDeadmines.Horde[2] = {
    Servers = { AtlasCFM.Server.TURTLE1 },
    Title = "La Vengeance du Capitaine Grayson",
    Id = 40396,
    Level = 22,
    Attain = 15,
    Aim = "Terminez Cookie, apportez le Pendentif de Grayson",
    Location = "Capitaine Grayson (Marche de l’Ouest - Phare " .. yellow .. "30,86" .. white .. ")",
    Note = "Vous commencez cette ligne de quête sur l’île nord-ouest de Marche de l’Ouest ; Livre rouge au sol " ..
        yellow .. "26.1,16.5" .. white .. ").\n",
    Prequest = "Nourriture pour Réflexions Maritimes?",
    Rewards = {
        Text = "Récompense :",
        { id = 70070 }, --Grayson's Hat Head, Cloth
    }
}
kQuestInstanceData.TheDeadmines.Horde[3] = {
    Servers = { AtlasCFM.Server.TURTLE1 },
    Title = "Hache du Défenseur de la Horde",
    Id = 39998,
    Level = 18,
    Attain = 15,
    Aim = "Apportez une pierre tombale volée à Nargal Yeux-de-Mort aux Croisés",
    Location = "Birgitte Cranston <Maître des Portails> (Hauteurs de Strangleronce" .. yellow .. "34.4,20.3" .. white .. ")",
    Note = "Vous commencez cette chaîne de quêtes avec Nargal Yeux-de-Mort (Croisée " ..
        yellow ..
        "51.2,29.1" ..
        white ..
        ").\nCette quête " ..
        red ..
        "VOUS TÉLÉPORTE JUSTE à MARCHE DE L’OUEST" ..
        white ..
        ". Vous pouvez soit finir cette quête et recevoir la récompense après avoir terminé la chaîne de quêtes, soit l’utiliser comme téléportation vers Marche de l’Ouest en redéclenchant la quête.",
    Prequest = "Hache du Défenseur de la Horde",
    Folgequest = "Hache du Défenseur de la Horde",
    Rewards = {
        Text = "Récompense :",
        { id = 40065 }, --Horde Defender's Axe Two-Hand, Axe
    }
}

--------------- Wailing Caverns ---------------
kQuestInstanceData.WailingCaverns = {
    Story =
    "Récemment, un druide elfe de la nuit nommé Naralex a découvert un réseau de cavernes souterraines au cœur des Tarides. Appelées 'Cavernes du Deuil', ces cavernes naturelles étaient remplies de fissures émettant de la vapeur, produisant de longs gémissements mélancoliques en s’exhaussant. Naralex croyait pouvoir utiliser les sources souterraines des cavernes pour restaurer la luxuriance et la fertilité des Tarides - mais pour ce faire, il fallait siphonner les énergies du légendaire Rêve d'Émeraude. Une fois connecté au Rêve, cependant, la vision du druide devint d'une manière ou d'une autre un cauchemar. Bientôt, les Cavernes du Deuil commencèrent à changer - les eaux se corrompirent et les créatures autrefois dociles à l'intérieur se transformèrent en prédateurs vicieux et mortels. On dit que Naralex lui-même réside toujours quelque part au cœur du labyrinthe, piégé au-delà des limites du Rêve d'Émeraude. Même ses anciens acolytes ont été corrompus par le cauchemar éveillé de leur maître - transformés en Druides du Croc maléfiques.",
    Caption = "Cavernes des lamentations",
    Alliance = {},
    Horde = {}
}
kQuestInstanceData.WailingCaverns.Alliance[1] = {
    Title = "Les peaux de déviants",
    Id = 1486,
    Level = 17,
    Attain = 13,
    Aim = "Nalpak, dans les Cavernes des Lamentations, veut 20 Peaux de déviants.",
    Location = "Nalpak (Tarides - Cavernes du Deuil " .. yellow .. "47,36" .. white .. ")",
    Note =
    "Tous les monstres déviants à l'intérieur et juste avant l'entrée de l'instance peuvent laisser tomber des peaux.\nNalpak peut être trouvé dans une grotte cachée au-dessus de l'entrée réelle de la grotte. Le moyen le plus simple pour l'atteindre semble être de courir en haut de la colline à l'extérieur et derrière l'entrée puis de descendre sur la petite corniche au-dessus de l'entrée de la grotte.",
    Rewards = {
        Text = "Récompense : Choisissez-en une",
        { id = 6480 }, --Slick Deviate Leggings Legs, Leather
        { id = 918 },  --Deviate Hide Pack Bag
    }
}
kQuestInstanceData.WailingCaverns.Alliance[2] = {
    Title = "Fuite de porto aux docks",
    Id = 959,
    Level = 18,
    Attain = 14,
    Aim =
    "Le grutier Bigglefuzz de Cabestan veut que vous repreniez la bouteille de Porto de 99 ans d'âge à Magglish le Dingue, qui se cache dans les Cavernes des Lamentations.",
    Location = "Opérateur de grue Bigglefuzz (Les Tarides - Cabestan " .. yellow .. "63,37" .. white .. ")",
    Note =
        "Vous obtenez la bouteille juste avant d'entrer dans l'instance en tuant Mad Magglish. Lorsque vous entrez dans la grotte, prenez immédiatement à droite pour le trouver au bout du passage. Il est camouflé près du mur à " ..
        yellow .. "[2] sur la carte de l'Entrée" .. white .. ".",
}
kQuestInstanceData.WailingCaverns.Alliance[3] = {
    Title = "Les potions d'intelligence",
    Id = 1491,
    Level = 18,
    Attain = 13,
    Aim = "Récupérez 6 doses d'Essence de lamentation.",
    Location = "Mebok Mizzyrix (Les Tarides - Cabestan " .. yellow .. "62,37" .. white .. ")",
    Note =
    "La pré-quête peut également être obtenue auprès de Mebok Mizzyrix.\nTous les ennemis d'Ectoplasme à l'intérieur et avant l'instance laissent tomber l'Essence.",
    Prequest = "Cornes de Raptor",
}
kQuestInstanceData.WailingCaverns.Alliance[4] = {
    Title = "L'éradication des déviants",
    Id = 1487,
    Level = 21,
    Attain = 15,
    Aim =
    "Ebru, dans les Cavernes des Lamentations, veut que vous tuiez 7 Ravageurs déviants, 7 Vipères déviantes, 7 Traînards déviants et 7 Crocs-d'effroi déviants.",
    Location = "Ebru (Les Tarides - Cavernes des Lamentations " .. yellow .. "47,36" .. white .. ")",
    Note =
    "Ebru se trouve dans une grotte cachée au-dessus de l'entrée de la grotte. Le moyen le plus simple pour l'atteindre semble être de courir en haut de la colline à l'extérieur et derrière l'entrée, puis de descendre sur la petite corniche au-dessus de l'entrée de la grotte.",
    Rewards = {
        Text = "Récompense : Choisissez-en une",
        { id = 6476 }, --Pattern: Deviate Scale Belt Pattern
        { id = 8071 }, --Sizzle Stick Wand
        { id = 6481 }, --Dagmire Gauntlets Hands, Mail
    }
}
kQuestInstanceData.WailingCaverns.Alliance[5] = {
    Title = "L'Éclat luminescent",
    Id = 6981,
    Level = 26,
    Attain = 15,
    Aim = "Allez à Cabestan pour trouver quelqu'un qui puisse vous en dire plus sur l'Éclat luminescent.\n\nPuis livrez l'Éclat, selon les instructions.",
    Location = "Le Fragment Lumineux (obtention sur Mutanus le Dévoreur " .. yellow .. "[9]" .. white .. ")",
    Note =
    "Mutanus le Dévoreur n'apparaîtra que si vous tuez les quatre druides chefs des crocs et escortez le druide tauren à l'entrée.\nLorsque vous avez le Fragment, vous devez l'apporter à la Banque de Cabestan, puis revenir au sommet de la colline au-dessus des Cavernes des Lamentations pour le remettre à Falla Sagewind.",
    Folgequest = "Dans les Cauchemars",
    Rewards = {
        Text = "Récompense : Choisissez-en une",
        { id = 10657 }, --Talbar Mantle Shoulder, Cloth
        { id = 10658 }, --Quagmire Galoshes Feet, Mail
    }
}
kQuestInstanceData.WailingCaverns.Alliance[6] = {
    Servers = { AtlasCFM.Server.TURTLE1 },
    Title = "Fleur de serpent",
    Id = 60125,
    Level = 18,
    Attain = 16,
    Aim = "Alanndarian Nightsong à Auberdine vous a chargé de collecter 10 Fleurs de Serpent.",
    Location = "Alanndarian Nightsong (Auberdine - Sombrivage " .. yellow .. "37.7,40.7" .. white .. ")",
    Note =
    "Vous obtenez les Fleurs de Serpent à l'intérieur de la grotte devant l'instance et à l'intérieur de l'instance. Les joueurs ayant l'Herboristerie peuvent voir les plantes sur leur mini-carte.",
    Rewards = {
        Text = "Récompense : Choisissez-en une",
        { id = 51850 }, --Greenweave Sash Waist, Cloth
        { id = 51851 }, --Verdant Boots Feet, Mail
    }
}
kQuestInstanceData.WailingCaverns.Alliance[7] = {
    Servers = { AtlasCFM.Server.TURTLE1 },
    Title = "Piégés dans le Cauchemar",
    Id = 60124,
    Level = 19,
    Attain = 16,
    Aim =
        "Alanndarian Nightsong veut que vous vous aventuriez dans les Cavernes des Lamentations dans les Tarides du Nord et libériez Naralex du Cauchemar. Trouvez son Disciple dans les cavernes pour apprendre comment faire. Revenez vers elle lorsque vous aurez libéré Naralex.\nMutanus le Dévoreur vaincu" ..
        yellow .. "[9]" .. white .. ".",
    Location = "Alanndarian Nightsong (Auberdine - Sombrivage " .. yellow .. "37.7,40.7" .. white .. ")",
    Note =
    "Mutanus le Dévoreur n’apparaîtra que si vous tuez les quatre druides leaders du Croc et escortez le druide tauren à l’entrée.",
    Rewards = {
        Text = "Récompense : Choisissez-en une",
        { id = 51848 }, --Ancient Elven Robes Chest, Cloth
        { id = 51849 }, --Thunderhorn Two-Hand, Sword
    }
}
kQuestInstanceData.WailingCaverns.Alliance[8] = {
    Servers = { AtlasCFM.Server.TURTLE1 },
    Title = "Herbes envahissantes",
    Id = 41363,
    Level = 20,
    Attain = 16,
    Aim = "Thundris Tissevent dans Auberdine a besoin d’échantillons de la Croissance Anormale dans les Cavernes des Lamentations.",
    Location = "Thundris Tissevent (Auberdine - Sombrivage " .. yellow .. "37.4,40.1" .. white .. ")",
    Note = "Élémentaires - la Croissance Anormale laisse tomber des Échantillons de Croissance.",
    Rewards = {
        Text = "Récompense : 1 ou 2",
        { id = 3827, quantity = 3 }, --Mana Potion Potion
        { id = 1710, quantity = 3 }, --Greater Healing Potion Potion
    }
}
kQuestInstanceData.WailingCaverns.Horde[1] = kQuestInstanceData.WailingCaverns.Alliance[1]
kQuestInstanceData.WailingCaverns.Horde[2] = kQuestInstanceData.WailingCaverns.Alliance[2]
kQuestInstanceData.WailingCaverns.Horde[3] = {
    Title = "Fleur de serpent",
    Id = 962,
    Level = 18,
    Attain = 14,
    Aim = "L'Apothicaire Zamah des Pitons-du-Tonnerre veut que vous récoltiez 10 Fleurs de serpent.",
    Location = "Apothicaire Zamah (Orgrimmar - Haut de l’Esprit " .. yellow .. "22,20" .. white .. ")",
    Note =
        "L’apothicaire Zamah est dans une grotte sous le Haut de l’Esprit. Vous obtenez la pré-quête auprès d’Apothicaire Helbrim (Tarides - Carrefour " ..
        yellow ..
        "51,30" ..
        white ..
        "Vous obtenez la Floraserpent à l’intérieur de la grotte devant l’instance et à l’intérieur de l’instance. Les joueurs avec herbalism peuvent voir les plantes sur leur mini-carte.)",
    Prequest = "Spores fongiques -> Apothicaire Zamah",
    Rewards = {
        Text = "Récompense :",
        { id = 10919 }, --Apothecary Gloves Hands, Cloth
    }
}
kQuestInstanceData.WailingCaverns.Horde[4] = {
    Title = "Les potions d'intelligence",
    Id = 1491,
    Level = 18,
    Attain = 13,
    Aim = "Récupérez 6 doses d'Essence de lamentation.",
    Location = "Mebok Mizzyrix (Les Tarides - Cabestan " .. yellow .. "62,37" .. white .. ")",
    Note =
    "La pré-quête peut également être obtenue auprès de Mebok Mizzyrix.\nTous les ennemis d'Ectoplasme à l'intérieur et avant l'instance laissent tomber l'Essence.",
    Prequest = "Cornes de Raptor",
}
kQuestInstanceData.WailingCaverns.Horde[5] = {
    Title = "L'éradication des déviants",
    Id = 1487,
    Level = 21,
    Attain = 15,
    Aim =
    "Ebru, dans les Cavernes des Lamentations, veut que vous tuiez 7 Ravageurs déviants, 7 Vipères déviantes, 7 Traînards déviants et 7 Crocs-d'effroi déviants.",
    Location = "Ebru (Les Tarides - Cavernes des Lamentations " .. yellow .. "47,36" .. white .. ")",
    Note =
    "Ebru se trouve dans une grotte cachée au-dessus de l'entrée de la grotte. Le moyen le plus simple pour l'atteindre semble être de courir en haut de la colline à l'extérieur et derrière l'entrée, puis de descendre sur la petite corniche au-dessus de l'entrée de la grotte.",
    Rewards = {
        Text = "Récompense : Choisissez-en une",
        { id = 6476 }, --Pattern: Deviate Scale Belt Pattern
        { id = 8071 }, --Sizzle Stick Wand
        { id = 6481 }, --Dagmire Gauntlets Hands, Mail
    }
}
kQuestInstanceData.WailingCaverns.Horde[6] = {
    Title = "Les druides du Croc",
    Id = 914,
    Level = 22,
    Attain = 11,
    Aim = "Apportez les Gemmes de Cobrahn, d'Anacondra, de Pythas et de Serpentis à Nara Crin-Sauvage aux Pitons-du-Tonnerre.",
    Location = "Nara Crin-sauvage (Orgrimmar - Haut des Anciens " .. yellow .. "75,31" .. white .. ")",
    Note = "La suite de quêtes commence avec Hamuul Totem-Runique (Orgrimmar - Haut des Anciens " ..
        yellow .. "78,28" .. white .. ")\nLes 4 druides laissent tomber les gemmes " .. yellow .. "[2]" .. white .. ", " .. yellow ..
        "[3]" .. white .. ", " .. yellow .. "[5]" .. white .. ", " .. yellow .. "[7]" .. white .. ".",
    Prequest = "Les Oases des Tarides -> Nara Crin-sauvage",
    Rewards = {
        Text = "Récompense : Choisissez-en une",
        { id = 6505 }, --Crescent Staff Staff
        { id = 6504 }, --Wingblade Main Hand, Sword
    }
}
kQuestInstanceData.WailingCaverns.Horde[7] = {
    Title = "L'Éclat luminescent",
    Id = 6981,
    Level = 26,
    Attain = 15,
    Aim = "Allez à Cabestan pour trouver quelqu'un qui puisse vous en dire plus sur l'Éclat luminescent.\n\nPuis livrez l'Éclat, selon les instructions.",
    Location = "Le Fragment Lumineux (obtention sur Mutanus le Dévoreur " .. yellow .. "[9]" .. white .. ")",
    Note =
    "Mutanus le Dévoreur n'apparaîtra que si vous tuez les quatre druides chefs des crocs et escortez le druide tauren à l'entrée.\nLorsque vous avez le Fragment, vous devez l'apporter à la Banque de Cabestan, puis revenir au sommet de la colline au-dessus des Cavernes des Lamentations pour le remettre à Falla Sagewind.",
    Folgequest = "Dans les Cauchemars",
    Rewards = {
        Text = "Récompense : Choisissez-en une",
        { id = 10657 }, --Talbar Mantle Shoulder, Cloth
        { id = 10658 }, --Quagmire Galoshes Feet, Mail
    }
}
kQuestInstanceData.WailingCaverns.Horde[8] = {
    Servers = { AtlasCFM.Server.TURTLE1 },
    Title = "Armes Arcanes",
    Id = 80312,
    Level = 18,
    Attain = 14,
    Aim = "Apportez à Chok'Garok 5 morceaux de Bois Luné" ..
        yellow .. "ordures" .. white .. ", un Cristal du Serpent, et une Essence Changeante des Cavernes des Lamentations.",
    Location = "Chok'Garok <Clan de la Masse-de-Pierre> (sur une rive de la Rivière Furie-du-Sud dans les Tarides " ..
        yellow .. "62.4,10.8" .. white .. ")",
    Note = red ..
        "QUE pour le Mage." ..
        white ..
        " La suite de quêtes commence avec Ureda <Maître des Mages> (Orgrimmar) avec la quête 'Maîtriser l’Arcane'.\nVous obtenez le Bois Luné de " ..
        yellow .. "ordures" .. white .. ", un Cristal du Serpent de Seigneur Serpentis <Seigneur du Croc>" ..
        yellow ..
        "[7]" .. white .. ", et une Essence Changeante de Seigneur Pythas <Seigneur du Croc> " .. yellow .. "[5]" .. white .. ".",
    Prequest = "Maîtriser l’Arcane",
    Rewards = {
        Text = "Récompense : Choisissez-en une",
        { id = 80860 }, --Staff of the Arcane Path Staff
        { id = 80861 }, --Spellweaving Dagger One-Hand, Dagger
    }
}
kQuestInstanceData.WailingCaverns.Horde[9] = {
    Servers = { AtlasCFM.Server.TURTLE1 },
    Title = "Contre le Rêve Kolkar",
    Id = 41367,
    Level = 23,
    Attain = 17,
    Aim = "Tuez Zandara Sabot-de-Vent dans les Cavernes des Lamentations, et rapportez-la à Nalpak dans les Tarides.",
    Location = "Nalpak (Tarides - Cavernes du Deuil " .. yellow .. "47,36" .. white .. ")",
    Note = "Vous devez tuer Zandara Sabot-de-Vent [6] et prendre sa tête.",
    Rewards = {
        Text = "Récompense :",
        { id = 70224 }, --Kolkar Drape Back
    }
}

--------------- Ragefire Chasm ---------------
kQuestInstanceData.RagefireChasm = {
    Story =
    "Le Gouffre de Ragefeu se compose d'un réseau de cavernes volcaniques situées sous la nouvelle capitale des orcs, Orgrimmar. Récemment, des rumeurs ont circulé selon lesquelles un culte fidèle au Conseil des Ombres démoniaque aurait pris résidence dans les profondeurs enflammées du Gouffre. Ce culte, connu sous le nom de Lame Brûlante, menace la souveraineté même de Durotar. Beaucoup pensent que le chef de guerre orc, Thrall, est au courant de l'existence de la Lame et a choisi de ne pas la détruire dans l'espoir que ses membres pourraient le conduire directement au Conseil des Ombres. Quoi qu'il en soit, les puissances obscures émanant du Gouffre de Ragefeu pourraient annihiler tout ce pour quoi les orcs ont lutté.",
    Caption = "Gouffre de Ragefeu",
    Horde = {}
}
kQuestInstanceData.RagefireChasm.Horde[1] = {
    Title = "Tester la force de l'ennemi",
    Id = 5723,
    Level = 15,
    Attain = 9,
    Aim =
    "Chercher le gouffre de Ragefeu dans Orgrimmar, puis tuer 8 Troggs Ragefeu et 8 Chamans Ragefeu avant de revenir auprès de Rahauro aux Pitons-du-Tonnerre.",
    Location = "Rahauro (Hautebrande - Éminence des Anciens " .. yellow .. "70,29" .. white .. ")",
    Note = "Vous trouverez les troggs au début.",
}
kQuestInstanceData.RagefireChasm.Horde[2] = {
    Title = "Le pouvoir de détruire...",
    Id = 5725,
    Level = 16,
    Attain = 9,
    Aim = "Apportez les livres « Les Sorts de l'Ombre » et « Les Incantations du Néant » à Varimathras, à Fossoyeuse.",
    Location = "Varimathras (Fossoyeuse - Quartier Royal " .. yellow .. "56,92" .. white .. ")",
    Note = "Les cultistes de la Lame Ardente et les démonistes laissent tomber les livres",
    Rewards = {
        Text = "Récompense : Choisissez-en une",
        { id = 15449 }, --Ghastly Trousers Legs, Cloth
        { id = 15450 }, --Dredgemire Leggings Legs, Leather
        { id = 15451 }, --Gargoyle Leggings Legs, Mail
    }
}
kQuestInstanceData.RagefireChasm.Horde[3] = {
    Title = "À la recherche de la sacoche perdue",
    Id = 5722,
    Level = 16,
    Attain = 9,
    Aim = "Fouiller le Gouffre de Ragefeu pour trouver le cadavre de Maur Totem-sinistre et tout élément intéressant.",
    Location = "Rahauro (Hautebrande - Éminence des Anciens " .. yellow .. "70,29" .. white .. ")",
    Note = "Vous trouverez Maur Grimtotem à " ..
        yellow .. "[1]" .. white .. ". Après avoir récupéré le sac, vous devez le rapporter à Rahauro à Hautebrande.",
    Folgequest = "Retourner le sac perdu",
    Rewards = {
        Text = "Récompense : Choisissez-en une",
        { id = 15452 }, --Featherbead Bracers Wrist, Cloth
        { id = 15453 }, --Savannah Bracers Wrist, Leather
    }
}
kQuestInstanceData.RagefireChasm.Horde[4] = {
    Title = "Ennemis cachés",
    Id = 5728,
    Level = 16,
    Attain = 9,
    Aim = "Tuer Bazzalan et Jergosh l'Invocateur avant de retourner voir Thrall à Orgrimmar.",
    Location = "Thrall (Orgrimmar - Vallée de la Sagesse " .. yellow .. "31,37" .. white .. ")",
    Note = "Vous trouverez Bazzalan à " ..
        yellow ..
        "[4]" ..
        white ..
        " et Jergosh à " .. yellow .. "[3]" .. white .. ". La suite de quêtes commence auprès du chef de guerre Thrall à Orgrimmar.",
    Prequest = "Ennemis cachés",
    Folgequest = "Ennemis cachés",
    Rewards = {
        Text = "Récompense : Choisissez-en une",
        { id = 15443 }, --Kris of Orgrimmar One-Hand, Dagger
        { id = 15445 }, --Hammer of Orgrimmar Main Hand, Mace
        { id = 15424 }, --Axe of Orgrimmar Two-Hand, Axe
        { id = 15444 }, --Staff of Orgrimmar Staff
    }
}
kQuestInstanceData.RagefireChasm.Horde[5] = {
    Title = "Tuer la bête",
    Id = 5761,
    Level = 16,
    Attain = 9,
    Aim =
    "Pénétrer dans le Gouffre de Ragefeu et tuer Taragaman l'Affameur, puis rapporter son cœur à Neeru Lamefeu à Orgrimmar.",
    Location = "Neeru Lamefeu (Orgrimmar - Fente de l'Ombre " .. yellow .. "49,50" .. white .. ")",
    Note = "Vous trouverez Taragaman à " .. yellow .. "[2]" .. white .. ".",
}

--------------- Uldaman ---------------
kQuestInstanceData.Uldaman = {
    Story =
    "Uldaman est une ancienne chambre-forte des Titans qui est restée enfouie profondément dans la terre depuis la création du monde. Des fouilles naines ont récemment pénétré cette ville oubliée, libérant les premières créations ratées des Titans : les troggs. Les légendes disent que les Titans ont créé les troggs à partir de pierre. Quand ils ont jugé l'expérience échouée, les Titans ont enfermé les troggs et ont essayé à nouveau, ce qui a conduit à la création de la race naine. Les secrets de la création des nains sont enregistrés sur les fameux Disques de Norgannon – de gigantesques artefacts des Titans qui reposent au fond de l’ancienne ville. Récemment, les nains Sombrefer ont lancé une série d’incursions dans Uldaman, espérant s’emparer des disques pour leur maître ardent, Ragnaros. Cependant, plusieurs gardiens protègent la ville enfouie – d’énormes constructions de pierre vivante qui écrasent tout intrus malheureux qu’ils rencontrent. Les disques eux-mêmes sont gardés par un immense Stonekeeper sensible nommé Archaedas. Certaines rumeurs suggèrent même que les ancêtres à la peau de pierre des nains, les terreux, vivent encore profondément dans les recoins cachés de la ville.",
    Caption = "Uldaman",
    Alliance = {},
    Horde = {}
}
kQuestInstanceData.Uldaman.Alliance[1] = {
    Title = "Un signe d'espoir",
    Id = 721,
    Level = 35,
    Attain = 33,
    Aim = "Trouver Martèlorteil Grez à Uldaman.",
    Location = "Prospecteur Ryedol (Terres Ingrates " .. yellow .. "53,43" .. white .. ")",
    Note = "La quête préalable commence avec la Carte froissée (Terres Ingrates " ..
        yellow ..
        "53,33" ..
        white ..
        ").\nVous trouvez Hammertoe Grez avant d’entrer dans l’instance, à " ..
        yellow .. "[1]" .. white .. " sur la carte d'entrée.",
    Prequest = "Un Signe d’Espoir",
    Folgequest = "Amulette des Secrets",
}
kQuestInstanceData.Uldaman.Alliance[2] = {
    Title = "L'amulette des secrets",
    Id = 722,
    Level = 40,
    Attain = 35,
    Aim = "Trouver l'Amulette de Martèlorteil et la lui rapporter à Uldaman.",
    Location = "Hammertoe Grez (Uldaman " .. yellow .. "[1] sur la carte d’entrée" .. white .. ").",
    Note = "L’amulette tombe de Magregan Ombreprofonde à " .. yellow .. "[2] sur la carte de l'Entrée" .. white .. ".",
    Prequest = "Un Signe d’Espoir",
    Folgequest = "Prospection de la Foi",
}
kQuestInstanceData.Uldaman.Alliance[3] = {
    Title = "La tablette de volonté",
    Id = 1139,
    Level = 45,
    Attain = 35,
    Aim = "Trouver la Tablette de Volonté et la rapporter au Conseiller Belgrum à Forgefer.",
    Location = "Conseiller Belgrum (Forgefer - Hall des Explorateurs " .. yellow .. "77,10" .. white .. ")",
    Note = "La tablette se trouve à " .. yellow .. "[8]" .. white .. ".",
    Prequest = "Amulette des Secrets -> Un Ambassadeur du Mal",
    Rewards = {
        Text = "Récompense :",
        { id = 6723 }, --Medal of Courage Neck
    }
}
kQuestInstanceData.Uldaman.Alliance[4] = {
    Title = "Les pierres de puissance",
    Id = 2418,
    Level = 36,
    Attain = 30,
    Aim = "Apporter 8 Pierres de puissance Dentrium et 8 Pierres de puissance An'Alleum à Rigglefuzz dans les Terres ingrates.",
    Location = "Rigglefuzz (Terres Ingrates " .. yellow .. "42,52" .. white .. ")",
    Note = "Les pierres peuvent être trouvées sur n’importe quel ennemi Forgefrappe avant et dans l’instance.",
    Rewards = {
        Text = "Récompense : Choisissez-en une",
        { id = 9522 },  --Energized Stone Circle Shield
        { id = 10358 }, --Duracin Bracers Wrist, Mail
        { id = 10359 }, --Everlast Boots Feet, Cloth
    }
}
kQuestInstanceData.Uldaman.Alliance[5] = {
    Title = "Le destin d'Agmond",
    Id = 704,
    Level = 38,
    Attain = 30,
    Aim = "Apporter 4 Urnes de pierre gravées au Prospecteur Baguefer au Loch Modan.",
    Location = "Prospecteur Barbe-de-Fer (Loch Modan - Site de Fouille Barbe-de-Fer " .. yellow .. "65,65" .. white .. ")",
    Note = "La quête préalable commence chez le Prospecteur Foudrepique (Forgefer - Hall des Explorateurs " ..
        yellow .. "74,12" .. white .. ").\nLes urnes sont dispersées dans les cavernes avant l'instance.",
    Prequest = "Ironband vous veut ! -> Murdaloc",
    Rewards = {
        Text = "Récompense :",
        { id = 4980 }, --Prospector Gloves Hands, Leather
    }
}
kQuestInstanceData.Uldaman.Alliance[6] = {
    Title = "La solution à la malédiction",
    Id = 709,
    Level = 40,
    Attain = 30,
    Aim = "Apportez la Tablette de Ryun'eh à Theldurin l'Egaré.",
    Location = "Theldurin le Perdu (Terres ingrates " .. yellow .. "51,76" .. white .. ")",
    Note =
        "La tablette se trouve au nord des cavernes, à l'extrémité est d'un tunnel, avant l'instance. Sur la carte de l'entrée, elle se situe à " ..
        yellow .. "[3]" .. white .. ".",
    Folgequest = "À Forgefer pour le Digest de Yagyin",
    Rewards = {
        Text = "Récompense :",
        { id = 4746 }, --Doomsayer's Robe Chest, Cloth
    }
}
kQuestInstanceData.Uldaman.Alliance[7] = {
    Title = "Les nains perdus",
    Id = 2398,
    Level = 40,
    Attain = 35,
    Aim = "Trouver Baelog dans Uldaman.",
    Location = "Prospecteur Foudrepique (Forgefer - Hall des Explorateurs " .. yellow .. "75,12" .. white .. ")",
    Note = "Baelog est à " .. yellow .. "[1]" .. white .. ".",
    Folgequest = "La Chambre Cachée",
}
kQuestInstanceData.Uldaman.Alliance[8] = {
    Title = "La chambre secrète",
    Id = 2240,
    Level = 40,
    Attain = 35,
    Aim = "Lire le journal de Baelog, explorer la Chambre secrète, puis rendre compte au Prospecteur Foudrepique.",
    Location = "Baelog (Uldaman " .. yellow .. "[1]" .. white .. ")",
    Note = "La Chambre Cachée est à " ..
        yellow ..
        "[4]" ..
        white ..
        ". Pour ouvrir la Chambre Cachée, vous avez besoin du Mât de Tsol de Revelosh " ..
        yellow .. "[3]" .. white .. " et du Médaillon Gni'kiv du Coffre de Baelog " .. yellow .. "[1]" .. white ..
        ". Combinez ces deux objets pour former le Bâton de la Préhistoire. Le Bâton est utilisé dans la Salle de la Carte entre " ..
        yellow ..
        "[3] et [4]" ..
        white .. " pour invoquer Ironaya. Après l'avoir tuée, entrez dans la salle d'où elle est venue pour obtenir le crédit de la quête.",
    Prequest = "Les Nains Perdus",
    Rewards = {
        Text = "Récompense : Choisissez-en une",
        { id = 9626 }, --Dwarven Charge Two-Hand, Axe
        { id = 9627 }, --Explorer's League Lodestar Held In Off-hand
    }
}
kQuestInstanceData.Uldaman.Alliance[9] = {
    Title = "Le collier brisé",
    Id = 2198,
    Level = 41,
    Attain = 37,
    Aim = "Chercher celui qui a fabriqué le Collier brisé pour découvrir sa valeur potentielle.",
    Location = "Collier Brisé (butin aléatoire d'Uldaman)",
    Note = "Apportez le collier à Talvash del Kissel (Forgefer - La Section Mystique " .. yellow .. "36,3" .. white .. ").",
    Folgequest = "Savoir pour un Prix",
}
kQuestInstanceData.Uldaman.Alliance[10] = {
    Title = "Retour à Uldaman",
    Id = 2200,
    Level = 42,
    Attain = 37,
    Aim =
    "Chercher des indices sur le Collier de Talvash à Uldaman. Le paladin dont il a parlé est la dernière personne à l'avoir porté.",
    Location = "Talvash del Kissel (Forgefer - La Section Mystique " .. yellow .. "36,3" .. white .. ")",
    Note = "Le Paladin est à " .. yellow .. "[2]" .. white .. ".",
    Prequest = "Savoir pour un Prix",
    Folgequest = "Trouvez les Gemmes",
}
kQuestInstanceData.Uldaman.Alliance[11] = {
    Title = "Trouver les gemmes",
    Id = 2201,
    Level = 43,
    Attain = 40,
    Aim =
    "Trouvez le rubis, le saphir et la topaze qui sont éparpillés à travers Uldaman. Une fois que vous les aurez, contactez Talvash del Kissel en utilisant la Flasque de divination qu'il vous a donnée précédemment.\n\nC'est dans le journal, vous savez...\n* Le rubis a été caché dans une zone barricadée des Ombreforge.\n* La topaze a été dissimulée dans une urne, dans l'une des zones trogg, pas très loin de nains de l'Alliance.\n* Le saphir est en la possession du chef trogg, Grimelok.",
    Location = "Restes d'un Paladin (Uldaman " .. yellow .. "[2]" .. white .. ")",
    Note = "Les gemmes se trouvent à " ..
        yellow ..
        "[1]" ..
        white ..
        " dans une Urne Conspicue, " ..
        yellow .. "[8]" .. white .. " dans le Cache de Ombreforge, et " .. yellow .. "[9]" .. white ..
        " sur Grimlok. Notez qu'en ouvrant le Cache de Ombreforge, quelques monstres apparaîtront et vous attaqueront.\nUtilisez le Bol de Divination de Talvash pour rendre la quête et obtenir la suite.",
    Prequest = "Retour à Uldaman",
    Folgequest = "Restaurer le Collier",
}
kQuestInstanceData.Uldaman.Alliance[12] = {
    Title = "Réparer le collier",
    Id = 2204,
    Level = 44,
    Attain = 37,
    Aim =
    "Obtenir une Source d'énergie de la construction la plus puissante que vous pouvez trouver à Uldaman, puis la remettre à Talvash del Kissel à Forgefer.",
    Location = "Coupe de divination de Talvash",
    Note = "La Source de Puissance du Collier Brisé tombe d'Archaedas " .. yellow .. "[10]" .. white .. ".",
    Prequest = "Trouvez les Gemmes",
    Rewards = {
        Text = "Récompense :",
        { id = 7673 }, --Talvash's Enhancing Necklace Neck
    }
}
kQuestInstanceData.Uldaman.Alliance[13] = {
    Title = "Rechercher les composants à Uldaman",
    Id = 17,
    Level = 42,
    Attain = 36,
    Aim = "Apportez 12 Champignons magenta à Ghak Touchesoins, à Thelsamar.",
    Location = "Ghak Touchesoin (Loch Modan - Thelsamar " .. yellow .. "37,49" .. white .. ")",
    Note =
    "Les chapeaux sont dispersés à travers l'instance. Les herboristes peuvent les voir sur leur mini-carte si Suivre les Herbes est activé et qu'ils ont la quête.",
    Prequest = "Course aux Réactifs des Terres Ingrates",
    Rewards = {
        Text = "Récompense :",
        { id = 9030, quantity = 5 }, --Restorative Potion Potion
    }
}
kQuestInstanceData.Uldaman.Alliance[14] = {
    Title = "Des Trésors à recouvrer",
    Id = 1360,
    Level = 43,
    Attain = 33,
    Aim =
    "Récupérer les biens de Krom Rudebras dans son coffre dans le hall commun nord d'Uldaman et les lui rapporter à Forgefer.",
    Location = "Krom Stoutarm (Forgefer - Hall des Explorateurs " .. yellow .. "74,9" .. white .. ")",
    Note =
        "Vous trouvez le trésor avant d'entrer dans l'instance. Il se trouve au nord des grottes, à l'extrémité sud-est du premier tunnel. Sur la carte de l'entrée, il est à " ..
        yellow .. "[4]" .. white .. ".",
}
kQuestInstanceData.Uldaman.Alliance[15] = {
    Title = "Les disques de platine",
    Id = 2278,
    Level = 47,
    Attain = 40,
    Aim =
    "Parlez au Gardien des pierres pour connaître le Savoir qu'il défend. Une fois découvert ce qu'ils peuvent offrir, activez les Disques de Norgannon.",
    Location = "Les Disques de Norgannon (Uldaman " .. yellow .. "[11]" .. white .. ")",
    Note =
        "Après avoir reçu la quête, parlez au gardien de pierre à gauche des disques. Puis utilisez à nouveau les disques de platine pour recevoir les disques miniatures, que vous devrez apporter au Haut Explorateur Magellas à Forgefer - Salle des Explorateurs (" ..
        yellow .. "69,18" .. white .. "). La suite commence avec un autre PNJ qui se trouve à proximité.",
    Folgequest = "Préfigurations d'Uldum",
    Rewards = {
        Text = "Récompense : 1 et 2 ou 3",
        { id = 9587 },               --Thawpelt Sack Bag
        { id = 3928, quantity = 5 }, --Superior Healing Potion Potion
        { id = 6149, quantity = 5 }, --Greater Mana Potion Potion
    }
}
kQuestInstanceData.Uldaman.Alliance[16] = {
    Title = "L'énergie d'Uldaman",
    Id = 1956,
    Level = 40,
    Attain = 35,
    Aim = "Récupérer une Source d'énergie en obsidienne et la rapporter à Tabetha dans le marécage d'Âprefange.",
    Location = "Tabetha (Marais des Chagrins " .. yellow .. "46,57" .. white .. ")",
    Note = red ..
        "Mage seulement" ..
        white .. ": La Source de Puissance Obsidienne tombe du Sentinelle Obsidienne à " .. yellow .. "[5]" .. white .. ".",
    Prequest = "L'Exorcisme",
    Folgequest = "Vagues de Mana",
}
kQuestInstanceData.Uldaman.Alliance[17] = { --1.18
    Servers = { AtlasCFM.Server.TURTLE },
    Title = "Voler un Noyau",
    Id = 40129,
    Level = 45,
    Attain = 45,
    Aim = "Acquérez un Noyau de Puissance Intact du Trésor Ancien d'Uldaman " .. yellow .. "[11]" .. white .. ".",
    Location = "Torble Sparksprocket (Les Tarides " ..
        yellow .. "48.6,83" .. white .. " gnome aux lunettes violettes sous la tente, à côté du nain)",
    Note = "Noyau de puissance intact " ..
        yellow ..
        "[11]" ..
        white ..
        "dans la salle avec le disque en platine derrière le dernier boss, dans le coffre derrière le pilier droit.\nLa suite de quêtes commence dans les Tarides du Sud -> Bael Modan -> un peu au nord du chemin vers le Fort Bael'dun sous la tente. La première quête peut être obtenue au niveau 18, la dernière au niveau 53",
    Prequest = "Une Acquisition Ancienne",
    Folgequest = "L'Activation",
    Rewards = {
        Text = "Récompense :",
        { id = 60518 }, --Broken Core Pendant Neck
    }
}
kQuestInstanceData.Uldaman.Horde[1] = {
    Title = "Les pierres de puissance",
    Id = 2418,
    Level = 36,
    Attain = 30,
    Aim = "Apporter 8 Pierres de puissance Dentrium et 8 Pierres de puissance An'Alleum à Rigglefuzz dans les Terres ingrates.",
    Location = "Rigglefuzz (Terres Ingrates " .. yellow .. "42,52" .. white .. ")",
    Note = "Les pierres peuvent être trouvées sur n’importe quel ennemi Forgefrappe avant et dans l’instance.",
    Rewards = {
        Text = "Récompense : Choisissez-en une",
        { id = 9522 },  --Energized Stone Circle Shield
        { id = 10358 }, --Duracin Bracers Wrist, Mail
        { id = 10359 }, --Everlast Boots Feet, Cloth
    }
}
kQuestInstanceData.Uldaman.Horde[2] = {
    Title = "La solution à la malédiction",
    Id = 709,
    Level = 40,
    Attain = 30,
    Aim = "Apportez la Tablette de Ryun'eh à Theldurin l'Egaré.",
    Location = "Theldurin le Perdu (Terres ingrates " .. yellow .. "51,76" .. white .. ")",
    Note =
        "La tablette se trouve au nord des cavernes, à l'extrémité est d'un tunnel, avant l'instance. Sur la carte de l'entrée, elle se situe à " ..
        yellow .. "[3]" .. white .. ".",
    Folgequest = "À Forgefer pour le Digest de Yagyin",
    Rewards = {
        Text = "Récompense :",
        { id = 4746 }, --Doomsayer's Robe Chest, Cloth
    }
}
kQuestInstanceData.Uldaman.Horde[3] = {
    Title = "Réparer le Collier",
    Id = 2283,
    Level = 41,
    Attain = 37,
    Aim =
    "Rechercher dans l'excavation d'Uldaman un Collier de prix et le rapporter à Dran Droffers à Orgrimmar. Ce Collier peut être endommagé.",
    Location = "Dran Droffers (Orgrimmar - Le Drag " .. yellow .. "59,36" .. white .. ")",
    Note = "Le collier est un butin aléatoire dans l'instance.",
    Folgequest = "Récupération du Collier, Prise 2",
}
kQuestInstanceData.Uldaman.Horde[4] = {
    Title = "Réparer le Collier, deuxième prise",
    Id = 2284,
    Level = 41,
    Attain = 37,
    Aim = "Trouver, dans les profondeurs d'Uldaman, des indices sur la localisation des Gemmes.",
    Location = "Dran Droffers (Orgrimmar - Le Drag " .. yellow .. "59,36" .. white .. ")",
    Note = "Le Paladin est à " .. yellow .. "[2]" .. white .. ".",
    Prequest = "Récupération du Collier",
    Folgequest = "Traduction du Journal",
}
kQuestInstanceData.Uldaman.Horde[5] = {
    Title = "La traduction du Journal",
    Id = 2318,
    Level = 42,
    Attain = 37,
    Aim =
    "Trouver quelqu'un qui puisse traduire le journal du paladin. L'endroit le plus proche est Kargath, dans les Terres ingrates.",
    Location = "Restes d'un Paladin (Uldaman " .. yellow .. "[2]" .. white .. ")",
    Note = "Le traducteur Jarkal Mossmeld se trouve à Kargath (Terres Ingrates " .. yellow .. "2,46" .. white .. ").",
    Prequest = "Récupération du Collier, Prise 2",
    Folgequest = "Trouver les Gemmes et la Source de Pouvoir",
}
kQuestInstanceData.Uldaman.Horde[6] = {
    Title = "Trouver les gemmes et la source d'énergie",
    Id = 2339,
    Level = 44,
    Attain = 37,
    Aim =
    "Récupérer, dans Uldaman, les trois gemmes et une source d'énergie pour le collier, puis les rapporter à Jarkal Fondemousse, à Kargath. Jarkal pense que vous pouvez trouver une source d'énergie sur la machine la plus puissante d'Uldaman.\n\nC'est dans le journal, vous savez...\n* Le rubis a été caché dans une zone barricadée des Ombreforge.\n* La topaze a été dissimulée dans une urne, dans l'une des zones trogg, pas très loin de nains de l'Alliance.\n* Le saphir est en possession du chef trogg, Grimelok.",
    Location = "Jarkal Mossmeld (Terres Ingrates - Kargath " .. yellow .. "2,46" .. white .. ")",
    Note = "Les gemmes se trouvent à " ..
        yellow ..
        "[1]" ..
        white ..
        " dans une Urne Conspicue, " ..
        yellow .. "[8]" .. white .. " dans le Cache de Ombreforge, et " .. yellow .. "[9]" .. white ..
        " près de Grimlok. Notez qu'en ouvrant la Cache de Ombreforge, quelques monstres apparaîtront et vous attaqueront. La Source de Puissance du Collier Brisé tombe de Archaedas " ..
        yellow .. "[10]" .. white .. ".",
    Prequest = "Traduction du Journal",
    Folgequest = "Livrer les Gemmes",
    Rewards = {
        Text = "Récompense :",
        { id = 7888 }, --Jarkal's Enhancing Necklace Neck
    }
}
kQuestInstanceData.Uldaman.Horde[7] = {
    Title = "Rechercher les composants à Uldaman",
    Id = 2202,
    Level = 42,
    Attain = 36,
    Aim = "Apporter 12 Champignons magenta à Jarkal Fondemousse à Kargath.",
    Location = "Jarkal Mossmeld (Terres Ingrates - Kargath " .. yellow .. "2,69" .. white .. ")",
    Note =
    "Vous obtenez aussi la préquête de Jarkal Mossmeld.\nLes chapeaux sont dispersés dans toute l'instance. Les herboristes peuvent les voir sur leur mini-carte si Suivi d’Herbes est activé et qu'ils ont la quête.",
    Prequest = "Course aux Réactifs des Terres Ingrates",
    Folgequest = "Course aux Réactifs des Terres Ingrates II",
    Rewards = {
        Text = "Récompense :",
        { id = 9030, quantity = 5 }, --Restorative Potion Potion
    }
}
kQuestInstanceData.Uldaman.Horde[8] = {
    Title = "Des Trésors à recouvrer",
    Id = 2342,
    Level = 43,
    Attain = 33,
    Aim =
    "Rapporter à Patrick Garrett, à Fossoyeuse, son Trésor de famille, qui se trouve dans le Coffre de famille dans le Hall commun sud d'Uldaman.",
    Location = "Patrick Garrett (Fossoyeuse " .. yellow .. "72,48" .. white .. ")",
    Note =
        "Vous trouvez le trésor avant d’entrer dans l'instance. Il se trouve à la fin du tunnel sud. Sur la carte de l’entrée, il est à " ..
        yellow .. "[5]" .. white .. ".",
}
kQuestInstanceData.Uldaman.Horde[9] = createInheritedQuest(
    kQuestInstanceData.Uldaman.Alliance[15],
    {
        Aim =
        "Parlez avec le gardien de pierre et apprenez quelles connaissances anciennes il renferme. Une fois que vous avez appris ce savoir, activez les Disques de Norgannon. -> Prenez la version miniature des Disques de Norgannon et apportez-la à l'un des sages à Thunder Bluff.",
        Note =
            "Après avoir reçu la quête, parlez au gardien de pierre à gauche des disques. Ensuite, utilisez à nouveau les disques en platine pour recevoir les disques miniatures, que vous devrez apporter au Sage Chercheur de Vérité à Thunder Bluff (" ..
            yellow .. "34,46" .. white .. "). La suite commence avec un autre PNJ qui se trouve à proximité.",
    }
)

kQuestInstanceData.Uldaman.Horde[10] = kQuestInstanceData.Uldaman.Alliance[16]
kQuestInstanceData.Uldaman.Horde[11] = {
    Servers = { AtlasCFM.Server.TURTLE1 },
    Title = "Réquisition d'un noyau",
    Id = 40131,
    Level = 45,
    Attain = 45,
    Aim = "Acquérez un Noyau de Puissance Intact du Trésor Ancien d'Uldaman " .. yellow .. "[11]" .. white .. ".",
    Location = "Kex Maître-du-coup (Les Tarides " .. yellow .. "45.7,83.6" .. white .. " gobelin sous la tente.",
    Note = "Noyau de puissance intact " ..
        yellow ..
        "[11]" ..
        white ..
        ", dans la pièce avec le disque de platine derrière le dernier boss dans le coffre derrière le pilier droit.\nLa suite de quêtes commence dans les Étendues Sauvages du Sud -> Bael Modan -> côté ouest de la route vers Les Mille Pointes, à travers l'excavation de Bael Modan. La première quête peut être commencée au niveau 18. La dernière au niveau 53.",
    Prequest = "Une acquisition profitable",
    Folgequest = "L'activation profitable",
    Rewards = {
        Text = "Récompense :",
        { id = 60518 }, --Broken Core Pendant Neck
    }
}

--------------- Blackrock Depths ---------------
kQuestInstanceData.BlackrockDepths = {
    Story =
    "Ancienne capitale des nains Fer Noir, ce labyrinthe volcanique sert désormais de siège au pouvoir de Ragnaros le Seigneur du Feu. Ragnaros a découvert le secret de la création de la vie à partir de la pierre et prévoit de bâtir une armée de golems invincibles pour l'aider à conquérir l'ensemble de Mont Blackrock. Obsédé par la défaite de Nefarian et de ses sbires draconiques, Ragnaros ira à tous les extrêmes pour obtenir la victoire finale.",
    Caption = "Profondeurs de Blackrock",
    Alliance = {},
    Horde = {}
}
kQuestInstanceData.BlackrockDepths.Alliance[1] = {
    Title = "Héritage Sombrefer",
    Id = 3802,
    Level = 52,
    Attain = 48,
    Aim =
    "Tuer Fineous Sombrevire et récupérer le grand marteau, Souillefer. Apporter Souillefer au sanctuaire de Thaurissan et le placer sur la statue de Franclorn Le Forgebusier.",
    Location = "Franclorn Forgewright (Mont Blackrock " .. yellow .. "[3] sur la carte d'entrée" .. white .. ")",
    Note =
        "Franclorn se trouve au milieu de Blackrock, au-dessus de sa tombe. Vous devez être mort pour le voir ! Parlez-lui 2 fois pour commencer la quête.\nFineous Darkvire est à " ..
        yellow .. "[9]" .. white .. ". Vous trouverez le Sanctuaire à côté de l'arène " .. yellow .. "[7]" .. white .. ".",
    Prequest = "Héritage Fer Noir",
    Rewards = {
        Text = "Récompense :",
        { id = 11000 }, --Shadowforge Key Key
    }
}
kQuestInstanceData.BlackrockDepths.Alliance[2] = {
    Title = "Ribbly Fermevanne",
    Id = 4136,
    Level = 53,
    Attain = 48,
    Aim = "Apportez la Tête de Ribbly à Yuka Fermevanne, dans les Steppes Ardentes.",
    Location = "Yuka Robinetvissé (Steppes Ardentes - Crête de la Flamme " .. yellow .. "65,22" .. white .. ")",
    Note = "Vous obtenez la pré-quête de Yorba Robinetvissé (Tanaris - Port de Gadgetzan " ..
        yellow .. "67,23" .. white .. ").\nRibbly est à " .. yellow .. "[15]" .. white .. ".",
    Prequest = "Yuka Robinetvissé",
    Rewards = {
        Text = "Récompense : Choisissez-en une",
        { id = 11865 }, --Rancor Boots Feet, Cloth
        { id = 11963 }, --Penance Spaulders Shoulder, Leather
        { id = 12049 }, --Splintsteel Armor Chest, Mail
    }
}
kQuestInstanceData.BlackrockDepths.Alliance[3] = {
    Title = "Le philtre d'amour",
    Id = 4201,
    Level = 54,
    Attain = 50,
    Aim = "Apporter 4 Gromsang, 10 Veines d'argent de géant et la Fiole de Nagmara remplie à la gouvernante Nagmara dans les Profondeurs de Rochenoire.",
    Location = "Maîtresse Nagmara (Profondeurs de Blackrock " .. yellow .. "[15]" .. white .. ")",
    Note =
        "Vous obtenez les Veines Géantes d'Argent des Géants à Azshara. Le Sang-de-Grom peut être acquis le plus facilement soit auprès d'un herboriste, soit à l'Hôtel des Ventes. Enfin, le flacon peut être rempli au cratère de Go-Lakka (Cratère d'Un'Goro " ..
        yellow ..
        "31,50" .. white .. ").\nAprès avoir complété la quête, vous pouvez utiliser la porte arrière au lieu de tuer Phalanx.",
    Rewards = {
        Text = "Récompense : Choisissez-en une",
        { id = 11962 }, --Manacle Cuffs Wrist, Cloth
        { id = 11866 }, --Nagmara's Whipping Belt Waist, Leather
    }
}
kQuestInstanceData.BlackrockDepths.Alliance[4] = {
    Title = "Hurley Soufflenoir",
    Id = 4126,
    Level = 55,
    Attain = 50,
    Aim = "Apportez la Recette perdue de la Tonnebière à Ragnar Tonnebière, à Kharanos.",
    Location = "Ragnar Thunderbrew (Dun Morogh - Kharanos " .. yellow .. "46,52" .. white .. ")",
    Note = "Vous obtenez la pré-quête auprès d'Enohar Thunderbrew (Terres Foudroyées - Forteresse de Nethergarde " ..
        yellow ..
        "61,18" ..
        white ..
        ").\nVous obtenez la recette auprès de l'un des gardes qui apparaît si vous détruisez l'ale " ..
        yellow .. "[15]" .. white .. ".",
    Prequest = "Ragnar Tonnebière",
    Rewards = {
        Text = "Récompense : 1 et 2 ou 3",
        { id = 12003, quantity = 10 }, --Dark Dwarven Lager Potion
        { id = 11964 },                --Swiftstrike Cudgel Main Hand, Mace
        { id = 12000 },                --Limb Cleaver Two-Hand, Axe
    }
}
kQuestInstanceData.BlackrockDepths.Alliance[5] = {
    Title = "Incendius !",
    Id = 4263,
    Level = 56,
    Attain = 48,
    Aim = "Trouver le Seigneur Incendius dans les Profondeurs de Rochenoire et le détruire !",
    Location = "Jalinda Sprig (Steppes Ardentes - Veille de Morgan " .. yellow .. "85,69" .. white .. ")",
    Note = "Vous obtenez également la pré-quête auprès de Jalinda Sprig. Vous trouvez Seigneur Incendius à " ..
        yellow .. "[10]" .. white .. ".",
    Prequest = "Grand seigneur Pyron",
    Rewards = {
        Text = "Récompense : Choisissez-en une",
        { id = 12113 }, --Sunborne Cape Back
        { id = 12114 }, --Nightfall Gloves Hands, Leather
        { id = 12112 }, --Crypt Demon Bracers Wrist, Mail
        { id = 12115 }, --Stalwart Clutch Waist, Plate
    }
}
kQuestInstanceData.BlackrockDepths.Alliance[6] = {
    Title = "Le Cœur de la montagne",
    Id = 4123,
    Level = 55,
    Attain = 50,
    Aim = "Apportez le Cœur de la montagne à Maxwort Uberbrille dans les Steppes Ardentes.",
    Location = "Maxwort Uberglint (Steppes Ardentes - Crête de la Flamme " .. yellow .. "65,23" .. white .. ")",
    Note = "Vous trouvez le Cœur à " ..
        yellow ..
        "[8]" ..
        white ..
        " dans un coffre-fort. Vous obtenez la clé du coffre auprès de Warder Stillgiss. Il apparaît après avoir ouvert tous les petits coffres.",
}
kQuestInstanceData.BlackrockDepths.Alliance[7] = {
    Title = "Du beau matériel",
    Id = 4286,
    Level = 56,
    Attain = 50,
    Aim =
    "Trouvez 20 Sacoches Sombrefer.",
    Location = "Oralius (Steppes Ardentes - Veille de Morgan " .. yellow .. "84,68" .. white .. ")",
    Note = "Tous les nains peuvent lâcher ces sacs.",
    Rewards = {
        Text = "Récompense :",
        { id = 11883 }, --A Dingy Fanny Pack Container
    }
}
kQuestInstanceData.BlackrockDepths.Alliance[8] = {
    Title = "Maréchal Windsor",
    Id = 4241,
    Level = 54,
    Attain = 48,
    Aim =
    "Partir pour le mont Rochenoire au nord-ouest et pénétrer dans les Profondeurs de Rochenoire. Découvrir ce qu'il est advenu du Maréchal Windsor.\n\nVous vous souvenez que John le Loqueteux a dit que Windsor avait été traîné en prison.",
    Location = "Maréchal Maxwell (Steppes Ardentes - Veille de Morgan " .. yellow .. "84,68" .. white .. ")",
    Note =
        "Ceci fait partie de la chaîne de quêtes d'attunement à Onyxia. Elle commence auprès de Helendis Riverhorn (Steppes Ardentes - Veille de Morgan " ..
        yellow ..
        "85,68" ..
        white ..
        ").\nLe Maréchal Windsor est à " ..
        yellow .. "[4]" .. white .. ". Vous devez revenir voir Maxwell après avoir complété cette quête.",
    Prequest = "Menace des Draconiens -> Les Véritables Maîtres",
    Folgequest = "Espoir Abandonné",
    Rewards = {
        Text = "Récompense : Choisissez-en une",
        { id = 12018 }, --Conservator Helm Head, Mail
        { id = 12021 }, --Shieldplate Sabatons Feet, Plate
        { id = 12041 }, --Windshear Leggings Legs, Leather
    }
}
kQuestInstanceData.BlackrockDepths.Alliance[9] = {
    Title = "Une note chiffonnée",
    Id = 4264,
    Level = 58,
    Attain = 50,
    Aim =
    "Il se peut que vous ayez simplement buté sur quelque chose qui pourrait intéresser le maréchal Windsor au plus haut point. Il reste peut-être encore un peu d'espoir, après tout…",
    Location = "Un Mot Froissé (butin aléatoire des Profondeurs de Blackrock)",
    Note = "Ceci fait partie de la chaîne de quêtes d'accord avec Onyxia. Le maréchal Windsor se trouve à " ..
        yellow .. "[4]" .. white .. ". La meilleure chance d'obtenir des objets semble être auprès des monstres de Fer noir autour de la Carrière.",
    Prequest = "Espoir Abandonné",
    Folgequest = "Un Fragment d'Espoir",
}
kQuestInstanceData.BlackrockDepths.Alliance[10] = {
    Title = "Un espoir en lambeaux",
    Id = 4282,
    Level = 58,
    Attain = 50,
    Aim =
    "Rapporter les Informations égarées du maréchal Windsor.\n\nLe maréchal Windsor pense qu'ils sont détenus par le seigneur golem Argelmach et par le général Forgehargne.",
    Location = "Maréchal Windsor (Profondeurs de Rochenoire " .. yellow .. "[4]" .. white .. ")",
    Note = "Ceci fait partie de la chaîne de quêtes d'accord avec Onyxia. Le maréchal Windsor se trouve à " ..
        yellow .. "[4]" .. white .. ".\nVous trouverez le seigneur Golem Argelmach à " ..
        yellow .. "[14]" .. white .. ", le général Angerforge à " .. yellow .. "[13]" .. white .. ".",
    Prequest = "Un Mot Froissé",
    Folgequest = "Evasion !",
}
kQuestInstanceData.BlackrockDepths.Alliance[11] = {
    Title = "Évasion !",
    Id = 4322,
    Level = 58,
    Attain = 50,
    Aim = "Aider le maréchal Windsor à récupérer son équipement et à libérer ses amis. Ensuite, retourner voir le maréchal Maxwell.",
    Location = "Maréchal Windsor (Profondeurs de Rochenoire " .. yellow .. "[4]" .. white .. ")",
    Note = "Ceci fait partie de la chaîne de quêtes d'accord avec Onyxia. Le maréchal Windsor se trouve à " ..
        yellow ..
        "[4]" ..
        white ..
        ".\nLa quête est plus facile si vous nettoyez l'Anneau de Loi (" ..
        yellow ..
        "[6]" ..
        white ..
        ") et le chemin vers l'entrée avant de commencer l'événement. Vous trouverez le maréchal Maxwell aux Steppes Ardentes - Vigie de Morgan (" ..
        yellow .. "84,68" .. white .. ")",
    Prequest = "Un Fragment d'Espoir",
    Folgequest = "Rendez-vous à Hurlevent",
    Rewards = {
        Text = "Récompense : 1 et 2 ou 3",
        { id = 12065 }, --Ward of the Elements Trinket
        { id = 12061 }, --Blade of Reckoning One-Hand, Sword
        { id = 12062 }, --Skilled Fighting Blade One-Hand, Dagger
    }
}
kQuestInstanceData.BlackrockDepths.Alliance[12] = {
    Title = "Un goût de flammes",
    Id = 4024,
    Level = 58,
    Attain = 52,
    Aim = "Partez pour les Profondeurs de Rochenoire et tuez Bael'Gar.\n\nVous savez seulement que le géant demeure à l'intérieur des Profondeurs de Rochenoire. N'oublier pas d'utiliser l'Ecaille des dragons noirs altérée pour capturer l'Essence ardente.\n\nApporter l'Essence ardente recouverte à Cyrus Lerepenti." ..
        yellow .. "[11]" .. white .. " Retournez l'Essence Incandescente Encaissée à Cyrus Therepentous.",
    Location = "Cyrus Therepentous (Steppes Ardentes " .. yellow .. "94,31" .. white .. ")",
    Note = "La chaîne de quêtes commence avec Kalaran Lamevent (Gorge des Vents Brûlante " ..
        yellow .. "39,38" .. white .. ").\nBael'Gar se trouve à " .. yellow .. "[11]" .. white .. ".",
    Prequest = "La Flamme Parfaite -> Un Goût de Flamme",
    Rewards = {
        Text = "Récompense : Choisissez-en une",
        { id = 12066 }, --Shaleskin Cape Back
        { id = 12082 }, --Wyrmhide Spaulders Shoulder, Leather
        { id = 12083 }, --Valconian Sash Waist, Cloth
    }
}
kQuestInstanceData.BlackrockDepths.Alliance[13] = {
    Title = "Kharan Force-martel",
    Id = 4341,
    Level = 59,
    Attain = 50,
    Aim =
    "Allez dans les Profondeurs de Rochenoire et trouvez Kharan Force-martel.\n\nLe roi a mentionné que Kharan était retenu prisonnier là-bas ; cherchez une prison.",
    Location = "Roi Magni Barbe-de-Bronze (Forgefer " .. yellow .. "39,55" .. white .. ")",
    Note = "La pré-quête commence avec l'Historien Royal Archesonus (Forgefer " ..
        yellow .. "38,55" .. white .. "). Kharan Marteaudur se trouve à " .. yellow .. "[2]" .. white .. ".",
    Prequest = "Les Ruines Fumantes de Thaurissan",
    Folgequest = "Le Conte de Kharan",
}
kQuestInstanceData.BlackrockDepths.Alliance[14] = {
    Title = "Le destin du Royaume",
    Id = 4362,
    Level = 59,
    Attain = 50,
    Aim =
    "Retourner dans les Profondeurs de Rochenoire et secourir la Princesse Moira Barbe-de-bronze, prisonnière de l'Empereur Dagran Thaurissan.",
    Location = "Roi Magni Barbe-de-Bronze (Forgefer " .. yellow .. "39,55" .. white .. ")",
    Note = "La princesse Moira Barbe-de-Bronze se trouve à " ..
        yellow ..
        "[21]" ..
        white ..
        ". Pendant le combat, elle pourrait soigner Dagran. Essayez de l'interrompre aussi souvent que possible, mais dépêchez-vous car elle ne doit pas mourir ou vous ne pourrez pas terminer la quête ! Après avoir parlé avec elle, vous devez retourner auprès de Magni Barbe-de-Bronze.",
    Prequest = "Le Porteur de Mauvaises Nouvelles",
    Folgequest = "La Surprise de la Princesse",
    Rewards = {
        Text = "Récompense : Choisissez-en une",
        { id = 12548 }, --Magni's Will Ring
        { id = 12543 }, --Songstone of Ironforge Ring
    }
}
kQuestInstanceData.BlackrockDepths.Alliance[15] = {
    Title = "Harmonisation avec le Cœur du Magma",
    Id = 7848,
    Level = 60,
    Attain = 55,
    Aim =
    "Aventurez-vous jusqu'au portail d'entrée du Cœur du Magma dans les profondeurs de Rochenoire et récupérez un Fragment du Magma. Lorsque ce sera fait, retournez voir Lothos Ouvrefaille au mont Rochenoire.",
    Location = "Lothos Riftwaker (Mont Blackrock " .. yellow .. "[2] sur la carte de l'entrée" .. white .. ")",
    Note =
        "Après avoir complété cette quête, vous pouvez utiliser la pierre à côté de Lothos Riftwaker pour entrer dans le Cœur du Magma. Vous trouvez le Fragment du Cœur près de " ..
        yellow .. "[23]" .. white .. ", très proche du portail du Cœur du Magma.",
}
kQuestInstanceData.BlackrockDepths.Alliance[16] = {
    Title = "Le défi",
    Id = 9015,
    Level = 60,
    Attain = 58,
    Aim =
    "Rendez-vous dans le Cercle de la loi, dans les profondeurs de Rochenoire, et placez la Bannière de provocation en son centre lorsque vous serez condamné par le Juge supérieur Mornepierre. Tuez Theldren et ses gladiateurs, puis retournez voir Anthion Harmon dans les Maleterres de l'Est avec le premier morceau de l'amulette du seigneur Valthalak.",
    Location = "Falrin Treeshaper (Hache-Tripes Ouest " .. yellow .. "[1] Bibliothèque" .. white .. ")",
    Note =
    "La quête de suivi est différente pour chaque classe. Toute la suite de quêtes commence avec la quête « Une Proposition Sincère » de Deliana Forgefer dans la salle des rois derrière la banque",
    Prequest = "L'Enchantement de l'Instigateur",
    Folgequest = "(Quêtes de Classe)",
}
kQuestInstanceData.BlackrockDepths.Alliance[17] = {
    Title = "Le Calice spectral",
    Id = 4083,
    Level = 55,
    Attain = 40,
    Aim = "Les gemmes ne font aucun bruit en tombant dans les profondeurs du calice... ",
    Location = "Gloom'rel (Profondeurs de Blackrock " .. yellow .. "[18]" .. white .. ")",
    Note = red ..
        "Seuls les Mineurs avec une compétence de 230 ou plus peuvent obtenir cette quête pour apprendre à Fondre le Fer Noir." ..
        white ..
        " Matériaux pour le Calice : 2 [Rubis Étoile], 20 [Lingot d'Or], 10 [Lingot de Truesilver]. Ensuite, si vous avez du [Minerai de Fer Noir] vous pouvez l'apporter à la Fonderie Noire à " ..
        yellow .. "[22]" .. white .. " et le fondre.",
}
kQuestInstanceData.BlackrockDepths.Alliance[18] = {
    Servers = { AtlasCFM.Server.TURTLE1 },
    Title = "Opération Aider Jabbey",
    Id = 40757,
    Level = 58,
    Attain = 50,
    Aim =
    "Rendez-vous dans les Profondeurs de Blackrock et récupérez le 'Tabac Extrêmement Puissant' de Darneg Barbe-sombre près du Domicile, pour Jabbey au Port de Baie-du-Butin à Tanaris.",
    Location = "Jabbey (Tanaris, Port de Baie-du-Butin " .. yellow .. "67,24" .. white .. ")",
    Note = "La suite de quêtes commence chez Bixxle Screwfuse (Île de Tel'Abim " ..
        yellow ..
        "52,34" ..
        white ..
        "). butin de Darneg Barbe-sombre. Récompenses de la quête Operation Final Repairs (Colliers) et de la quête finale - Le Profanateur de Fer Noir (Fusil).",
    Prequest = "Opération Screwfuse 1000 -> Opération RÉPARER Screwfuse 1000",
    Folgequest =
    "Opération Aider Jabbey 2 -> Opération Retour à Screwfuse -> Opération Réparations Finales -> Secrets du Profanateur de Fer Noir -> Le Profanateur de Fer Noir",
    Rewards = {
        Text = "Récompense : 1 ou 2 et 3",
        { id = 60996 }, --Bixxle's Necklace of Control Neck
        { id = 60997 }, --Bixxle's Necklace of Mastery Neck
    }
}
kQuestInstanceData.BlackrockDepths.Alliance[19] = {
    Servers = { AtlasCFM.Server.TURTLE1 },
    Title = "Le Profanateur de Fer Noir",
    Id = 40762,
    Level = 60,
    Attain = 55,
    Aim = "J'ai besoin d'un Condenseur de Magma des Profondeurs de Blackrock, vous pouvez le trouver près du Laboratoire des Golems " ..
        yellow .. "[25]" .. white .. ".",
    Location = "Bixxle Screwfuse (Île de Tel'Abim à l'est de Tanaris)",
    Note =
    "Cette quête nécessite de collecter 4 objets. \n1) Condenseur de magma (profondeurs de roche noire dans la caisse de condensateur de magma) \n2) Tonneau d’arcanite complexe (flèche Blackrock dans un contenant de tonneaux d’arcanite complexe)\n3) Fragment en fusion (Noyau en fusion du Destroyer en fusion). \n4) Fusil de fer noir (fabriqué par les Ingénieurs). \nPour finir la construction, j’aurai aussi besoin de Noyau Ardent (x3) trouvé dans Noyau Fondu, et de Barres de Thorium Enchantées (x10).",
    Prequest = "Opération Help Jabbey - > Secrets du Profanateur de Fer Noir",
    Rewards = {
        Text = "Récompense :",
        { id = 61068 }, --Dark Iron Desecrator Gun
    }
}
kQuestInstanceData.BlackrockDepths.Alliance[20] = {
    Servers = { AtlasCFM.Server.TURTLE1 },
    Title = "Revanche sénatoriale",
    Id = 40464,
    Level = 56,
    Attain = 45,
    Aim =
    "Tuez 25 sénateurs de Ombreforge profondément dans les Profondeurs de Blackrock pour Orvak Sternrock au col Blackrock dans les Steppes Brûlantes.",
    Location = "Orvak Sternrock (après les montagnes Redridge - col des Steppes Brûlantes " ..
        yellow .. "76,68" .. white .. ", à l’ouest depuis le camp de l’alliance)",
    Note = "Cette quête commence à Radgan Deepblaze, à côté d’Orvak Sternrock, avec la quête « Gagner la confiance d’Orvak »",
    Prequest = "Gagner la confiance d’Orvak -> Entendre son histoire -> La réserve de Sternrock",
    Rewards = {
        Text = "Récompense :",
        { id = 60668 }, --Badge of Shadowforge Trinket
    }
}
kQuestInstanceData.BlackrockDepths.Alliance[21] = {
    Servers = { AtlasCFM.Server.TURTLE1 },
    Title = "Le Noyau du Golem Arcanique",
    Id = 40467,
    Level = 55,
    Attain = 45,
    Aim = "Trouvez, et récupérez un Noyau de Golem Arcanique auprès du Seigneur Golem Argelmach " ..
        yellow ..
        "[14]" .. white .. " dans les profondeurs de Blackrock et retour à Radgan Deepblaze au col Blackrock dans les Steppes ardentes.",
    Location = " Radgan Deepblaze (après Les Carmines - col des Steppes ardentes " ..
        yellow .. "76,68" .. white .. ", à l’ouest depuis le camp de l’alliance)",
    Note = "Cette quête commence à Radgan Deepblaze, à côté d’Orvak Sternrock, avec la quête « Gagner la confiance d’Orvak »",
    Prequest =
    "Gagner la confiance d’Orvak -> entendre l’histoire d’Orvak -> la réserve de Sternrock -> découvrir des secrets de golem -> pour acheter des informations secrètes",
    Rewards = {
        Text = "Récompense :",
        { id = 60672 }, --Energized Golem Core Trinket
    }
}
kQuestInstanceData.BlackrockDepths.Alliance[22] = {
    Servers = { AtlasCFM.Server.TURTLE1 },
    Title = "Pour construire un Pounder",
    Id = 80401,
    Level = 60,
    Attain = 30,
    Aim =
        "En plus de cela, j’ai aussi besoin d’un Noyau de Golem Parfait pour le Pounder. Les golems de Fer Noir dans les Profondeurs de Blackrock sont une bonne source. Seigneur Golem Argelmach " ..
        yellow .. "[14]" .. white .. " Il en a probablement un.",
    Location = "Oglethorpe Obnoticus <Maître Ingénieur Gnome> (Vallée Stranglethorn ; Baie à Butin " ..
        yellow .. "28.4,76.3" .. white .. ").",
    Note = red ..
        "(Ingénieurs uniquement)" ..
        white ..
        "Cette quête nécessite de collecter 3 objets.  \n1) Servomoteur calibré au thorium (Monastère Écarlate de Myrmidon Écarlate)\n2) Noyau de Golem Parfait (Profondeurs de Roche Noire de Seigneur golem Argelmach)\n3) Baguette d’adamantite (Stratholme de Forgeur de marteaux écarlate)\n« Brise-foule 9-60 » dans Gnomeregan lance « Unité centrale intacte du Brise-foule » qui lance le pré-Quête « Un cerveau percutant ».",
    Prequest = "Un cerveau qui batt à tout rompre " .. red .. "(Ingénieurs uniquement)", --80398
    Rewards = {
        Text = "Récompense : Choisissez-en une",
        { id = 81253 }, --Reinforced Red Pounder Mount
        { id = 81252 }, --Reinforced Green Pounder Mount
        { id = 81251 }, --Reinforced Blue Pounder Mount
        { id = 81250 }, --Reinforced Black Pounder Mount
    }
}
kQuestInstanceData.BlackrockDepths.Alliance[23] = {
    Servers = { AtlasCFM.Server.TURTLE1 },
    Title = "Bière du Voile d’Hiver",
    Id = 40748,
    Level = 55,
    Attain = 45,
    Aim = "Récupérez le Fût du Voile d’Hiver dans les cavernes des Profondeurs de Blackrock pour la Hache de Feu de Bomarn à la Vallée du Voile d’Hiver",
    Location = "Hache à feu de Bomarn à la Vallée du Voile d’Hiver",
    Note = red ..
        "DISPONIBLE UNIQUEMENT tant que l’événement de vacances Winter Veil est actif !" ..
        white ..
        "Ces sales Fer Noirs l’ont volé, sans doute caché dans leur taverne " ..
        yellow .. "[15]" .. white .. " au cœur des profondeurs de Blackrock.",
}
for i = 1, 3 do
    kQuestInstanceData.BlackrockDepths.Horde[i] = kQuestInstanceData.BlackrockDepths.Alliance[i]
end
kQuestInstanceData.BlackrockDepths.Horde[4] = {
    Title = "Recette perdue de la Tonnebière",
    Id = 4134,
    Level = 55,
    Attain = 50,
    Aim = "Apportez la Recette perdue de la Tonnebière à Vivian Lagrave à Kargath.",
    Location = "Shadowmage Vivian Lagrave (Terres ingrates - Kargath " .. yellow .. "2,47" .. white .. ")",
    Note = "Vous obtenez la demande de l’Apothicaire Zinge dans Fossoyeuse - L’Apothécarium (" ..
        yellow ..
        "50,68" ..
        white ..
        ").\nVous obtenez la recette auprès de l'un des gardes qui apparaît si vous détruisez l'ale " ..
        yellow .. "[15]" .. white .. ".",
    Prequest = "Vivian Lagrave",
    Rewards = {
        Text = "Récompense : 1 et 2 et 3 ou 4",
        { id = 3928, quantity = 5 }, --Superior Healing Potion Potion
        { id = 6149, quantity = 5 }, --Greater Mana Potion Potion
        { id = 11964 },              --Swiftstrike Cudgel Main Hand, Mace
        { id = 12000 },              --Limb Cleaver Two-Hand, Axe
    }
}
kQuestInstanceData.BlackrockDepths.Horde[5] = {
    Title = "Le Cœur de la montagne",
    Id = 4123,
    Level = 55,
    Attain = 50,
    Aim = "Apportez le Cœur de la montagne à Maxwort Uberbrille dans les Steppes Ardentes.",
    Location = "Maxwort Uberglint (Steppes Ardentes - Crête de la Flamme " .. yellow .. "65,23" .. white .. ")",
    Note = "Vous trouvez le Cœur à " ..
        yellow ..
        "[8]" ..
        white ..
        " dans un coffre-fort. Vous obtenez la clé du coffre auprès de Warder Stillgiss. Il apparaît après avoir ouvert tous les petits coffres.",
}
kQuestInstanceData.BlackrockDepths.Horde[6] = {
    Title = "TUER À VUE : nains sombrefers",
    Id = 4081,
    Level = 52,
    Attain = 48,
    Aim =
    "Pénétrez dans les Profondeurs de Rochenoire et tuez les vils agresseurs !\n\nLe chef de guerre Sangredent veut que vous tuiez 15 Gardes ragenclumes, 10 Gardiens ragenclumes et 5 Fantassins ragenclumes. Retourner le voir une fois votre mission accomplie.",
    Location = "Panneau (Terres ingrates - Kargath " .. yellow .. "3,47" .. white .. ")",
    Note =
        "Vous trouvez les nains dans la première partie des Profondeurs de Blackrock. \nVous trouvez le Seigneur de Guerre Goretooth à Kargath, au sommet de la tour (Terres ingrates, " ..
        yellow .. "5,47" .. white .. ").",
    Folgequest = "TUER À VUE : Hauts fonctionnaires de Dark Iron",
}
kQuestInstanceData.BlackrockDepths.Horde[7] = {
    Title = "TUER À VUE : Officiers de haut rang sombrefers",
    Id = 4082,
    Level = 54,
    Attain = 50,
    Aim =
    "Pénétrez dans les Profondeurs de Rochenoire et tuez les vils agresseurs !\n\nLe Chef de guerre Sangredent veut que vous tuiez 10 Médecins ragenclumes, 10 Soldats ragenclumes et 10 Officiers ragenclumes. Retourner le voir une fois votre mission accomplie.",
    Location = "Panneau (Terres ingrates - Kargath " .. yellow .. "3,47" .. white .. ")",
    Note = "Tu trouves les nains près de Bael’Gar " ..
        yellow ..
        "[11]" ..
        white ..
        ". Vous trouvez le Seigneur de Guerre Goretooth à Kargath, au sommet de la tour (Terres ingrates, " ..
        yellow ..
        "5,47" .. white .. "). \n La quête suivante commence à Lexlort (Terres ingrates - Kargath " .. yellow .. "5,47" ..
        white ..
        "). Vous trouvez Grark Lorkrub dans les Steppes Ardentes (" ..
        yellow .. "38,35" .. white .. "). Il faut réduire sa vie en dessous de 50 % pour le lier et commencer une quête d’escorte.",
    Prequest = "TUER À VUE : Nains de Fer Noir",
    Folgequest = "Grark Lorkrub - > Situation précaire (quête d’escorte)",
}
kQuestInstanceData.BlackrockDepths.Horde[8] = {
    Title = "Opération : Mort à Forgehargne",
    Id = 4132,
    Level = 58,
    Attain = 52,
    Aim =
    "Voyagez jusqu'aux Profondeurs de Rochenoire et tuez le général Forgehargne ! Une fois votre mission accomplie, retournez voir le seigneur de guerre Sangredent.",
    Location = "Seigneur de guerre Goretooth (Terres ingrates - Kargath " .. yellow .. "5,47" .. white .. ")",
    Note = "Vous trouvez le général Angerforge à " ..
        yellow ..
        "[13]" ..
        white ..
        ". Il appelle à l’aide en dessous de 30 % ! \nLa quête commence à Lexlort (Terres ingrates - Kargath, sur la tour) avec la quête « Grark Lorkrub ».",
    Prequest = "Grark Lorkrub - > Situation précaire",
    Rewards = {
        Text = "Récompense :",
        { id = 12059 }, --Conqueror's Medallion Neck
    }
}
kQuestInstanceData.BlackrockDepths.Horde[9] = {
    Title = "La révolte des machines",
    Id = 4063,
    Level = 58,
    Attain = 52,
    Aim =
    "Trouver et tuer le Seigneur des golems Argelmach. Rapporter sa tête à Lotwil. Collecter également 10 Noyaux d'élémentaire intacts sur les Golems ravarage et les Assemblages porteguerre qui protègent Argelmach. Vous savez cela car vous êtes médium.",
    Location = "Lotwil Veriatus (Terres ingrates " .. yellow .. "25,44" .. white .. ")",
    Note = "Vous obtenez la pré-quête auprès de l'Hierophant Thédora Mulvadania (Terres Ingrates - Kargath " ..
        yellow .. "3,47" .. white .. ").\nVous trouvez Argelmach à " .. yellow .. "[14]" .. white .. ".",
    Prequest = "L’essor des machines",
    Rewards = {
        Text = "Récompense : Choisissez-en une",
        { id = 12109 }, --Azure Moon Amice Back
        { id = 12110 }, --Raincaster Drape Back
        { id = 12108 }, --Basaltscale Armor Chest, Mail
        { id = 12111 }, --Lavaplate Gauntlets Hands, Plate
    }
}
kQuestInstanceData.BlackrockDepths.Horde[10] = {
    Title = "Un goût de flammes",
    Id = 4024,
    Level = 58,
    Attain = 52,
    Aim = "Partez pour les Profondeurs de Rochenoire et tuez Bael'Gar.\n\nVous savez seulement que le géant demeure à l'intérieur des Profondeurs de Rochenoire. N'oublier pas d'utiliser l'Ecaille des dragons noirs altérée pour capturer l'Essence ardente.\n\nApporter l'Essence ardente recouverte à Cyrus Lerepenti." ..
        yellow .. "[11]" .. white .. " Retournez l'Essence Incandescente Encaissée à Cyrus Therepentous.",
    Location = "Cyrus Therepentous (Steppes Ardentes " .. yellow .. "94,31" .. white .. ")",
    Note = "La chaîne de quêtes commence avec Kalaran Lamevent (Gorge des Vents Brûlante " ..
        yellow .. "39,38" .. white .. ").\nBael'Gar se trouve à " .. yellow .. "[11]" .. white .. ".",
    Prequest = "La Flamme Parfaite -> Un Goût de Flamme",
    Rewards = {
        Text = "Récompense : Choisissez-en une",
        { id = 12066 }, --Shaleskin Cape Back
        { id = 12082 }, --Wyrmhide Spaulders Shoulder, Leather
        { id = 12083 }, --Valconian Sash Waist, Cloth
    }
}
kQuestInstanceData.BlackrockDepths.Horde[11] = {
    Title = "Discordance des flammes",
    Id = 3907,
    Level = 56,
    Attain = 48,
    Aim =
    "Pénétrez dans les Profondeurs de Rochenoire et traquez le Seigneur Incendius. Tuez-le puis donner tous les renseignements que vous pourrez trouver à Cœur-de-tonnerre.",
    Location = "Cœur-de-tonnerre (Terres Ingrates - Kargath " .. yellow .. "3,48" .. white .. ")",
    Note = "Vous obtenez également la pré-quête auprès de Cœur-de-tonnerre.\nVous trouvez le seigneur Incendius à " ..
        yellow .. "[10]" .. white .. ".",
    Prequest = "Discorde de la Flamme",
    Rewards = {
        Text = "Récompense : Choisissez-en une",
        { id = 12113 }, --Sunborne Cape Back
        { id = 12114 }, --Nightfall Gloves Hands, Leather
        { id = 12112 }, --Crypt Demon Bracers Wrist, Mail
        { id = 12115 }, --Stalwart Clutch Waist, Plate
    }
}
kQuestInstanceData.BlackrockDepths.Horde[12] = {
    Title = "Le dernier élément",
    Id = 7201,
    Level = 54,
    Attain = 48,
    Aim =
    "Partir pour les Profondeurs de Rochenoire et trouver 10 Essences des éléments. Commencer vos recherches par les golems et par les créateurs de golems. Vivian Lagrave a aussi marmonné quelque chose à propos d'élémentaires.",
    Location = "Shadowmage Vivian Lagrave (Terres ingrates - Kargath " .. yellow .. "2,47" .. white .. ")",
    Note = "Vous obtenez la pré-quête auprès de Cœur-de-tonnerre (Terres Ingrates - Kargath " ..
        yellow .. "3,48" .. white .. ").\nChaque élémentaire peut lâcher l'Essence",
    Prequest = "Discorde de la Flamme",
    Rewards = {
        Text = "Récompense :",
        { id = 12038 }, --Lagrave's Seal Ring
    }
}
kQuestInstanceData.BlackrockDepths.Horde[13] = {
    Title = "Commandant Gor'shak",
    Id = 3981,
    Level = 52,
    Attain = 48,
    Aim =
    "Trouver le commandant Gor'shak dans les Profondeurs de Rochenoire.\n\nVous vous souvenez que le dessin maladroit représentait également des barreaux au-dessus du portrait. Peut-être devriez-vous rechercher un genre de prison.",
    Location = "Galamav le Tireur d’Élite (Terres Ingrates - Kargath " .. yellow .. "5,47" .. white .. ")",
    Note = "Vous obtenez la pré-quête auprès de Cœur-de-tonnerre (Terres Ingrates - Kargath " ..
        yellow ..
        "3,48" ..
        white ..
        ").\nVous trouvez le commandant Gor'shak à " ..
        yellow .. "[3]" .. white .. ". La clé pour ouvrir la prison tombe du Haut Interrogateur Gerstahn " ..
        yellow .. "[5]" .. white .. ". Si vous lui parlez et commencez la quête suivante, des ennemis apparaissent.",
    Prequest = "Discorde de la Flamme",
    Folgequest = "Que se passe-t-il ?",
}
kQuestInstanceData.BlackrockDepths.Horde[14] = {
    Title = "Un sauvetage royal",
    Id = 4003,
    Level = 59,
    Attain = 48,
    Aim = "Tuer l'Empereur Thaurissan et libérer la Princesse Moira Barbe-de-bronze de son sort maléfique.",
    Location = "Thrall (Orgrimmar " .. yellow .. "31,37" .. white .. ")",
    Note =
        "Après avoir parlé avec Kharan Marteau-de-Furie et Thrall, vous obtenez cette quête.\nVous trouvez l'Empereur Dagran Thaurissan à " ..
        yellow ..
        "[21]" ..
        white ..
        ". La princesse soigne Dagran, mais vous ne devez pas la tuer pour compléter la quête ! Essayez d’interrompre ses sorts de guérison. (Récompenses pour La Princesse Sauvée ?)",
    Prequest = "Commandant Gor'shak -> Que se passe-t-il ? (x2) -> Les Royaumes de l'Est",
    Folgequest = "La Princesse Sauvée ?",
    Rewards = {
        Text = "Récompense : Choisissez-en une",
        { id = 12544 }, --Thrall's Resolve Ring
        { id = 12545 }, --Eye of Orgrimmar Ring
    }
}
for i = 15, 23 do
    kQuestInstanceData.BlackrockDepths.Horde[i] = kQuestInstanceData.BlackrockDepths.Alliance[i]
end

--------------- Blackwing Lair ---------------
kQuestInstanceData.BlackwingLair = {
    Story = {
        ["Page1"] =
        "Le Repaire de l’Aile noire se trouve au sommet de la Flèche de Blackrock. C’est là, dans les recoins sombres du sommet de la montagne, que Nefarian a commencé à déployer les dernières étapes de son plan pour détruire Ragnaros une fois pour toutes et mener son armée à une suprématie incontestée sur toutes les races d’Azeroth.",
        ["Page2"] =
        "La puissante forteresse creusée dans les entrailles enflammées du Mont Blackrock a été conçue par le maître nain-maçon, Franclorn Forgewright. Destinée à être le symbole de la puissance du Fer noir, la forteresse a été détenue par les sinistres nains pendant des siècles. Cependant, Nefarian - le fils rusé du dragon, Deathwing - avait d'autres projets pour la grande forteresse. Lui et ses serviteurs draconiques prirent le contrôle de la partie supérieure de la Flèche et firent la guerre aux possessions des nains dans les profondeurs volcaniques de la montagne, qui servent de siège du pouvoir à Ragnaros, le Seigneur du Feu. Ragnaros a découvert le secret pour créer la vie à partir de la pierre et prévoit de construire une armée de golems implacables pour l'aider à conquérir l'ensemble du Mont Blackrock.",
        ["Page3"] =
        "Nefarian a juré de terrasser Ragnaros. À cette fin, il a récemment commencé à renforcer ses forces, tout comme son père Deathwing avait tenté de le faire dans des âges passés. Cependant, là où Deathwing a échoué, il semble maintenant que le rusé Nefarian pourrait réussir. La tentative folle de Nefarian pour dominer a même attiré la colère du Vol Rouge, qui a toujours été le plus grand ennemi du Vol Noir. Bien que les intentions de Nefarian soient connues, les méthodes qu'il utilise pour les atteindre restent un mystère. On croit cependant que Nefarian a expérimenté avec le sang de tous les différents Voles de Dragons pour produire des guerriers implacables.\n\nLe sanctum de Nefarian, Repaire de l'Aile noire, se trouve au sommet de la Flèche de Blackrock. C'est là, dans les recoins sombres du sommet de la montagne, que Nefarian a commencé à dérouler les étapes finales de son plan pour détruire Ragnaros une fois pour toutes et mener son armée à une suprématie incontestée sur toutes les races d'Azeroth.",
        ["MaxPages"] = "3",
    },
    Caption = {
        "Repaire de l'Aile noire",
        "Repaire de l'Aile Noire (Partie 1 de l'histoire)",
        "Repaire de l'Aile Noire (Partie 2 de l'histoire)",
    },
    Alliance = {},
    Horde = {}
}
kQuestInstanceData.BlackwingLair.Alliance[1] = {
    Title = "La corruption de Nefarius",
    Id = 8730,
    Level = 60,
    Attain = 60,
    Aim =
    "Tuez Nefarian pour récupérer le Fragment de sceptre rouge. Rapportez le Fragment de sceptre rouge à Anachronos aux Grottes du temps en Tanaris. Vous avez 5 heures pour accomplir cette tâche.",
    Location = "Vaelastrasz le Corrompu (Repaire de l'Aile Noire " .. yellow .. "[2]" .. white .. ")",
    Note = "Une seule personne peut ramasser l'Éclat. Anachronos (Tanaris - Cavernes du Temps " ..
        yellow .. "65,49" .. white .. ")",
    Prequest = "La Charge des Vols de Dragons",
    Folgequest = "La Puissance de Kalimdor (vous devez également compléter les chaînes de quêtes verte et bleue)",
    Rewards = {
        Text = "Récompense : Choisissez-en une",
        { id = 21530 }, --Onyx Embedded Leggings Legs, Mail
        { id = 21529 }, --Amulet of Shadow Shielding Neck
    }
}
kQuestInstanceData.BlackwingLair.Alliance[2] = {
    Title = "Le seigneur de Rochenoire",
    Id = 7781,
    Level = 60,
    Attain = 60,
    Aim = "Apportez la Tête de Nefarian au roi Varian Wrynn à Hurlevent.",
    Location = "Tête de Nefarian (butin de Nefarian " .. yellow .. "[9]" .. white .. ")",
    Note = "Le Haut-seigneur Bolvar Fordragon se trouve à (Hurlevent - Donjon de Hurlevent " ..
        yellow ..
        "78,20" ..
        white ..
        "). Le suivi vous envoie vers le maréchal de camp Afrasiabi (Hurlevent - Vallée des Héros " ..
        yellow .. "67,72" .. white .. ") pour la récompense.",
    Folgequest = "Le Seigneur de Blackrock",
    Rewards = {
        Text = "Récompense : Choisissez-en une",
        { id = 19383 }, --Master Dragonslayer's Medallion Neck
        { id = 19366 }, --Master Dragonslayer's Orb Held In Off-hand
        { id = 19384 }, --Master Dragonslayer's Ring Ring
    }
}
kQuestInstanceData.BlackwingLair.Alliance[3] = {
    Title = "Il ne peut y en avoir qu'un",
    Id = 8288,
    Level = 60,
    Attain = 60,
    Aim = "Rapportez la Tête du seigneur des couvées Lanistaire à Baristolth des Sables changeants, au Fort cénarien en Silithus.",
    Location = "Tête du Seigneurlash Broodlord (obtenue sur Broodlord Lashlayer " .. yellow .. "[3]" .. white .. ")",
    Note = "Une seule personne peut ramasser la tête.",
    Prequest = "Ce que Demain Apportera",
    Folgequest = "Le Chemin des Justes",
}
kQuestInstanceData.BlackwingLair.Alliance[4] = {
    Title = "Le seul remède",
    Id = 8620,
    Level = 60,
    Attain = 60,
    Aim =
    "Retrouver les 8 chapitres perdus du « Draconique pour les nuls » et les combiner avec la Reliure magique, puis ramener l'exemplaire réparé du « Draconique pour les nuls, volume II » à Narain Divinambolesque, en Tanaris.",
    Location = "Narain Soothfancy (Tanaris " .. yellow .. "65,18" .. white .. ")",
    Note = "Les chapitres peuvent être pillés par plusieurs personnes. Le draconique pour les nuls (pillé sur une table " ..
        green .. "[2']" .. white .. ")",
    Prequest = "Leurre !",
    Folgequest =
    "Les Bonnes et Mauvaises Nouvelles (Vous devez avoir complété les chaînes de quêtes Stewvul, Ex-B.F.F. et Ne Me Demandez Jamais Mes Affaires)",
    Rewards = {
        Text = "Récompense :",
        { id = 21517 }, --Gnomish Turban of Psychic Might Head, Cloth
    }
}
kQuestInstanceData.BlackwingLair.Alliance[5] = {
    Servers = { AtlasCFM.Server.TURTLE1 },
    Title = "La Clé de Karazhan IX",
    Id = 40828,
    Level = 60,
    Attain = 58,
    Aim =
    "Trouvez 'Traité sur les Serrures et Clés Magiques' et ramenez-le à Vandol. Il est raconté qu'il est conservé à la Tanière de l'Aile Noire.",
    Location = "Dolvan Bracewind (Marécage d’Âprefange - Creux de l’Ouest " .. yellow .. "71,73" .. white .. ")",
    Note =
        "Préquête - Seigneur Ebonlocke (Salles Inférieures de Karazhan). Le livre 'Traité sur les Serrures et Clés Magiques' se trouve dans la salle du dernier boss " ..
        yellow .. "[9]" .. white .. ", à côté du trône. Récompense de la quête suivante.",
    Prequest = "La Clé de Karazhan VIII (DMW)",
    Folgequest = "La Clé de Karazhan X",
    Rewards = {
        Text = "Récompense :",
        { id = 61234 }, --Upper Karazhan Tower Key Key
    }
}
kQuestInstanceData.BlackwingLair.Alliance[6] = {
    Servers = { AtlasCFM.Server.TURTLE1 },
    Title = "Faux de la Déesse",
    Id = 41067,
    Level = 60,
    Attain = 58,
    Aim = "Récupérez une copie de 'Vorgendor : Mythes de la Dimension Sanglante' auprès de Seigneur Victor Nefarius.",
    Location = "Archidruide Dreamwind (Hyjal - Nordanaar " ..
        yellow .. "84.8,29.3" .. white .. " , dernier étage du grand arbre)",
    Note = "Nefarian " ..
        yellow ..
        "[9]" ..
        white ..
        " laisse tomber 'Copie brûlée de Vorgendor'. La suite de la quête commence avec l'objet légendaire rare 'La Faux d'Elune' du boss Seigneur Blackwald II dans " ..
        yellow .. "[Karazhan]" .. white .. ".",
    Prequest = "Faux de la Déesse",
    Folgequest = "Faux de la Déesse " .. yellow .. "[Karazhan Supérieure]" .. white .. " ", -- 41087
}
kQuestInstanceData.BlackwingLair.Horde[1] = kQuestInstanceData.BlackwingLair.Alliance[1]
kQuestInstanceData.BlackwingLair.Horde[2] = {
    Title = "Le seigneur de Rochenoire",
    Id = 7783,
    Level = 60,
    Attain = 60,
    Aim = "Apportez la Tête de Nefarian à Garrosh à Orgrimmar.",
    Location = "Tête de Nefarian (butin de Nefarian " .. yellow .. "[9]" .. white .. ")",
    Note = "Le suivi vous envoie vers le Haut Seigneur Saurcroc (Orgrimmar - Vallée de la Force " ..
        yellow .. "51,76" .. white .. ") pour la récompense.",
    Folgequest = "Le Seigneur de Blackrock",
    Rewards = kQuestInstanceData.BlackwingLair.Alliance[2].Rewards
}
for i = 3, 6 do
    kQuestInstanceData.BlackwingLair.Horde[i] = kQuestInstanceData.BlackwingLair.Alliance[i]
end

--------------- Blackfathom Deeps ---------------
kQuestInstanceData.BlackfathomDeeps = {
    Story =
    "Situé le long de la plage Zoram d’Orneval, Profondeurs de Brassenoire fut autrefois un temple glorieux dédié à la déesse lunaire des elfes de la nuit, Elune. Cependant, la grande Séparation brisa le temple – le plongeant sous les vagues de la Mer Voilée. Là, il resta intact – jusqu’à ce que, attiré par son pouvoir ancien – le naga et le satyre émergent pour sonder ses secrets. Les légendes racontent que la bête ancienne, Aku’mai, ait pris résidence dans les ruines du temple. Aku’mai, un animal de compagnie favori des Anciens Dieux primordiaux, s’en prend à la région depuis. Attiré par la présence d’Aku’mai, le culte connu sous le nom de Marteau du Crépuscule est également venu se délecter de la présence maléfique des Anciens Dieux.",
    Caption = "Profondeurs de Brassenoire",
    Alliance = {},
    Horde = {}
}
kQuestInstanceData.BlackfathomDeeps.Alliance[1] = {
    Title = "La connaissance des profondeurs",
    Id = 971,
    Level = 23,
    Attain = 10,
    Aim = "Apportez le Manuscrit de Lorgalis à l'Apprentie sentinelle Issara, au Camp de Brassenoire.",
    Location = "Gerrig Bonegrip (Forge - La Caverne Abandonnée " .. yellow .. "50,5" .. white .. ")",
    Note = "Vous pouvez trouver le manuscrit à " .. yellow .. "[2]" .. white .. " dans l’eau.",
    Rewards = {
        Text = "Récompense :",
        { id = 6743 }, --Sustaining Ring Ring
    }
}
kQuestInstanceData.BlackfathomDeeps.Alliance[2] = {
    Title = "Recherches sur la corruption",
    Id = 1275,
    Level = 24,
    Attain = 18,
    Aim = "Relwyn Sombrétoile, du Camp de Brassenoire, vous a demandé de récupérer 8 Troncs cérébraux corrompus.",
    Location = "Gershala Nightwhisper (Sombrivage - Auberdine " .. yellow .. "38,43" .. white .. ")",
    Note = "Vous l’obtenez sur Argos Nightwhisper à (Hurlevent - Le Parc " ..
        yellow .. "21,55" .. white .. ").  \n\nTous les Nagas avant et dans les Profondeurs de Brassenoire perdent les cerveaux.",
    Prequest = "La corruption à l’étranger",
    Rewards = {
        Text = "Récompense : Choisissez-en une",
        { id = 7003 }, --Beetle Clasps Wrist, Mail
        { id = 7004 }, --Prelacy Cape Back
    }
}
kQuestInstanceData.BlackfathomDeeps.Alliance[3] = {
    Title = "À la recherche de Thaelrid",
    Id = 1198,
    Level = 24,
    Attain = 18,
    Aim = "Partez à la recherche de l'Éclaireur Thaelrid, dans les Profondeurs de Brassenoire.",
    Location = "Observatrice de l’Aube Shaedlass (Darnassus - Terrasse des Artisans " .. yellow .. "55,24" .. white .. ")",
    Note = "Vous trouvez Argent Guard Thaelrid à " .. yellow .. "[4]" .. white .. ".",
    Folgequest = "Méchanceté Brassenoire",
}
kQuestInstanceData.BlackfathomDeeps.Alliance[4] = {
    Title = "L'infamie de Brassenoire",
    Id = 1200,
    Level = 27,
    Attain = 18,
    Aim = "Apportez la Tête du Seigneur du Crépuscule Kelris à Ashelan Bois-du-nord, au Camp de Brassenoire.",
    Location = "Garde argentée Thaelrid (Profondeurs de Brassenoire " .. yellow .. "[4]" .. white .. ")",
    Note = "Le Seigneur Kelris du Crépuscule est à " ..
        yellow ..
        "[8]" ..
        white ..
        ". Vous trouvez Dawnwatcher Selgorm à Darnassus - Terrasse des Artisans (" ..
        yellow ..
        "55,24" ..
        white .. ").  \n\nATTENTION ! Si vous allumez les flammes à côté de Seigneur Kelris, des ennemis apparaissent et vous attaquent.",
    Prequest = "À la recherche de Thaelrid",
    Rewards = {
        Text = "Récompense : Choisissez-en une",
        { id = 7001 }, --Gravestone Scepter Wand
        { id = 7002 }, --Arctic Buckler Shield
    }
}
kQuestInstanceData.BlackfathomDeeps.Alliance[5] = {
    Title = "Le crépuscule descend",
    Id = 1199,
    Level = 25,
    Attain = 20,
    Aim = "Apportez 10 Pendentifs du Crépuscule à la Sentinelle Aluwyn, au Camp de Brassenoire.",
    Location = "Garde d’argent Manados (Darnassus - Terrasse des artisans " .. yellow .. "55,23" .. white .. ")",
    Note = "Chaque monstre du Crépuscule peut lâcher les pendentifs.",
    Rewards = {
        Text = "Récompenses :",
        { id = 6998 }, --Nimbus Boots Feet, Cloth
        { id = 7000 }, --Heartwood Girdle Waist, Leather
    }
}
kQuestInstanceData.BlackfathomDeeps.Alliance[6] = {
    Title = "L'Orbe de Soran'ruk",
    Id = 1740,
    Level = 25,
    Attain = 20,
    Aim = "Trouvez 3 Fragments de Soran'ruk et 1 Grand fragment de Soran'ruk et rapportez-les à Doan Karhan, dans les Tarides.",
    Location = "Doan Karhan (Terres désolées " .. yellow .. "49,57" .. white .. ")",
    Note = red ..
        "Sorcier uniquement" ..
        white ..
        ": Vous obtenez les 3 fragments de Soran'ruk auprès des acolytes du Crépuscule dans " ..
        yellow ..
        "[Profondeurs de Brassenoire]" ..
        white ..
        ".\nVous obtenez le grand fragment de Soran'ruk dans " ..
        yellow .. "[Donjon d’Ombrefange]" .. white .. " auprès des Ombrelances Amesombres.",
    Rewards = {
        Text = "Récompense : Choisissez-en une",
        { id = 6898 },  --Orb of Soran'ruk Held In Off-hand
        { id = 15109 }, --Staff of Soran'ruk Staff
    }
}
kQuestInstanceData.BlackfathomDeeps.Alliance[7] = {
    Servers = { AtlasCFM.Server.TURTLE1 },
    Title = "Les Ruines du Sanctuaire de la Lune",
    Id = 41812,
    Level = 26,
    Attain = 18,
    Aim =
    "Parcourez les profondeurs des Profondeurs de Brassenoire et récupérez une 'Graine de Floraison' dans les Ruines du Sanctuaire de la Lune. Une fois acquise, retournez auprès d'Aelennia Florétoile à l'est de la Plage de Zoram en Orneval.",
    Location = "Aelennia Florétoile (Orneval " .. yellow .. "17,26" .. white .. ")",
    Note = "'Graine de Floraison' se trouvent sous l'arbre à côté de " .. yellow .. "[4]",
    Rewards = {
        Text = "Récompense :",
        { id = 41919 }, --Starbloom Ring
    }
}
kQuestInstanceData.BlackfathomDeeps.Horde[1] = {
    Title = "L'essence d'Aku'Mai",
    Id = 6563,
    Level = 22,
    Attain = 17,
    Aim = "Apportez 20 Saphirs d'Aku'Mai à Je'neu Sancrea, en Orneval.",
    Location = "Je'neu Sancrea (Orneval - Avant-poste de Zoram'gar " .. yellow .. "11,33" .. white .. ")",
    Note = "Vous obtenez la préquête Problèmes dans les Profondeurs auprès de Tsunaman (Monts du Pic de Pierre - Retraite du Rocher du Soleil " ..
        yellow .. "47,64" .. white .. "). Les cristaux peuvent être trouvés dans les tunnels avant l'instance.",
    Prequest = "Problèmes dans les Profondeurs",
    Folgequest = "Parmi les Ruines",
}
kQuestInstanceData.BlackfathomDeeps.Horde[2] = {
    Title = "Allégeance aux Dieux très anciens",
    Id = 6564,
    Level = 26,
    Attain = 17,
    Aim =
    "Apportez la Note humide à Je'neu Sancrea en Orneval.",
    Location = "Note Humide (butin - voir note)",
    Note =
        "Vous obtenez la Note Humide auprès de la Prêtresse de la Marée de Brassenoire (taux de butin de 5%). Puis apportez-la à Je'neu Sancrea (Orneval - Avant-poste de Zoram'gar " ..
        yellow .. "11,33" .. white .. "). Lorgus Jett se trouve à " .. yellow .. "[6]" .. white .. ".",
    Prequest = "Allégeance aux Anciens Dieux",
    Rewards = {
        Text = "Récompense : Choisissez-en une",
        { id = 17694 }, --Band of the Fist Ring
        { id = 17695 }, --Chestnut Mantle Shoulder, Cloth
    }
}
kQuestInstanceData.BlackfathomDeeps.Horde[3] = {
    Title = "Parmi les ruines",
    Id = 6921,
    Level = 27,
    Attain = 21,
    Aim = "Apportez le Noyau de la Brasse à Je'neu Sancrea, à l'Avant-poste de Zoram'gar, en Orneval.",
    Location = "Je'neu Sancrea (Orneval - Avant-poste de Zoram'gar " .. yellow .. "11,33" .. white .. ")",
    Note = "Vous trouvez le Noyau des Profondeurs à " ..
        yellow ..
        "[7]" ..
        white ..
        " dans l'eau. Quand vous obtenez le noyau, le Baron Aquanis apparaît et vous attaque. Il laisse tomber un objet de quête que vous devez rapporter à Je'neu Sancrea.",
}
kQuestInstanceData.BlackfathomDeeps.Horde[4] = {
    Title = "L'infamie de Brassenoire",
    Id = 6561,
    Level = 27,
    Attain = 18,
    Aim = "Apportez la tête du Seigneur du Crépuscule Kelris à Bashana Totem-runique, aux Pitons-du-Tonnerre.",
    Location = "Garde d'Argent Thaelrid (Profondeurs de Brassenoire " .. yellow .. "[4]" .. white .. ")",
    Note = "Le Seigneur Kelris du Crépuscule est à " ..
        yellow ..
        "[8]" ..
        white ..
        ". Vous trouvez Bashana Totem-Rune à Orgrimmar - L'Élévation des Anciens (" ..
        yellow ..
        "70,33" ..
        white .. ").  \n\nATTENTION ! Si vous allumez les flammes à côté de Seigneur Kelris, des ennemis apparaissent et vous attaquent.",
    Rewards = kQuestInstanceData.BlackfathomDeeps.Alliance[4].Rewards
}
kQuestInstanceData.BlackfathomDeeps.Horde[5] = {
    Title = "L'Orbe de Soran'ruk",
    Id = 1740,
    Level = 25,
    Attain = 20,
    Aim = "Trouvez 3 Fragments de Soran'ruk et 1 Grand fragment de Soran'ruk et rapportez-les à Doan Karhan, dans les Tarides.",
    Location = "Doan Karhan (Terres désolées " .. yellow .. "49,57" .. white .. ")",
    Note = red ..
        "Sorcier uniquement" ..
        white ..
        ": Vous obtenez les 3 fragments de Soran'ruk auprès des acolytes du Crépuscule dans " ..
        yellow ..
        "[Profondeurs de Brassenoire]" ..
        white ..
        ".\nVous obtenez le grand fragment de Soran'ruk dans " ..
        yellow .. "[Donjon d’Ombrefange]" .. white .. " auprès des Ombrelances Amesombres.",
    Rewards = {
        Text = "Récompense : Choisissez-en une",
        { id = 6898 },  --Orb of Soran'ruk Held In Off-hand
        { id = 15109 }, --Staff of Soran'ruk Staff
    }
}
kQuestInstanceData.BlackfathomDeeps.Horde[6] = {
    Title = "Baron Aquanis",
    Id = 6922,
    Level = 30,
    Attain = 21,
    Aim = "Apportez le Globe d'eau étrange à Je'neu Sancrea, dans les Profondeurs de Brassenoire.",
    Location = "Globe d'Eau Étrange (Profondeurs de Brassenoire " .. yellow .. "[7]" .. white .. ")",
    Note = "En utilisant la Pierre des Profondeurs " ..
        yellow ..
        "[7]" .. white .. " pour la quête #3 invoque le Baron Aquanis. Il laisse tomber le Globe d'Eau Étrange qui lance la quête.",
    Rewards = {
        Text = "Récompense : Choisissez-en une",
        { id = 16886 }, --Outlaw Sabre One-Hand, Sword
        { id = 16887 }, --Witch's Finger Held In Off-hand
    }
}
kQuestInstanceData.BlackfathomDeeps.Horde[7] = kQuestInstanceData.BlackfathomDeeps.Alliance[7]

--------------- Lower Blackrock Spire ---------------
kQuestInstanceData.BlackrockSpireLower = {
    Story =
    "La puissante forteresse taillée dans les entrailles enflammées de Mont Rochenoire a été conçue par le maître maçon nain, Franclorn Forgewright. Destinée à être le symbole du pouvoir des Sombrefer, la forteresse fut tenue par les nains sinistres pendant des siècles. Cependant, Nefarian - le fils rusé du dragon, Aile de mort - avait d'autres projets pour la grande forteresse. Lui et ses minions draconiques prirent le contrôle de la Flèche supérieure et déclarèrent la guerre aux possessions des nains dans les profondeurs volcaniques de la montagne. Réalisant que les nains étaient dirigés par le puissant elemental de feu, Ragnaros, Nefarian jura d'écraser ses ennemis et de revendiquer la totalité de Mont Rochenoire pour lui-même.",
    Caption = "Pic de Blackrock inférieur",
    Alliance = {},
    Horde = {}
}
kQuestInstanceData.BlackrockSpireLower.Alliance[1] = {
    Title = "Les dernières tablettes",
    Id = 4788,
    Level = 58,
    Attain = 40,
    Aim = "Apportez la Cinquième et la Sixième tablette Mosh'aru au Prospecteur Botte-de-fer, en Tanaris.",
    Location = "Prospecteur Ironboot (Tanaris - Port de Vsteamwheedle " .. yellow .. "66,23" .. white .. ")",
    Note = "Vous trouvez les tablettes près de " ..
        yellow ..
        "[7]" ..
        white ..
        " et " ..
        yellow ..
        "[9]" .. white .. ".\nLes récompenses appartiennent à 'Affrontez Yeh'kinya'. Vous trouverez Yeh'kinya près du Prospecteur Ironboot.",
    Prequest = "Les Tablettes Perdues de Mosh'aru",
    Folgequest = "Affrontez Yeh'kinya",
    Rewards = {
        Text = "Récompense : Choisissez-en une",
        { id = 20218 }, --Faded Hakkari Cloak Back
        { id = 20219 }, --Tattered Hakkari Cape Back
    }
}
kQuestInstanceData.BlackrockSpireLower.Alliance[2] = {
    Title = "Les animaux exotiques de Kibler",
    Id = 4729,
    Level = 59,
    Attain = 55,
    Aim =
    "Allez au Pic Rochenoire et trouvez de Jeunes worgs haches-sanglantes. Utilisez la cage pour transporter ces petites bêtes féroces. Rapportez un Jeune worg en cage à Kibler.",
    Location = "Kibler (Steppes Ardentes - Crêt de la Flamme " .. yellow .. "65,22" .. white .. ")",
    Note = "Vous trouvez le chiot Worg à " .. yellow .. "[17]" .. white .. ".",
    Rewards = {
        Text = "Récompense :",
        { id = 12264 }, --Worg Carrier Pet
    }
}
kQuestInstanceData.BlackrockSpireLower.Alliance[3] = {
    Title = "Mauvais",
    Id = 4862,
    Level = 59,
    Attain = 55,
    Aim = "Aller au Pic Rochenoire et ramasser 15 Œufs d'araignée du pic pour Kibler.\n\nCes œufs peuvent être trouvés à proximité des araignées.",
    Location = "Kibler (Steppes Ardentes - Crêt de la Flamme " .. yellow .. "65,22" .. white .. ")",
    Note = "Vous trouvez les œufs d'araignées près de " .. yellow .. "[13]" .. white .. ".",
    Rewards = {
        Text = "Récompense :",
        { id = 12529 }, --Smolderweb Carrier Pet
    }
}
kQuestInstanceData.BlackrockSpireLower.Alliance[4] = {
    Title = "Le lait matriarcal",
    Id = 4866,
    Level = 60,
    Attain = 55,
    Aim =
    "Vous trouverez la Matriarche Couveuse au cœur du pic Rochenoire. Attaquez-la et poussez-la à vous empoisonner. Vous devrez sans doute la tuer. Une fois empoisonné, trouvez John le Loqueteux afin qu'il puisse prélever un échantillon.",
    Location = "John le Dépenaillé (Steppes Ardentes - Crêt de la Flamme " .. yellow .. "65,23" .. white .. ")",
    Note = "Mère Smolderweb est à " ..
        yellow ..
        "[13]" ..
        white .. ".\nL'effet de poison ralentit également les joueurs à proximité. S'il est retiré ou dissipé, vous échouez la quête.",
    Rewards = {
        Text = "Récompense :",
        { id = 15873 }, --Ragged John's Neverending Cup Trinket
    }
}
kQuestInstanceData.BlackrockSpireLower.Alliance[5] = {
    Title = "Abattez-la",
    Id = 4701,
    Level = 59,
    Attain = 55,
    Aim =
    "Allez au Pic Rochenoire et anéantissez la source de la menace. Quand vous avez quitté Helendis, il a crié un nom : Halycon. C'est ce que disent les orcs en parlant des worgs.",
    Location = "Helendis Riverhorn (Steppes Ardentes - Veille de Morgan " .. yellow .. "5,47" .. white .. ")",
    Note = "Vous trouvez Halycon à " .. yellow .. "[17]" .. white .. ".",
    Rewards = {
        Text = "Récompense : Choisissez-en une",
        { id = 15824 }, --Astoria Robes Chest, Cloth
        { id = 15825 }, --Traphook Jerkin Chest, Leather
        { id = 15827 }, --Jadescale Breastplate Chest, Mail
    }
}
kQuestInstanceData.BlackrockSpireLower.Alliance[6] = {
    Title = "Urok Hurleruine",
    Id = 4867,
    Level = 60,
    Attain = 55,
    Aim = "Lire le Parchemin de Warosh. Apporter le Mojo de Warosh à Warosh.",
    Location = "Warosh (Flèche de Rochenoire " .. yellow .. "[2]" .. white .. ")",
    Note = "Pour obtenir le Mojo de Warosh, il faut invoquer et tuer Urok Doomhowl " ..
        yellow ..
        "[15]" ..
        white ..
        ". Pour son Évocation, il vous faut une Lance et la Tête du Haut Seigneur Omokk " ..
        yellow .. "[5]" .. white .. ". La Lance est à " .. yellow .. "[3]" ..
        white ..
        ". Pendant l’Évocation, quelques vagues d’ogres apparaissent avant qu’Urok Doomhowl ne vous attaque. Vous pouvez utiliser la Lance pendant le combat pour blesser les ogres.",
    Rewards = {
        Text = "Récompense :",
        { id = 15867 }, --Prismcharm Trinket
    }
}
kQuestInstanceData.BlackrockSpireLower.Alliance[7] = {
    Title = "Affaires de Bijou",
    Id = 5001,
    Level = 59,
    Attain = 55,
    Aim = "Retrouvez les Affaires de Bijou et rapportez-les-lui. Bonne chance !",
    Location = "Bijou (Flèche Blackrock " .. yellow .. "[3]" .. white .. ")",
    Note = "Vous trouverez les affaires de Bijou en route vers Mother Smolderweb à " ..
        yellow ..
        "[13]" .. white .. ". \nMaxwell se trouve à (Steppes ardentes - Veille de Morgan " .. yellow .. "84,58" .. white .. ").",
    Folgequest = "Message à Maxwell",
}
kQuestInstanceData.BlackrockSpireLower.Alliance[8] = {
    Title = "Mission de Maxwell",
    Id = 5081,
    Level = 60,
    Attain = 55,
    Aim =
    "Se rendre au Pic Rochenoire et tuer le maître de guerre Voone, le généralissime Omokk, et le seigneur Wyrmthalak.",
    Location = "Maréchal Maxwell (Steppes Ardentes - Veille de Morgan " .. yellow .. "84,58" .. white .. ")",
    Note = "Vous trouvez le Maître de Guerre Voone à " .. yellow .. "[9]" .. white .. ", Haut-Seigneur Omokk à " .. yellow .. "[5]" ..
        white .. " et Suzerain Wyrmthalak à " .. yellow .. "[19]" .. white .. ".",
    Prequest = "Message à Maxwell",
    Rewards = {
        Text = "Récompense : Choisissez-en une",
        { id = 13958 }, --Wyrmthalak's Shackles Wrist, Cloth
        { id = 13959 }, --Omokk's Girth Restrainer Waist, Plate
        { id = 13961 }, --Halycon's Muzzle Shoulder, Leather
        { id = 13962 }, --Vosh'gajin's Strand Waist, Leather
        { id = 13963 }, --Voone's Vice Grips Hands, Mail
    }
}
kQuestInstanceData.BlackrockSpireLower.Alliance[9] = {
    Title = "Sceau d'ascension",
    Id = 4742,
    Level = 60,
    Attain = 57,
    Aim =
    "Trouver les trois gemmes de commandement : la Gemme de Brûleronce, la Gemme de Pierre-du-pic et la Gemme de Hache-sanglante. Rapportez-les, ainsi que le Sceau d'ascension non décoré, à Vaelan.\n\nLes généraux, comme vous l'a dit Vaelan, sont : le maître de guerre Voone de Brûleronce ; le généralissime Omokk des Pierres-du-pic ; et le seigneur Wyrmthalak de Hache-sanglante.",
    Location = "Vaelan (Flèche de Blackrock " .. yellow .. "[1]" .. white .. ")",
    Note = "Vous obtenez la Pierre Précieuse de Spirestone de la part du Haut Seigneur Omokk à " ..
        yellow ..
        "[5]" ..
        white ..
        ", la Pierre Précieuse de Smolderthorn de War Master Voone à " ..
        yellow .. "[9]" .. white .. " et la Pierre Précieuse de Hache de Sang du Seigneur Wyrmthalak à " .. yellow .. "[19]" ..
        white ..
        ". Le Sceau d’Ascension Sans Ornement peut tomber de presque tous les ennemis dans la Flèche inférieure de Blackrock. Vous obtenez la Clé de la Flèche Supérieure de Blackrock si vous terminez cette série de quêtes.",
    Folgequest = "Sceau d'ascension",
}
kQuestInstanceData.BlackrockSpireLower.Alliance[10] = {
    Title = "Ordres du général Drakkisath",
    Id = 5089,
    Level = 60,
    Attain = 55,
    Aim = "Remettez les Ordres du général Drakkisath au maréchal Maxwell dans les Steppes Ardentes.",
    Location = "Le Commandement du Général Drakkisath (tombe de Overlord Wyrmthalak " .. yellow .. "[19]" .. white .. ")",
    Note = "Le maréchal Maxwell se trouve dans les Steppes en Flammes - la Veillée de Morgan ; (" .. yellow .. "84,58" .. white .. ").",
    Folgequest = "La chute du général Drakkisath (" .. yellow .. "Pic de Blackrock supérieur" .. white .. ")", -- 5102
}
kQuestInstanceData.BlackrockSpireLower.Alliance[11] = {
    Title = "Le morceau gauche de l'amulette du seigneur Valthalak",
    Id = 8966,
    Level = 60,
    Attain = 58,
    Aim =
    "Utilisez le Brasero de signal pour invoquer l'esprit de Mor Sabot-gris, puis tuez-le. Ensuite, retournez voir Bodley à l'intérieur du mont Rochenoire avec le Morceau gauche de l'amulette du seigneur Valthalak et le Brasero de signal.",
    Location = "Bodley (Montagne Blackrock " .. yellow .. "[D] sur la carte d’entrée" .. white .. ")",
    Note =
        "Le révélateur de fantômes extra-dimensionnel est nécessaire pour voir Bodley. On l’obtient dans la quête « À la recherche d’Anthion ». \n\nMor Grayhoof est convoqué à " ..
        yellow .. "[9]" .. white .. ".",
    Prequest = "Composantes importantes",
    Folgequest = "Je vois l'île Alcaz dans votre avenir...",
}
kQuestInstanceData.BlackrockSpireLower.Alliance[12] = {
    Title = "Le morceau droit de l'amulette du seigneur Valthalak",
    Id = 8989,
    Level = 60,
    Attain = 58,
    Aim =
    "Utilisez le Brasero de signal pour invoquer l'esprit de Mor Sabot-gris, puis tuez-le. Ensuite, retournez voir Bodley, à l'intérieur du mont Rochenoire, avec l'Amulette du seigneur Valthalak reconstituée et le Brasero de signal.",
    Location = "Bodley (Montagne Blackrock " .. yellow .. "[D] sur la carte d’entrée" .. white .. ")",
    Note =
        "Le révélateur de fantômes extra-dimensionnel est nécessaire pour voir Bodley. On l’obtient dans la quête « À la recherche d’Anthion ». \n\nMor Grayhoof est convoqué à " ..
        yellow .. "[9]" .. white .. ".",
    Prequest = "Plus de composants importants",
    Folgequest = "Préparations finales (" .. yellow .. "Pic de Blackrock supérieur" .. white .. ")", -- 8994
}
kQuestInstanceData.BlackrockSpireLower.Alliance[13] = {
    Title = "Pierre du serpent de la chasseresse des ombres",
    Id = 5306,
    Level = 60,
    Attain = 50,
    Aim =
    "Aller jusqu'au Pic Rochenoire et abattre la Chasseresse des ombres Vosh'gajin. Récupérer la Pierre du serpent de Vosh'gajin et la rapporter à Kilram.",
    Location = "Kilram (Sources d'hiver - Vueperchée " .. yellow .. "61,37" .. white .. ")",
    Note = "Quête de forgeron. La Chasseuse de l'Ombre Vosh'gajin est à " .. yellow .. "[7]" .. white .. ".",
    Rewards = {
        Text = "Récompense :",
        { id = 12821 }, --Plans: Dawn's Edge Pattern
    }
}
kQuestInstanceData.BlackrockSpireLower.Alliance[14] = {
    Title = "Mort brûlante",
    Id = 5103,
    Level = 60,
    Attain = 60,
    Aim = "Quelqu'un dans ce monde doit bien savoir à quoi servent ces gantelets. Bonne chance !",
    Location = "Restes humains (Bas Blackrock Spire " .. yellow .. "[9]" .. white .. ")",
    Note = "Quête de forgeron. Assurez-vous de ramasser les Gantelets en Plaque non cuits près des Restes Humains à " ..
        yellow ..
        "[11]" ..
        white ..
        ". À remettre à Malyfous Marteau-Sombre (Sources d'hiver - Vueperchée " ..
        yellow .. "61,39" .. white .. "). Les récompenses indiquées sont pour la suite.",
    Folgequest = "Gantelets en Plaque enflammés",
    Rewards = {
        Text = "Récompense : Choisissez-en une",
        { id = 12699 }, --Plans: Fiery Plate Gauntlets Pattern
        { id = 12631 }, --Fiery Plate Gauntlets Hands, Plate
    }
}
kQuestInstanceData.BlackrockSpireLower.Alliance[15] = {
    Servers = { AtlasCFM.Server.TURTLE1 },
    Title = "Le Profanateur de Fer Noir",
    Id = 40762,
    Level = 60,
    Attain = 55,
    Aim =
        "J'ai besoin d'un Baril d'Arcanite Complexe pouvant supporter une chaleur extrême. Il se trouve profondément dans le Bas Blackrock Spire, près du Intendant " ..
        yellow .. "[16]" .. white .. " là.",
    Location = "Bixxle Visfusible (Tel'Abim " .. yellow .. "52,34" .. white .. ")",
    Note =
    "Cette quête requiert de collecter 4 objets.\n1) Condenseur de Magma (Profondeurs de Blackrock dans la Caisse du Condenseur de Magma)\n2) Baril d'Arcanite Complexe (Blackrock Spire dans le conteneur de Barils d'Arcanite Complexes)\n3) Fragment en fusion (Cœur du Magma depuis le Destructeur en fusion)\n4) Fusil en fer noir (fabriqué par les ingénieurs)\nCoeur enflammé(x3) trouvé dans le Cœur du Magma, et Barres de Thorium Enchanté(x10).",
    Prequest = "Secrets du Profanateur en fer noir",
    Rewards = {
        Text = "Récompense :",
        { id = 61068 }, --Dark Iron Desecrator Gun
    }
}
for i = 1, 4 do
    kQuestInstanceData.BlackrockSpireLower.Horde[i] = kQuestInstanceData.BlackrockSpireLower.Alliance[i]
end
kQuestInstanceData.BlackrockSpireLower.Horde[5] = {
    Title = "La maîtresse de meute",
    Id = 4724,
    Level = 59,
    Attain = 55,
    Aim = "Tuer Halycon, la maîtresse de la meute des worgs haches-sanglantes.",
    Location = "Galamav le Tireur d’Élite (Terres Ingrates - Kargath " .. yellow .. "5,47" .. white .. ")",
    Note = "Vous trouvez Halycon à " .. yellow .. "[17]" .. white .. ".",
    Rewards = kQuestInstanceData.BlackrockSpireLower.Alliance[5].Rewards
}
kQuestInstanceData.BlackrockSpireLower.Horde[6] = kQuestInstanceData.BlackrockSpireLower.Alliance[6]
kQuestInstanceData.BlackrockSpireLower.Horde[7] = {
    Title = "Agent Bijou",
    Id = 4981,
    Level = 59,
    Attain = 55,
    Aim = "Allez au Pic Rochenoire et découvrez ce qui est arrivé à Bijou.",
    Location = "Lexlort (Terres Ingrates - Kargath " .. yellow .. "5,47" .. white .. ")",
    Note = "Vous trouvez Bijou à " .. yellow .. "[8]" .. white .. ".",
    Folgequest = "Affaires de Bijou",
}
kQuestInstanceData.BlackrockSpireLower.Horde[8] = {
    Title = "Affaires de Bijou",
    Id = 4982,
    Level = 59,
    Attain = 55,
    Aim =
    "Trouvez les Affaires de Bijou et rapportez-les-lui. Elle vous a dit les avoir cachées dans le niveau inférieur de la ville.",
    Location = "Bijou (Flèche Blackrock " .. yellow .. "[3]" .. white .. ")",
    Note = "Vous trouverez les affaires de Bijou en route vers Mother Smolderweb à " ..
        yellow .. "[13]" .. white .. ".\nLes récompenses appartiennent au 'Rapport de Reconnaissance de Bijou'.",
    Prequest = "Opérative Bijou",
    Folgequest = "Rapport de Reconnaissance de Bijou",
    Rewards = {
        Text = "Récompense : Choisissez-en une",
        { id = 15858 }, --Freewind Gloves Hands, Cloth
        { id = 15859 }, --Seapost Girdle Waist, Mail
    }
}
kQuestInstanceData.BlackrockSpireLower.Horde[9] = kQuestInstanceData.BlackrockSpireLower.Alliance[9]
kQuestInstanceData.BlackrockSpireLower.Horde[10] = {
    Title = "Ordres du seigneur de guerre Sangredent",
    Id = 4903,
    Level = 60,
    Attain = 55,
    Aim =
    "Tuer le généralissime Omokk, le maître de guerre Voone et le seigneur Wyrmthalak. Récupérer les Importants documents Rochenoire. Retourner voir le chef de guerre Sangredent à Kargath une fois la mission accomplie.",
    Location = "Seigneur de guerre Goretooth (Terres ingrates - Kargath " .. yellow .. "65,22" .. white .. ")",
    Note = "Prérequête Onyxia.\nVous trouvez le Grand seigneur Omokk à " ..
        yellow ..
        "[5]" .. white .. ", le Maître de guerre Voone à " .. yellow .. "[9]" .. white .. " et Suzerain Wyrmthalak à " ..
        yellow .. "[19]" .. white .. ". Les documents de Blackrock pourraient apparaître à côté de l'un de ces 3 boss.",
    Folgequest = "La Sagesse d'Eitrigg -> Pour la Horde! (" .. yellow .. "Pic de Blackrock supérieur" .. white .. ")",
    Rewards = {
        Text = "Récompense : Choisissez-en une",
        { id = 13958 }, --Wyrmthalak's Shackles Wrist, Cloth
        { id = 13959 }, --Omokk's Girth Restrainer Waist, Plate
        { id = 13961 }, --Halycon's Muzzle Shoulder, Leather
        { id = 13962 }, --Vosh'gajin's Strand Waist, Leather
        { id = 13963 }, --Voone's Vice Grips Hands, Mail
    }
}
for i = 11, 15 do
    kQuestInstanceData.BlackrockSpireLower.Horde[i] = kQuestInstanceData.BlackrockSpireLower.Alliance[i]
end
kQuestInstanceData.BlackrockSpireLower.Horde[16] = {
    Servers = { AtlasCFM.Server.TURTLE1 },
    Title = "Rafles de trolls des forêts",
    Id = 40495,
    Level = 60,
    Attain = 48,
    Location = "Contremaître Ok'gog (Steppes Ardentes - Fort Karfang " .. yellow .. "95.1,22.8" .. white .. ")",
    Note = "Tuez le Maître de guerre Voone " ..
        yellow ..
        "[9]" ..
        white ..
        " dans le Pic de Blackrock inférieur et rapportez ses défenses au Contremaître Ok'gog à Fort Karfang dans les Steppes Ardentes.",
    Prequest = "La Tâche de Firegut",
    Rewards = {
        Text = "Récompense :",
        { id = 60715 }, --Taskmaster Whip Trinket
    }
}
kQuestInstanceData.BlackrockSpireLower.Horde[17] = {
    Servers = { AtlasCFM.Server.TURTLE1 },
    Title = "Raid des Ravageurs",
    Id = 40498,
    Level = 58,
    Attain = 50,
    Aim = "Tuez Gizrul le Ravageur " ..
        yellow .. "[17]" .. white .. " dans le Pic de Blackrock, puis rapportez à Ravageur Fargosh à Fort Karfang.",
    Location = "Ravageur Fargosh (Steppes Ardentes - Fort Karfang " .. yellow .. "93.6,23.2" .. white .. ")",
    Note = "Gizrul le Ravageur apparaît après que vous ayez tué le boss Halycon " .. yellow .. "[17]" .. white .. ".",
    Prequest = "Vengeance du Ravageur -> Nouvelle Monture du Ravageur",
    Rewards = {
        Text = "Récompense : Choisissez-en une",
        { id = 60717 }, --Worg Rider Sash Waist, Leather
        { id = 60718 }, --Sootwalker Sandals Feet, Cloth
        { id = 60719 }, --Axe of Fargosh Main Hand, Axe
    }
}
kQuestInstanceData.BlackrockSpireLower.Horde[18] = {
    Servers = { AtlasCFM.Server.TURTLE1 },
    Title = "La Fissure Finale",
    Id = 40509,
    Level = 59,
    Attain = 50,
    Location = "Karfang (Steppes Ardentes - Fort Karfang " .. yellow .. "95.1,22.8" .. white .. ")",
    Note = "Tuez le Maître de l'intendance Zigris " ..
        yellow .. "[16]" .. white .. " au cœur du Pic de Blackrock pour Karfang à Fort Karfang dans les Steppes Ardentes.",
    Prequest = "Protéger le Sang Frais -> Rapportez à Molk -> Détruisez Toutes les Traces... -> Ne Prenez Aucun Risque",
    Rewards = {
        Text = "Récompense :",
        { id = 60739 }, --Tarnished Lancelot Ring Ring
    }
}

--------------- Upper Blackrock Spire ---------------
kQuestInstanceData.BlackrockSpireUpper = {
    Story =
    "La puissante forteresse taillée dans les entrailles enflammées de Mont Rochenoire a été conçue par le maître maçon nain, Franclorn Forgewright. Destinée à être le symbole du pouvoir des Sombrefer, la forteresse fut tenue par les nains sinistres pendant des siècles. Cependant, Nefarian - le fils rusé du dragon, Aile de mort - avait d'autres projets pour la grande forteresse. Lui et ses minions draconiques prirent le contrôle de la Flèche supérieure et déclarèrent la guerre aux possessions des nains dans les profondeurs volcaniques de la montagne. Réalisant que les nains étaient dirigés par le puissant elemental de feu, Ragnaros, Nefarian jura d'écraser ses ennemis et de revendiquer la totalité de Mont Rochenoire pour lui-même.",
    Caption = "Pic de Blackrock supérieur",
    Alliance = {},
    Horde = {}
}
kQuestInstanceData.BlackrockSpireUpper.Alliance[1] = {
    Title = "Le Protectorat de la matrone",
    Id = 5160,
    Level = 60,
    Attain = 57,
    Aim = "Aller jusqu'au Berceau-de-l'Hiver et trouver Haleh. Lui donner l'Ecaille d'Awbee.",
    Location = "Awbee (Pic de Blackrock " .. yellow .. "[7]" .. white .. ")",
    Note = "Vous trouvez Awbee dans la pièce après l'Arène à " ..
        yellow ..
        "[7]" ..
        white ..
        ". Elle se tient sur une avancée.\nHaleh se trouve à Source-du-vent (" ..
        yellow .. "54,51" .. white .. "). Utilisez le portail-signe à la fin de la grotte pour atteindre sa position.",
    Folgequest = "La Colère du Vol Bleu",
}
kQuestInstanceData.BlackrockSpireUpper.Alliance[2] = {
    Title = "Finkle Einhorn, à votre service !",
    Id = 5047,
    Level = 60,
    Attain = 55,
    Aim = "Parler à Malyfous Sombremartel à Long-Guet.",
    Location = "Finkle Einhorn (Pic de Blackrock " .. yellow .. "[8]" .. white .. ")",
    Note = "Finkle Einhorn apparaît après avoir dépecé La Bête. Vous trouverez Malyfous à (Source-du-vent - Long-Guet " ..
        yellow .. "61,38" .. white .. ").",
    Folgequest =
    "Leggings d’Arcana, Bonnet du Savant Écarlate, Cuirasse de Soif de Sang et Épaulières du Porteur de Lumière",
}
kQuestInstanceData.BlackrockSpireUpper.Alliance[3] = {
    Title = "Un oeuf congelé",
    Id = 4734,
    Level = 60,
    Attain = 57,
    Aim = "Utiliser le Prototype d'Œufilloscope sur un œuf dans la Colonie au Pic Rochenoire.",
    Location = "Tinkee Steamboil (Steppes en feu - Crête de la flamme " .. yellow .. "65,24" .. white .. ")",
    Note = "Vous trouvez les œufs dans la chambre du Père Flamme à " .. yellow .. "[2]" .. white .. ".",
    Prequest = "Essence Couveuse - > Tinkee Steamboil",
    Folgequest = "Collecte d’œufs -> Leonid Barthalomew -> Le Gambit de l’Aube (" .. yellow .. "Scholomance" .. white .. ")",
}
kQuestInstanceData.BlackrockSpireUpper.Alliance[4] = {
    Title = "Oeil du Prophète ardent",
    Id = 6821,
    Level = 60,
    Attain = 56,
    Aim = "Apportez l'Oeil du Prophète ardent au duc Hydraxis, en Azshara.",
    Location = "Duc Hydraxis (Azshara " .. yellow .. "79,73" .. white .. ")",
    Note = "Vous pouvez trouver Pyroguard Emberseer à " .. yellow .. "[1]" .. white .. ".",
    Prequest = "Eau empoisonnée, Stormers et Rumblers",
    Folgequest = "Le Noyau en fusion",
}
kQuestInstanceData.BlackrockSpireUpper.Alliance[5] = {
    Title = "La reddition du général Drakkisath",
    Id = 5102,
    Level = 60,
    Attain = 55,
    Aim = "Rendez-vous au Pic Rochenoire et tuez le général Drakkisath.",
    Location = "Maréchal Maxwell (Steppes Ardentes - Veille de Morgan " .. yellow .. "82,68" .. white .. ")",
    Note = "Vous trouvez le général Drakkisath à " .. yellow .. "[9]" .. white .. ".",
    Prequest = "Le commandement du général Drakkisath (" .. yellow .. "Pic de Blackrock inférieur" .. white .. ")",
    Rewards = {
        Text = "Récompense : Choisissez-en une",
        { id = 13966 }, --Mark of Tyranny Trinket
        { id = 13968 }, --Eye of the Beast Trinket
        { id = 13965 }, --Blackhand's Breadth Trinket
    }
}
kQuestInstanceData.BlackrockSpireUpper.Alliance[6] = {
    Title = "Fermoir de Frèteruine",
    Id = 4764,
    Level = 60,
    Attain = 57,
    Aim = "Apportez le Fermoir de Frèteruine à Mayara Luisaile, dans les Steppes Ardentes.",
    Location = "Mayara Brightwing (Steppes en Feu - La Veillée de Morgan " .. yellow .. "84,69" .. white .. ")",
    Note = "Vous obtenez la demande du comte Remington Ridgewell (Hurlevent-Tempête - Donjon de Hurlage-Vent " ..
        yellow .. "74,30" .. white .. "). \n\nLe Agrafe de Doomrigger est à " .. yellow .. "[3]" .. white .. " dans un coffre.",
    Prequest = "Mayara Brightwing",
    Folgequest = "Livraison à Ridgewell",
    Rewards = {
        Text = "Récompense : Choisissez-en une",
        { id = 15861 }, --Swiftfoot Treads Feet, Leather
        { id = 15860 }, --Blinkstrike Armguards Wrist, Plate
    }
}
kQuestInstanceData.BlackrockSpireUpper.Alliance[7] = {
    Title = "Amulette drakefeu",
    Id = 6502,
    Level = 60,
    Attain = 50,
    Aim =
    "Récupérer le Sang du Champion des dragons noirs sur le général Drakkisath. Il se trouve dans sa salle du trône, derrière les Halls d'Ascension, sur le Pic Rochenoire.",
    Location = "Haleh (Printemps d’hiver " .. yellow .. "54,51" .. white .. ")",
    Note = "Dernière partie de la chaîne de quêtes Onyxia pour l’Alliance. Vous trouvez le général Drakkisath à " ..
        yellow .. "[9]" .. white .. ".",
    Prequest = "L’Œil du Dragon",
    Rewards = {
        Text = "Récompense :",
        { id = 16309 }, --Drakefire Amulet Neck
    }
}
kQuestInstanceData.BlackrockSpireUpper.Alliance[8] = {
    Title = "Instructions de Main-noire",
    Id = 7761,
    Level = 60,
    Attain = 55,
    Aim = "Cet orc est stupide. Il semble que vous deviez trouver un moyen d'obtenir la Marque de Drakkisath pour accéder à l'Orbe de commandement.\n\nD'après la lettre, la Marque est gardée par le général Drakkisath. Vous devriez peut-être enquêter.",
    Location = "Commandement de Blackhand (chutes de Scarshield Quartermaster " ..
        yellow .. "[7] sur la carte d’entrée" .. white .. ")",
    Note =
        "Quête d’harmonisation avec le repaire Blackwing. Scarshield Quartermaster se trouve si vous tournez à droite avant le portail LBRS/UBRS. \n\nLe général Drakkisath est à " ..
        yellow .. "[9]" .. white .. ". La marque est derrière lui.",
}
kQuestInstanceData.BlackrockSpireUpper.Alliance[9] = {
    Title = "Derniers préparatifs",
    Id = 8994,
    Level = 60,
    Attain = 58,
    Aim =
    "Collectez 40 Brassards rochenoire et un Flacon de pouvoir suprême. Ensuite, retournez voir Bodley au mont Rochenoire.",
    Location = "Bodley (Montagne Blackrock " .. yellow .. "[D] sur la carte d’entrée" .. white .. ")",
    Note =
    "Le Révélateur de Fantômes Extra-Dimensionnel est nécessaire pour voir Bodley. On l’obtient via la quête « À la recherche d’Anthion ». Les Bracers Blackrock déposent des monstres avec Blackhand dans le nom. Flasque de Pouvoir Suprême est fabriqué par un Alchimiste.",
    Prequest = "La bonne pièce de l’amulette du Seigneur Valthalak (" .. yellow .. "Pic de Blackrock supérieur" .. white .. ")",
    Folgequest = "Mea Culpa, Seigneur Valthalak",
}
kQuestInstanceData.BlackrockSpireUpper.Alliance[10] = {
    Title = "Mea culpa, seigneur Valthalak",
    Id = 8995,
    Level = 60,
    Attain = 58,
    Aim =
    "Utilisez le Brasero de signal pour invoquer le seigneur Valthalak. Tuez-le, puis utilisez l'Amulette du seigneur Valthalak sur le corps. Ensuite, rendez l'amulette à l'Esprit du seigneur Valthalak.",
    Location = "Bodley (Montagne Blackrock " .. yellow .. "[D] sur la carte d’entrée" .. white .. ")",
    Note =
        "Le révélateur de fantômes extra-dimensionnel est nécessaire pour voir Bodley. Vous l’obtenez via la quête « À la recherche d’Anthion ». Seigneur Valthalak est invoqué à " ..
        yellow .. "[8]" .. white .. ". Les récompenses listées concernent le retour à Bodley.",
    Prequest = "Préparatifs finaux",
    Folgequest = "Retour à Bodley",
    Rewards = {
        Text = "Récompense : Choisissez-en une",
        { id = 22057 }, --Brazier of Invocation Item
        { id = 22344 }, --Brazier of Invocation: User's Manual Item
    }
}
kQuestInstanceData.BlackrockSpireUpper.Alliance[11] = {
    Title = "La forge démoniaque",
    Id = 5127,
    Level = 60,
    Attain = 55,
    Aim =
    "Se rendre au pic Rochenoire et trouver Goraluk Brisenclume. Le tuer puis utiliser la Pique tachée de sang sur son cadavre. Après avoir siphonné son âme, la pique sera devenue Tachée d'âme.\n\nTrouver aussi la Cuirasse couverte de runes inachevée.\n\nRapporter la Pique tachée d'âme et la Cuirasse couverte de runes inachevée à Lorax au Berceau-de-l'Hiver.",
    Location = "Lorax (Winterspring " .. yellow .. "64,74" .. white .. ")",
    Note = "Quête du forgeron. Goraluk Anvil Crack est à " .. yellow .. "[5]" .. white .. ".",
    Prequest = "Le Conte de Lorax",
    Rewards = {
        Text = "Récompense : 1, 2 et 3",
        { id = 12696 },              --Plans: Demon Forged Breastplate Pattern
        { id = 9224, quantity = 5 }, --Elixir of Demonslaying Potion
        { id = 12849 },              --Demon Kissed Sack Container
    }
}
kQuestInstanceData.BlackrockSpireUpper.Alliance[12] = {
    Servers = { AtlasCFM.Server.TURTLE1 },
    Title = "La Bination Supérieure I",
    Id = 41011,
    Level = 60,
    Attain = 55,
    Aim = "Rassemblez une charge de dragonkin auprès du dragonkin noir (Couronne de Flammes de Solakar) " ..
        yellow .. "[2]" .. white .. " dans la flèche Blackrock pour Parnabus à Gilneas.",
    Location = "Parnabus < Sorcier Errant > (Gilneas " ..
        yellow .. "[22.9,74.4]" .. white .. ", tout au sud de Cité de Gilnéas, à l’ouest de la rivière. à l’intérieur d’une maison isolée).",
    Note =
        "Je recommande vivement de prendre la demande « La Liaison de Xanthar » à Hanvar le Juste (Passage du Vent Mort dans la petite église à l’extérieur de Karazhan " ..
        yellow ..
        "[40.9,79.3]" ..
        white ..
        "). \nLa récompense pour la dernière quête de la chaîne de quêtes du Liaison Supérieure sera l’objet de quête « Le Lien Supérieur de Xanthar » pour la quête « Le Lien de Xanthar ».",
    Prequest = "La Liaison de Xanthar",
    Folgequest = "La Liaison Supérieure II - > La Reliure Supérieure III " ..
        yellow .. "[Hache-tripes Ouest]" .. white .. " -> Le Lien Supérieur IV",
    Rewards = {
        Text = "Récompense :",
        { id = 61696 }, --The Upper Binding of Xanthar Quest Item
    }
}
for i = 1, 4 do
    kQuestInstanceData.BlackrockSpireUpper.Horde[i] = kQuestInstanceData.BlackrockSpireUpper.Alliance[i]
end
kQuestInstanceData.BlackrockSpireUpper.Horde[5] = {
    Title = "La tablette de Sombrepierre",
    Id = 4768,
    Level = 60,
    Attain = 57,
    Aim = "Apportez la Tablette de Sombrepierre à l'ombremage Vivian Lagrave à Kargath.",
    Location = "Shadowmage Vivian Lagrave (Terres ingrates - Kargath " .. yellow .. "2,47" .. white .. ")",
    Note = "Vous obtenez la demande de l’Apothicaire Zinge dans Fossoyeuse - L’Apothécarium (" ..
        yellow .. "50,68" .. white .. "). \n\nLa Tablette de Darkstone est à " .. yellow .. "[3]" .. white .. " dans un coffre.",
    Prequest = "Vivian Lagrave et la Tablette de Darkstone",
    Rewards = {
        Text = "Récompense : Choisissez-en une",
        { id = 15861 }, --Swiftfoot Treads Feet, Leather
        { id = 15860 }, --Blinkstrike Armguards Wrist, Plate
    }
}
kQuestInstanceData.BlackrockSpireUpper.Horde[6] = {
    Title = "Pour la Horde !",
    Id = 4974,
    Level = 60,
    Attain = 55,
    Aim = "Aller au Pic Rochenoire et tuer le Chef de guerre, Rend Main-noire. Prendre sa tête et retourner à Orgrimmar.",
    Location = "Thrall (Orgrimmar " .. yellow .. "31,38" .. white .. ")",
    Note = "Quête d’harmonisation Onyxia. Vous trouvez le chef de guerre Déchirer Blackhand à " .. yellow .. "[6]" .. white .. ".",
    Prequest = "Commandement du Seigneur de guerre - > la Sagesse d’Eitrigg",
    Folgequest = "Ce que le vent porte",
    Rewards = {
        Text = "Récompense : Choisissez-en une",
        { id = 13966 }, --Mark of Tyranny Trinket
        { id = 13968 }, --Eye of the Beast Trinket
        { id = 13965 }, --Blackhand's Breadth Trinket
    }
}
kQuestInstanceData.BlackrockSpireUpper.Horde[7] = {
    Title = "Illusions d'Oculus",
    Id = 6569,
    Level = 60,
    Attain = 55,
    Aim =
    "Aller au Pic Rochenoire et collecter 20 Yeux de draconide noir. Retourner voir Myranda la Mégère quand la tâche sera terminée.",
    Location = "Myranda la Sorcière (Terres de la Peste de l’Ouest " .. yellow .. "50,77" .. white .. ")",
    Note = "Les dragonkines laissent tomber les yeux.",
    Prequest = "Pour la Horde ! -> Ce que porte le vent -> Le Testament de Rexxar",
    Folgequest = "Emberstrife",
}
kQuestInstanceData.BlackrockSpireUpper.Horde[8] = {
    Title = "Sang du Champion des dragons noirs",
    Id = 6602,
    Level = 60,
    Attain = 55,
    Aim = "Aller au Pic Rochenoire, et tuer le général Drakkisath. Récupérer son sang et l'apporter à Rokaro.",
    Location = "Rexxar (Desolace - Village des Proies de l’Ombre " .. yellow .. "25,71" .. white .. ")",
    Note = "Dernière partie de la demande d’Onyxia. Vous trouvez le général Drakkisath à " .. yellow .. "[9]" .. white .. ".",
    Prequest = "Emberstrife - > Ascension...",
    Rewards = {
        Text = "Récompense :",
        { id = 16309 }, --Drakefire Amulet Neck
    }
}
kQuestInstanceData.BlackrockSpireUpper.Horde[9] = kQuestInstanceData.BlackrockSpireUpper.Alliance[8]
kQuestInstanceData.BlackrockSpireUpper.Horde[10] = kQuestInstanceData.BlackrockSpireUpper.Alliance[9]
kQuestInstanceData.BlackrockSpireUpper.Horde[11] = kQuestInstanceData.BlackrockSpireUpper.Alliance[10]
kQuestInstanceData.BlackrockSpireUpper.Horde[12] = kQuestInstanceData.BlackrockSpireUpper.Alliance[11]
kQuestInstanceData.BlackrockSpireUpper.Horde[13] = kQuestInstanceData.BlackrockSpireUpper.Alliance[12]

--------------- Dire Maul (East) ---------------
kQuestInstanceData.DireMaulEast = {
    Story =
    "Construite il y a douze mille ans par une secte secrète de sorciers elfes de la nuit, l’ancienne cité d’Eldre’Thalas servait à protéger les secrets arcaniques les plus précieux de la reine Azshara. Bien qu’elle ait été ravagée par la Grande Séparation du monde, une grande partie de cette merveilleuse ville demeure l’imposante Hache-tripes. Les trois quartiers distincts des ruines ont été envahis par toutes sortes de créatures – en particulier les hauts de gamme spectrales, les satyres impolis et les ogres brutaux. Seul le groupe d’aventuriers le plus audacieux peut entrer dans cette ville brisée et affronter les maux anciens enfermés dans ses anciens abris.",
    Caption = "Hache-tripes (Est)",
    Alliance = {},
    Horde = {}
}
kQuestInstanceData.DireMaulEast.Alliance[1] = {
    Title = "Pusillin et l'Ancien Azj'Tordin",
    Id = 7441,
    Level = 58,
    Attain = 54,
    Aim =
    "Rendez-vous à Hache-Tripes et trouvez le diablotin Pusillin. Persuadez-le par tous les moyens de vous rendre le Livre d'Incantations d'Azj'Tordin.\n\nSi vous parvenez à le récupérer, retournez voir Azj'Tordin au Pavillon de Lariss, en Féralas.",
    Location = "Azj’Tordin (Feralas - Pavillon Lariss " .. yellow .. "76,37" .. white .. ")",
    Note = "Pusillin est à Hache-tripes " ..
        yellow ..
        "Est" ..
        white .. " à " .. yellow .. "[1]" .. white .. ". Il s’enfuit quand tu lui parles, mais s’arrête et se bat à " ..
        yellow .. "[2]" .. white .. ". Il lâchera la Clé du Croissant qui sert à utiliser pour Hache-tripes Nord et Ouest.",
    Rewards = {
        Text = "Récompense : Choisissez-en une",
        { id = 18411 }, --Spry Boots Feet, Leather
        { id = 18410 }, --Sprinter's Sword Two-Hand, Sword
    }
}
kQuestInstanceData.DireMaulEast.Alliance[2] = {
    Title = "Filet de Lethtendris",
    Id = 7488,
    Level = 57,
    Attain = 54,
    Aim = "Rapportez le Filet de Lethtendris à Latronicus Lancelune au bastion de Pennelune en Féralas.",
    Location = "Lance de Lune de Latronicus (Feralas - Forteresse de la Lune de Plume " .. yellow .. "30,46" .. white .. ")",
    Note = "Lethtendris est à Hache-tripes " ..
        yellow ..
        "Est" ..
        white ..
        " à " ..
        yellow ..
        "[3]" .. white .. ". La demande vient du Courrier Hammerfall à Forgefer. Il parcourt toute la ville.",
    Prequest = "Bastion de Pennelune",
    Rewards = {
        Text = "Récompense :",
        { id = 18491 }, --Lorespinner Main Hand, Dagger
    }
}
kQuestInstanceData.DireMaulEast.Alliance[3] = {
    Title = "Fragment de la Gangrevigne",
    Id = 5526,
    Level = 60,
    Attain = 56,
    Aim =
    "Trouvez la Gangrevigne à Hache-Tripes et prenez-en un fragment. Il est probable que vous ne pourrez vous en emparer qu'après la mort d'Alzzin le Modeleur. Servez-vous du Reliquaire de Pureté pour conserver le fragment, et retournez à Reflet-de-Lune voir Rabine Saturna au village de Havrenuit.",
    Location = "Rabine Saturna (Clairière de Lune - Nighthaven " .. yellow .. "51,44" .. white .. ")",
    Note = "Tu trouves Alliz la Façonneuse dans le " ..
        yellow .. "Est" .. white .. " une partie de Hache-tripes à " .. yellow .. "[5]" .. white ..
        ". Le relique se trouve à Silithius à " ..
        yellow .. "62,54" .. white .. ". La demande vient aussi de Rabine Saturna.",
    Prequest = "Un reliquaire de pureté",
    Rewards = {
        Text = "Récompense : Choisissez-en une",
        { id = 18535 }, --Milli's Shield Shield
        { id = 18536 }, --Milli's Lexicon Held In Off-hand
    }
}
kQuestInstanceData.DireMaulEast.Alliance[4] = {
    Title = "Le morceau gauche de l'amulette du seigneur Valthalak",
    Id = 8967,
    Level = 60,
    Attain = 58,
    Aim =
    "Utilisez le Brasero de signal pour invoquer l'esprit d'Isalien, puis tuez-le. Retournez voir Bodley, à l'intérieur du mont Rochenoire, avec le Morceau gauche de l'amulette du seigneur Valthalak et le Brasero de signal.",
    Location = "Bodley (Montagne Blackrock " .. yellow .. "[D] sur la carte d’entrée" .. white .. ")",
    Note =
        "Le révélateur de fantômes extra-dimensionnel est nécessaire pour voir Bodley. On l’obtient dans la quête « À la recherche d’Anthion ». \n\nIsalien est convoquée à " ..
        yellow .. "[5]" .. white .. ".",
    Prequest = "Composantes importantes",
    Folgequest = "Je vois l'île Alcaz dans votre avenir...",
}
kQuestInstanceData.DireMaulEast.Alliance[5] = {
    Title = "Le morceau droit de l'amulette du seigneur Valthalak",
    Id = 8990,
    Level = 60,
    Attain = 58,
    Aim =
    "Utilisez le Brasero de signal pour invoquer l'esprit d'Isalien, puis tuez-le. Retournez voir Bodley, à l'intérieur du mont Rochenoire, avec l'Amulette du seigneur Valthalak reconstituée et le Brasero de signal.",
    Location = "Bodley (Montagne Blackrock " .. yellow .. "[D] sur la carte d’entrée" .. white .. ")",
    Note =
        "Le révélateur de fantômes extra-dimensionnel est nécessaire pour voir Bodley. On l’obtient dans la quête « À la recherche d’Anthion ». \n\nIsalien est convoquée à " ..
        yellow .. "[5]" .. white .. ".",
    Prequest = "Plus de composants importants",
    Folgequest = "Préparations finales (" .. yellow .. "Pic de Blackrock supérieur" .. white .. ")",
}
kQuestInstanceData.DireMaulEast.Alliance[6] = {
    Title = "Les ancrages de la prison",
    Id = 7581,
    Level = 60,
    Attain = 60,
    Aim =
    "Rendez-vous à Hache-Tripes en Féralas et récupérez 15 doses de Sang de satyre sur les satyres Follengeance qui habitent le quartier de Crochebois. Lorsque ce sera fait, retournez voir Daio à la Balafre impure.",
    Location = "Daio le Décrépit (Terres Dévastées - La Cicatrice Souillée " .. yellow .. "34,50" .. white .. ")",
    Note = red ..
        "Sorcier uniquement" ..
        white ..
        ": Cela, ainsi qu’une autre quête donnée par Daio le Décrépit, sont des quêtes réservées aux Sorciers pour le sort Rituel de la Malédiction. Le moyen le plus simple d’atteindre le Satyre des Engeances est d’entrer dans Hache-tripes Est par la « porte arrière » du Pavillon Lariss (Feralas " ..
        yellow .. "77,37" .. white .. "). Vous aurez cependant besoin de la Clé du Croissant.",
}
kQuestInstanceData.DireMaulEast.Alliance[7] = {
    Title = "Rafraîchissement arcanique",
    Id = 7463,
    Level = 60,
    Attain = 60,
    Aim =
    "Rendez-vous dans le quartier de Crochebois de Hache-Tripes et tuez Hydrogénos, l'élémentaire de l'eau. Retournez voir le Gardien du savoir Lydros à l'Athenaeum avec l'Essence d'Hydrogénos.",
    Location = "Gardien du savoir Lydros (Hache-tripes - Ouest ou Nord " .. yellow .. "[1] Bibliothèque" .. white .. ")",
    Note = red ..
        "Mage uniquement" ..
        white .. ": Essence Hydrospawn obtenue de [3] Hydrospawn. Récompense : vous pouvez utiliser de l'Eau de Cristal Conjurée.",
    Folgequest = "Un type spécial d'invocation",
    Rewards = {
        Text = "Récompense :",
        { id = 83002 }, --Tome of Refreshment Ritual Pattern
    }
}
kQuestInstanceData.DireMaulEast.Alliance[8] = {
    Servers = { AtlasCFM.Server.TURTLE1 },
    Title = "Le Façonneur Sauvage",
    Id = 41016,
    Level = 60,
    Attain = 55,
    Aim = "Apportez la tête d'Alzzin le Façonneur Sauvage à l'Archidruide Dreamwind à Nordanaar dans Hyjal.",
    Location = "Archidruide Dreamwind (Hyjal - Nordanaar " ..
        yellow .. "84.8,29.3" .. white .. " , dernier étage du grand arbre)",
    Note = "Vous trouvez Alliz le Façonneur Sauvage à " .. yellow .. "[5]" .. white .. ".",
    Rewards = {
        Text = "Récompenses :",
        { id = 61199 }, --Bright Dream Shard Reagent
        { id = 61703 }, --Talisman of the Dreamshaper Neck
    }
}
kQuestInstanceData.DireMaulEast.Alliance[9] = {
    Servers = { AtlasCFM.Server.TURTLE1 },
    Title = "Enveloppant le Bois Distordu",
    Id = 41376,
    Level = 61,
    Attain = 60,
    Aim = "Apportez 5 Feuilles Bleues au Conservateur de la Lore Lydros.",
    Location = "Gardien du savoir Lydros (Hache-tripes - Ouest ou Nord " .. yellow .. "[1] Bibliothèque" .. white .. ")",
    Note = red ..
        "Druide uniquement" ..
        white ..
        ": Les Feuilles Bleues tombent des Tyrs.\nDébut de la quête préalable [des Anciens et des Tyrs] - (Tour de Karazhan " ..
        yellow .. "près de [0]" .. white .. ")", --2020112",
    Prequest = "Une étude des arbres magiques",
    Rewards = {
        Text = "Récompense :",
        { id = 51070 }, --Glyph of the Arcane Treant Glyph
    }
}
kQuestInstanceData.DireMaulEast.Horde[1] = kQuestInstanceData.DireMaulEast.Alliance[1]
kQuestInstanceData.DireMaulEast.Horde[2] = {
    Title = "Filet de Lethtendris",
    Id = 7489,
    Level = 57,
    Attain = 54,
    Aim = "Ramenez le Filet de Lethtendris à Talo Sabot-de-ronce au Camp Mojache, en Féralas.",
    Location = "Talo Sabot-de-Ronce (Féralas - Camp Mojache " .. yellow .. "76,43" .. white .. ")",
    Note = "Lethtendris est à Hache-tripes " ..
        yellow ..
        "Est" ..
        white ..
        " à " ..
        yellow .. "[3]" .. white .. ". La quête préalable provient de Warcaller Gorlach à Orgrimmar. Il parcourt toute la ville.",
    Prequest = "Camp Mojaché",
    Rewards = kQuestInstanceData.DireMaulEast.Alliance[2].Rewards
}
for i = 3, 9 do
    kQuestInstanceData.DireMaulEast.Horde[i] = kQuestInstanceData.DireMaulEast.Alliance[i]
end

--------------- Dire Maul (North) ---------------
kQuestInstanceData.DireMaulNorth = {
    Story = kQuestInstanceData.DireMaulEast.Story,
    Caption = "Hache-tripes (Nord)",
    Alliance = {},
    Horde = {}
}
kQuestInstanceData.DireMaulNorth.Alliance[1] = {
    Title = "Un piège cassé",
    Id = 1193,
    Level = 60,
    Attain = 56,
    Aim = "Réparez le piège.",
    Location = "Un piège cassé (Gangrebois " .. yellow .. "Nord" .. white .. ")",
    Note = "Quête répétable. Pour réparer le piège, vous devez utiliser un [Appareil de Thorium] et une [Huile de Givre].",
}
kQuestInstanceData.DireMaulNorth.Alliance[2] = {
    Title = "La tenue d'ogre gordok",
    Id = 5519,
    Level = 60,
    Attain = 56,
    Aim =
    "Apportez 4 Étoffes runiques, 8 Cuirs Rugueux, 2 Fils runiques et du Tanin d'ogre à Knot Thimblejack. Il est actuellement enchaîné à l'aile Gordok de Gangrebois.",
    Location = "Knot Thimblejack (Gangrebois " .. yellow .. "Nord, [4]" .. white .. ")",
    Note = "Quête répétable. Vous obtenez le Tanin d'ogre près de " .. yellow .. "[4] (ci-dessus)" .. white .. ".",
    Rewards = {
        Text = "Récompense :",
        { id = 18258 }, --Gordok Ogre Suit Disguise
    }
}
kQuestInstanceData.DireMaulNorth.Alliance[3] = {
    Title = "Libérez Noué !",
    Id = 7429,
    Level = 60,
    Attain = 57,
    Aim = "Récupérez une Clé de Chaîne Gordok pour Knot Thimblejack.",
    Location = "Knot Thimblejack (Gangrebois " .. yellow .. "Nord, [4]" .. white .. ")",
    Note = "Quête répétable. Chaque gardien peut laisser tomber la clé.",
}
kQuestInstanceData.DireMaulNorth.Alliance[4] = {
    Title = "Affaires inachevées chez les Gordok",
    Id = 7703,
    Level = 60,
    Attain = 56,
    Aim =
    "Trouvez le Gantelet de puissance gordok et rendez-le au Capitaine Kromcrabouille à Hache-Tripes.\n\nSelon Kromcrabouille, les histoires des « vieux » racontent que Tortheldrin – un « vilain » elfe qui se fait appeler prince – l'a volé à l'un des rois gordok.",
    Location = "Capitaine Kromcrush (Gangrebois " .. yellow .. "Nord, [5]" .. white .. ")",
    Note = "Le prince est à Gangrebois " ..
        yellow ..
        "Ouest" ..
        white ..
        " à " ..
        yellow ..
        "[7]" ..
        white ..
        "Le Gantelet est près de lui dans un coffre. Vous ne pouvez obtenir cette quête qu'après une course Tribute et avoir le buff 'Roi des Gordok'.",
    Rewards = {
        Text = "Récompense : Choisissez-en une",
        { id = 18369 }, --Gordok's Handwraps Hands, Cloth
        { id = 18368 }, --Gordok's Gloves Hands, Leather
        { id = 18367 }, --Gordok's Gauntlets Hands, Mail
        { id = 18366 }, --Gordok's Handguards Hands, Plate
    }
}
for i = 1, 4 do
    kQuestInstanceData.DireMaulNorth.Horde[i] = kQuestInstanceData.DireMaulNorth.Alliance[i]
end

--------------- Dire Maul (West) ---------------
kQuestInstanceData.DireMaulWest = {
    Story = kQuestInstanceData.DireMaulEast.Story,
    Caption = "Hache-tripes (Ouest)",
    Alliance = {},
    Horde = {}
}
kQuestInstanceData.DireMaulWest.Alliance[1] = {
    Title = "Légendes elfiques",
    Id = 7482,
    Level = 60,
    Attain = 54,
    Aim =
    "Fouillez Hache-Tripes à la recherche de Kariel Winthalus. Lorsque vous aurez des informations, donnez-les à l'Erudite Roncerune, à Pennelune.",
    Location = "Érudit Runethorn (Feralas - Forteresse de Feathermoon " .. yellow .. "31,43" .. white .. ")",
    Note = "Vous trouvez Kariel Winthalus dans la " .. yellow .. "Bibliothèque (Ouest)" .. white .. ".",
}
kQuestInstanceData.DireMaulWest.Alliance[2] = {
    Title = "Folie intérieure",
    Id = 7461,
    Level = 60,
    Attain = 56,
    Aim =
    "Vous devez détruire les gardiens qui protègent les 5 Pylônes qui alimentent la Prison d'Immol'thar. Une fois que les Pylônes seront coupés, le champ de force qui entoure Immol'thar se dissipera.\n\nEntrez dans la Prison d'Immol'thar et éradiquez l'infâme démon qui se trouve en son cœur. Enfin, affrontez le prince Tortheldrin à l'Athenaeum.\n\nLorsque vous aurez terminé, retournez voir l'Ancienne des Shen'dralar dans la cour.",
    Location = "Ancien Shen'dralar (Hache-tripes " .. yellow .. "Ouest, [1] (au-dessus)" .. white .. ")",
    Note = "Les pylônes sont marqués comme " .. blue .. "[B]" .. white .. ". Immol'thar est à " ..
        yellow .. "[6]" .. white .. ", le Prince Tortheldrin à " .. yellow .. "[7]" .. white .. ".",
    Folgequest = "Le Trésor des Shen'dralar",
}
kQuestInstanceData.DireMaulWest.Alliance[3] = {
    Title = "Le trésor des Shen'dralar",
    Id = 7462,
    Level = 60,
    Attain = 56,
    Aim = "Retournez à l'Athenaeum et trouvez le Trésor des Shen'dralar. Prenez votre récompense !",
    Location = "Ancien Shen'dralar (Hache-tripes " .. yellow .. "Ouest, [1]" .. white .. ")",
    Note = "Vous pouvez trouver le Trésor sous les escaliers " .. yellow .. "[7]" .. white .. ".",
    Prequest = "La Folie Intérieure",
    Rewards = {
        Text = "Récompense : Choisissez-en une",
        { id = 18424 }, --Sedge Boots Feet, Leather
        { id = 18421 }, --Backwood Helm Head, Mail
        { id = 18420 }, --Bonecrusher Two-Hand, Mace
    }
}
kQuestInstanceData.DireMaulWest.Alliance[4] = {
    Title = "Le destrier de l'effroi de Xoroth",
    Id = 7631,
    Level = 60,
    Attain = 60,
    Aim = "Lisez les Instructions de Mor'zul. Invoquez un Destrier de l'effroi xorothien, vainquez-le, et liez son esprit.",
    Location = "Mor'zul Porte-sang (Steppes Ardentes " .. yellow .. "12,31" .. white .. ")",
    Note = red ..
        "Sorcier uniquement" ..
        white ..
        ": Dernière quête de la ligne de quêtes pour la monture épique de démoniste. Vous devez d'abord désactiver tous les pylônes marqués avec " ..
        blue ..
        "[B]" ..
        white ..
        " puis tuer Immol'thar à " ..
        yellow ..
        "[6]" ..
        white ..
        ". Après cela, vous pouvez commencer le Rituel d'Invoque. Assurez-vous d'avoir plus de 20 Fragment d'Âme prêts et qu’un démoniste soit spécifiquement assigné pour maintenir la Cloche, la Bougie et la Roue. Les Garde-mort peuvent être asservis. Une fois terminé, parlez au fantôme du Destrier pour compléter la quête.",
    Prequest = "Livraison d'Imp (" .. yellow .. "Scholomance" .. white .. ")", -- 7629",
}
kQuestInstanceData.DireMaulWest.Alliance[5] = {
    Title = "Le Rêve d'Emeraude…",
    Id = 7506,
    Level = 60,
    Attain = 54,
    Aim = "Rendez ce livre à ses légitimes propriétaires.",
    Location = "Le Rêve Émeraude (obtention aléatoire sur les boss de tous les quartiers de Hache-tripes)",
    Note = red ..
        "Druide uniquement" ..
        white .. ": Vous rendez le livre à Lorekeeper Javon à la " .. yellow .. "1' Bibliothèque" .. white .. ".",
    Rewards = {
        Text = "Récompense :",
        { id = 18470 }, --Royal Seal of Eldre'Thalas Trinket
    }
}
kQuestInstanceData.DireMaulWest.Alliance[6] = {
    Title = "La plus grande race de chasseurs",
    Id = 7503,
    Level = 60,
    Attain = 54,
    Aim = "Rendez ce livre à ses légitimes propriétaires.",
    Location = "La Plus Grande Course de Chasseurs (tombe au hasard des boss dans toutes les ailes de Hache-Tripes)",
    Note = red ..
        "Chasseur uniquement" ..
        white .. ": Vous remettez le livre à Garde-savoir Mykos à " .. yellow .. "1' Bibliothèque" .. white .. ".",
    Rewards = {
        Text = "Récompense :",
        { id = 18473 }, --Royal Seal of Eldre'Thalas Trinket
    }
}
kQuestInstanceData.DireMaulWest.Alliance[7] = {
    Title = "Les recettes de l'arcaniste",
    Id = 7500,
    Level = 60,
    Attain = 54,
    Aim = "Rendez ce livre à ses légitimes propriétaires.",
    Location = "Le Livre de Cuisine de l’Arcaniste (tombe au hasard des boss dans toutes les ailes de Hache-Tripes)",
    Note = red ..
        "Mage seulement" ..
        white .. ": Vous remettez le livre à Garde-savoir Kildrath à " .. yellow .. "1' Bibliothèque" .. white .. ".",
    Rewards = {
        Text = "Récompense :",
        { id = 18468 }, --Royal Seal of Eldre'Thalas Trinket
    }
}
kQuestInstanceData.DireMaulWest.Alliance[8] = {
    Title = "La lumière et comment l'altérer",
    Id = 7501,
    Level = 60,
    Attain = 54,
    Aim = "Rendez ce livre à ses légitimes propriétaires.",
    Location = "La Lumière et Comment la Manier (tombe au hasard des boss dans toutes les ailes de Hache-Tripes)",
    Note = red ..
        "Paladin uniquement" ..
        white .. ": Vous remettez le livre à Garde-savoir Mykos à " .. yellow .. "1' Bibliothèque" .. white .. ".",
    Rewards = {
        Text = "Récompense :",
        { id = 18472 }, --Royal Seal of Eldre'Thalas Trinket
    }
}
kQuestInstanceData.DireMaulWest.Alliance[9] = {
    Title = "La Sainte Bolognaise : Ce que la lumière ne vous dit pas",
    Id = 7504,
    Level = 60,
    Attain = 56,
    Aim = "Rendez ce livre à ses légitimes propriétaires.",
    Location = "Holy Bologna : Ce Que la Lumière Ne Vous Dira Pas (tombe au hasard des boss dans toutes les ailes de Hache-Tripes)",
    Note = red ..
        "Prêtre uniquement" ..
        white .. ": Vous rendez le livre à Lorekeeper Javon à la " .. yellow .. "1' Bibliothèque" .. white .. ".",
    Rewards = {
        Text = "Récompense :",
        { id = 18469 }, --Royal Seal of Eldre'Thalas Trinket
    }
}
kQuestInstanceData.DireMaulWest.Alliance[10] = {
    Title = "Garona : une étude en discrétion et en trahison",
    Id = 7498,
    Level = 60,
    Attain = 54,
    Aim = "Rendez ce livre à ses légitimes propriétaires.",
    Location = "Garona : Une Étude sur la Furtivité et la Trahison (tombe au hasard des boss dans toutes les ailes de Hache-Tripes)",
    Note = red ..
        "Voleur uniquement" ..
        white .. ": Vous remettez le livre à Garde-savoir Kildrath à " .. yellow .. "1' Bibliothèque" .. white .. ".",
    Rewards = {
        Text = "Récompense :",
        { id = 18465 }, --Royal Seal of Eldre'Thalas Trinket
    }
}
kQuestInstanceData.DireMaulWest.Alliance[11] = {
    Title = "L'Horion de givre et vous",
    Id = 7505,
    Level = 60,
    Attain = 54,
    Aim = "Rendez ce livre à ses légitimes propriétaires.",
    Location = "Choc de Givre et Vous (tombe au hasard des boss dans toutes les ailes de Hache-Tripes)",
    Note = red ..
        "Chaman uniquement" ..
        white .. ": Vous rendez le livre à Lorekeeper Javon à la " .. yellow .. "1' Bibliothèque" .. white .. ".",
    Rewards = {
        Text = "Récompense :",
        { id = 18471 }, --Royal Seal of Eldre'Thalas Trinket
    }
}
kQuestInstanceData.DireMaulWest.Alliance[12] = {
    Title = "Contrôler les ombres",
    Id = 7502,
    Level = 60,
    Attain = 54,
    Aim = "Rendez ce livre à ses légitimes propriétaires.",
    Location = "Maîtriser les Ombres (tombe au hasard des boss dans toutes les ailes de Hache-Tripes)",
    Note = red ..
        "Sorcier uniquement" ..
        white .. ": Vous remettez le livre à Garde-savoir Mykos à " .. yellow .. "1' Bibliothèque" .. white .. ".",
    Rewards = {
        Text = "Récompense :",
        { id = 18467 }, --Royal Seal of Eldre'Thalas Trinket
    }
}
kQuestInstanceData.DireMaulWest.Alliance[13] = {
    Title = "Le codex de défense",
    Id = 7499,
    Level = 60,
    Attain = 54,
    Aim = "Rendez ce livre à ses légitimes propriétaires.",
    Location = "Codex de Défense (tombe au hasard des boss dans toutes les ailes de Hache-Tripes)",
    Note = red ..
        "Guerrier uniquement" ..
        white .. ": Vous remettez le livre à Garde-savoir Kildrath à " .. yellow .. "1' Bibliothèque" .. white .. ".",
    Rewards = {
        Text = "Récompense :",
        { id = 18466 }, --Royal Seal of Eldre'Thalas Trinket
    }
}
kQuestInstanceData.DireMaulWest.Alliance[14] = {
    Title = "Libram de Focalisation",
    Id = 7479,
    Level = 60,
    Attain = 58,
    Aim =
    "Apportez un Libram de Focalisation, 1 Diamant Noir Pristine, 4 Grosses Éclats Brillants et 2 Peaux de l’Ombre à Garde-savoir Lydros dans Hache-Tripes pour recevoir un Arcanum de Focalisation.",
    Location = "Gardien du savoir Lydros (Hache-tripes - Ouest ou Nord " .. yellow .. "[1] Bibliothèque" .. white .. ")",
    Note =
        "Ce n’est pas une préquêtes, mais Les Légendes Elfes doivent être complétées avant que cette quête puisse être commencée. Le Libram tombe au hasard dans Hache-Tripes et est échangeable, il peut donc être trouvé à l’Hôtel des Ventes. Peau de l’Ombre est liée à l’âme et peut tomber de certains boss, des Constructions Ressuscitées et des Gardiens d’Os Ressuscités dans " ..
        yellow .. "Scholomance" .. white .. ".",
    Rewards = {
        Text = "Récompense :",
        { id = 18330 }, --Arcanum of Focus Enchant
    }
}
kQuestInstanceData.DireMaulWest.Alliance[15] = {
    Title = "Libram de protection",
    Id = 7485,
    Level = 60,
    Attain = 58,
    Aim =
    "Apportez un Libram de protection, 1 Diamant noir en parfait état, 2 Grands éclats brillants et 1 Couture d'abomination effilochée au Gardien du savoir Lydros à Hache-Tripes pour recevoir un Arcanum de protection.",
    Location = "Gardien du savoir Lydros (Hache-tripes - Ouest ou Nord " .. yellow .. "[1] Bibliothèque" .. white .. ")",
    Note =
        "Ce n’est pas une préquêtes, mais Les Légendes Elfes doivent être complétées avant que cette quête puisse être commencée. Le Libram tombe au hasard dans Hache-Tripes et est échangeable, il peut donc être trouvé à l’Hôtel des Ventes. Couture d’Abomination Effilochée est liée à l’âme et peut tomber de Ramstein le Rageur, Baveurs de Venin, Cracheur de Bile et Horreur Assemblée dans " ..
        yellow .. "Stratholme" .. white .. ".",
    Rewards = {
        Text = "Récompense :",
        { id = 18331 }, --Arcanum of Protection Enchant
    }
}
kQuestInstanceData.DireMaulWest.Alliance[16] = {
    Title = "Libram de rapidité",
    Id = 7483,
    Level = 60,
    Attain = 58,
    Aim =
    "Apportez un Libram de rapidité, 1 Diamant noir parfait, 2 Grands éclats brillants et 2 doses de Sang des héros au Gardien du savoir Lydros à Hache-Tripes pour recevoir un Arcanum de rapidité.",
    Location = "Gardien du savoir Lydros (Hache-tripes - Ouest ou Nord " .. yellow .. "[1] Bibliothèque" .. white .. ")",
    Note =
    "Ce n’est pas une demande, mais les Légendes Elfiques doivent être terminées avant de pouvoir commencer cette quête. \nLa Libram est une chute aléatoire dans Hache-tripes et peut être échangée, elle peut donc être trouvée à la Maison des Ventes. Sang des héros est liée à l’âme et peut être trouvée au sol dans des endroits aléatoires des Terres de la Peste de l’Ouest et de l’Est.",
    Rewards = {
        Text = "Récompense :",
        { id = 18329 }, --Arcanum of Rapidity Enchant
    }
}
kQuestInstanceData.DireMaulWest.Alliance[17] = {
    Title = "Le guide de Dagharn",
    Id = 7507,
    Level = 60,
    Attain = 60,
    Aim = "Rendez “Le guide de Dagharn du tueur de dragons“ à l'Athenaeum.",
    Location = "Compendium de Foror sur le terrassement des dragons (butin aléatoire de boss " .. yellow .. "Hache-tripes" .. white .. ")",
    Note = red ..
        "Quête guerrier ou paladin." ..
        white ..
        " Elle devient Lorekeeper Lydros (Hache-tripes - Ouest ou Nord " ..
        yellow .. "[1] Bibliothèque" .. white .. "). Rendre cela vous permet de commencer la quête de Quel’Serrar.",
    Folgequest = "La forge de Quel’Serrar",
}
kQuestInstanceData.DireMaulWest.Alliance[18] = {
    Servers = { AtlasCFM.Server.TURTLE1 },
    Title = "Garder des secrets",
    Id = 40254,
    Level = 58,
    Attain = 45,
    Aim =
    "Voyagez jusqu’à Hache-tripes, tuez le grand être maléfique dont les Highborn aspirent leur énergie, récoltez de lui l’Essence Pure de Ley, puis retournez auprès de la Gardienne Laena à Azshara.",
    Location = "Gardien Laena (Azshara " .. yellow .. "44,45.4" .. white .. ")",
    Note = "Immol’thar " ..
        yellow ..
        "[6]" ..
        white ..
        " laisse tomber Pure Essence Ley. \nLa ligne de quête commence avec la quête « La charge des gardiens » chez Keeper Iselus " ..
        yellow .. "89,8,33.8" .. white .. " Azshara, coin de la côte nord-est.",
    Prequest = "Restauration des lignes de ley",
    Rewards = {
        Text = "Récompense : Choisissez-en une",
        { id = 60333 }, --Azshara Keeper's Staff Staff
        { id = 60334 }, --Ring of Eldara Ring
    }
}
kQuestInstanceData.DireMaulWest.Alliance[19] = {
    Servers = { AtlasCFM.Server.TURTLE1 },
    Title = "La Reliure Supérieure III",
    Id = 41013,
    Level = 60,
    Attain = 55,
    Aim = "Rassemblez une Résonance Arcanique Surchargée auprès des élémentaires arcaniques de Hache-tripes pour Parnabus à Gilneas.",
    Location = "Parnabus < Sorcier Errant > (Gilneas " ..
        yellow .. "[22.9,74.4]" .. white .. ", très au sud de Cité de Gilnéas, à l’ouest de la rivière. dans un tuyau solitaire).",
    Note =
        "Je recommande vivement de prendre la demande « La Liaison de Xanthar » à Hanvar le Juste (Passage du Vent Mort dans la petite église à l’extérieur de Karazhan " ..
        yellow ..
        "[40.9,79.3]" ..
        white ..
        "). \nLa récompense pour la dernière quête de la chaîne de quêtes du Liaison Supérieure sera l’objet de quête « Le Lien Supérieur de Xanthar » pour la quête « Le Lien de Xanthar ». \nTorrents Arcanes, de gros élémentaires dans le cercle autour " ..
        yellow .. "[6]" .. white .. " Abandonne Résonance Arcanique Chargée.",
    Prequest = "La Liaison de Xanthar -> La Liaison Supérieure I " ..
        yellow .. "[Flèche supérieure de Blackrock]" .. white .. " -> La Lie Supérieure II", --41015, 41011, 41012",
    Folgequest = "Le Lien Supérieur IV",
    Rewards = {
        Text = "Récompense :",
        { id = 61696 }, --The Upper Binding of Xanthar Quest Item
    }
}
kQuestInstanceData.DireMaulWest.Alliance[20] = {
    Servers = { AtlasCFM.Server.TURTLE1 },
    Title = "La Clé de Karazhan VIII",
    Id = 40827,
    Level = 60,
    Attain = 58,
    Aim = "Tuer Immol’thar " ..
        yellow .. "[6]" .. white .. " à Hache-tripes Ouest, récupérer des Gemmes Arcanisées de sa peau et retourner à Dolvan. ",
    Location = "Dolvan Bracewind (Marais de la poussière - " .. yellow .. "[71.1,73.2]" .. white .. ")",
    Note = "Requêtes Salles inférieures de Karazhan. Pierres Arcanisées tombent de " .. yellow .. "[6].",
    Prequest = "La Clé de Karazhan I - VI - > La Clé de Karazhan VII " .. yellow .. "[Stratholme]" .. white .. " ", --40817",
    Folgequest = "La Clé de Karazhan IX (BWL) -> La Clé de Karazhan X",
}
kQuestInstanceData.DireMaulWest.Alliance[21] = {
    Servers = { AtlasCFM.Server.TURTLE1 },
    Title = "Dans le Rêve III",
    Id = 40959,
    Level = 60,
    Attain = 58,
    Aim = "Rassemblez un Fragment de Liaison des Brise-Falaises dans " ..
        yellow ..
        "[Azshara]" ..
        white ..
        ", un Prisme Arcanique Surchargé des Torrents Arcaniques dans " ..
        yellow ..
        "[Hache-tripes Ouest]" .. white .. ", un Fragment du Sommeilleur du Tisseur dans le " .. yellow .. "[Temple Englouti]" ..
        white .. " et une Baguette d'Arcanite. Rendez-vous auprès d'Itharius dans le Marécage des Chagrins avec les objets collectés.",
    Location = "Ralathius (Hyjal - Nordanaar " .. yellow .. "[81.6,27.7]" .. white .. " un dragon vert)",
    Note = "Les gros élémentaires des Torrents Arcaniques dans le cercle autour de " ..
        yellow ..
        "[6]" ..
        white ..
        " laissent tomber le Prisme Arcanique Surchargé.\nEn terminant cette suite de quêtes, vous obtenez le collier et vous pourrez entrer dans l'instance de raid de Hyjal, le Sanctum Émeraude.",
    Prequest = "Dans le Rêve I -> Dans le Rêve II",
    Folgequest = "Dans le Rêve IV - VI",
    Rewards = {
        Text = "Récompense :",
        { id = 50545 }, --Gemstone of Ysera Neck
    }
}
kQuestInstanceData.DireMaulWest.Horde[1] = {
    Title = "Légendes elfiques",
    Id = 7481,
    Level = 60,
    Attain = 54,
    Aim =
    "Fouillez Hache-Tripes à la recherche de Kariel Winthalus. Lorsque vous aurez des informations, donnez-les au Sage Korolusk de Camp Mojache.",
    Location = "Sage Korolusk (Féralas - Camp Mojache " .. yellow .. "74,43" .. white .. ")",
    Note = "Vous trouvez Kariel Winthalus dans la " .. yellow .. "Bibliothèque (Ouest)" .. white .. ".",
}
for i = 2, 21 do
    kQuestInstanceData.DireMaulWest.Horde[i] = kQuestInstanceData.DireMaulWest.Alliance[i]
end

--------------- Maraudon ---------------
kQuestInstanceData.Maraudon = {
    Story =
    "Protégé par les féroces centaures Maraudine, Maraudon est l'un des sites les plus sacrés de Désole. Le grand temple/grotte est le lieu de sépulture de Zaetar, l'un des deux fils immortels nés du demi-dieu, Cenarius. La légende dit que Zaetar et la princesse élémentaire de la terre, Theradras, ont engendré la race de centaures dévoyés. On raconte qu'à leur émergence, les centaures barbares se sont retournés contre leur père et l'ont tué. Certains croient que Theradras, dans son chagrin, a piégé l'esprit de Zaetar à l'intérieur de la grotte sinueuse et a utilisé ses énergies à des fins malveillantes. Les tunnels souterrains sont peuplés par les esprits vicieux et morts depuis longtemps des Khans Centaures, ainsi que par les propres sbires élémentaires enragés de Theradras.",
    Caption = "Maraudon",
    Alliance = {},
    Horde = {}
}
kQuestInstanceData.Maraudon.Alliance[1] = {
    Title = "Fragments d'Ombréclat",
    Id = 7070,
    Level = 42,
    Attain = 38,
    Aim =
    "Récupérez 10 Fragments d'Ombréclats à Maraudon, et les apporter à l'archimage Tervosh, dans le marécage d'Âprefange.",
    Location = "Archimage Tervosh (Marécage des Chagrins - Île de Theramore " .. yellow .. "66,49" .. white .. ")",
    Note =
    "Vous obtenez les Fragments d'Ombregemme des 'Rumbleur d'Ombregemme' ou 'Écraseur d'Ombregemme' à l'extérieur de l'instance, du côté violet.",
    Rewards = {
        Text = "Récompense : Choisissez-en une",
        { id = 17772 }, --Zealous Shadowshard Pendant Neck
        { id = 17773 }, --Prodigious Shadowshard Pendant Neck
    }
}
kQuestInstanceData.Maraudon.Alliance[2] = {
    Title = "La corruption de Vylelangue",
    Id = 7041,
    Level = 47,
    Attain = 41,
    Aim =
    "Remplir la Fiole céruléenne renforcée, au Bassin de cristal orange dans Maraudon.\n\nEn faire usage sur les vignes de Vylevrille pour forcer les Engeances Noxcives corrompues à en sortir.\n\nSoigner 8 plantes en tuant les Engeances, puis retourner voir Talendria, à la Combe de Nijel.",
    Location = "Talendria (Désole - Pointe de Nijel " .. yellow .. "68,8" .. white .. ")",
    Note =
    "Vous pouvez remplir le Flacon à n'importe quelle source extérieure à l'instance côté Orange. Les plantes se trouvent dans les zones orange et violette à l'intérieur de l'instance.",
    Rewards = {
        Text = "Récompense : Choisissez-en une",
        { id = 17768 }, --Woodseed Hoop Ring
        { id = 17778 }, --Sagebrush Girdle Waist, Leather
        { id = 17770 }, --Branchclaw Gauntlets Hands, Plate
    }
}
kQuestInstanceData.Maraudon.Alliance[3] = {
    Title = "Forces maléfiques retorses",
    Id = 7028,
    Level = 47,
    Attain = 41,
    Aim = "Collecter 15 Gravures de cristaux théradriques pour Saule, en Désolace.",
    Location = "Willow (Désolace " .. yellow .. "62,39" .. white .. ")",
    Note = "La plupart des monstres de Maraudon laissent tomber les Sculptures.",
    Rewards = {
        Text = "Récompense : Choisissez-en une",
        { id = 17775 }, --Acumen Robes Chest, Cloth
        { id = 17776 }, --Sprightring Helm Head, Leather
        { id = 17777 }, --Relentless Chain Chest, Mail
        { id = 17779 }, --Hulkstone Pauldrons Shoulder, Plate
    }
}
kQuestInstanceData.Maraudon.Alliance[4] = {
    Title = "Les instructions du Paria",
    Id = 7067,
    Level = 48,
    Attain = 39,
    Aim =
    "Lisez les Instructions du Paria. Après cela, trouvez l'Amulette d'union de Maraudon et rapportez-la au Paria centaure, dans le sud de Désolace.",
    Location = "Centaur Paria (Désolace " .. yellow .. "45,86" .. white .. ")",
    Note = "Les 5 Kahns (description pour Les Instructions du Paria)",
    Rewards = {
        Text = "Récompense :",
        { id = 17774 }, --Mark of the Chosen Trinket
    },
    page = { 2, "Vous trouvez le Paria Centaure au sud de la Désolation. Il marche entre " .. yellow .. "44,85" .. white .. " et " .. yellow .. "50,87" .. white .. ".\nD'abord, vous devez tuer le Prophète Sans Nom (" .. yellow .. "[A] sur la Carte d'Entrée" .. white .. "). Vous le trouvez avant d'entrer dans l'instance, avant le point où vous pouvez choisir si vous prenez l'entrée violette ou orange. Après l'avoir tué, vous devez tuer les 5 Kahns. Vous trouvez le premier si vous choisissez le chemin du milieu (" .. yellow .. "[1] sur la carte d’entrée" .. white .. "). Le deuxième est dans la partie violette de Maraudon mais avant d'entrer dans l'instance (" .. yellow .. "[2] sur la carte de l'entrée" .. white .. "). Le troisième est dans la partie orange avant d'entrer dans l'instance (" .. yellow .. "[3] sur la carte d'entrée" .. white .. "). Le quatrième est près de " .. yellow .. "[4]" .. white .. " et le cinquième est près de " .. yellow .. "[1]" .. white .. ".", },
}
kQuestInstanceData.Maraudon.Alliance[5] = {
    Title = "Légendes de Maraudon",
    Id = 7044,
    Level = 49,
    Attain = 41,
    Aim =
    "Retrouver les deux parties du Sceptre de Celebras : le Bâtonnet celebrien et le Diamant celebrien.\n\nTrouvez un moyen de parler à Celebras.",
    Location = "Cavindra (Désolace - Maraudon " .. yellow .. "[4] sur la carte d'entrée" .. white .. ")",
    Note =
        "Vous trouvez Cavindra au début de la partie orange avant d'entrer dans l'instance.\nVous obtenez le Bâton de Celebras de Noxxion à " ..
        yellow ..
        "[2]" ..
        white ..
        ", le Diamant de Celebras de Seigneur Vyletongue à " ..
        yellow .. "[5]" .. white .. ". Celebras est à " .. yellow ..
        "[7]" .. white .. ". Vous devez le vaincre pour pouvoir lui parler.",
    Folgequest = "Le Sceptre de Celebras",
}
kQuestInstanceData.Maraudon.Alliance[6] = {
    Title = "Le sceptre de Celebras",
    Id = 7046,
    Level = 49,
    Attain = 41,
    Aim =
    "Aidez Celebras le Racheté pendant qu'il recrée le Sceptre de Celebras.\n\nParlez-lui après la réussite du rituel.",
    Location = "Celebras le Racheté (Maraudon " .. yellow .. "[7]" .. white .. ")",
    Note = "Celebras crée le Sceptre. Parlez-lui après qu'il a fini.",
    Prequest = "Légendes de Maraudon",
    Rewards = {
        Text = "Récompense :",
        { id = 17191 }, --Scepter of Celebras Item
    }
}
kQuestInstanceData.Maraudon.Alliance[7] = {
    Title = "Corruption de la terre et de la graine",
    Id = 7065,
    Level = 51,
    Attain = 45,
    Aim = "Tuer la princesse Theradras, et retourner voir le Gardien Marandis, à la Combe de Nijel en Désolace.",
    Location = "Gardien Marandis (Désolace - Point de Nijel " .. yellow .. "63,10" .. white .. ")",
    Note = "Vous trouvez la Princesse Théradras à " .. yellow .. "[11]" .. white .. ".",
    Folgequest = "Graine de Vie",
    Rewards = {
        Text = "Récompense : Choisissez-en une",
        { id = 17705 }, --Thrash Blade One-Hand, Sword
        { id = 17743 }, --Resurgence Rod Staff
        { id = 17753 }, --Verdant Keeper's Aim Bow
    }
}
kQuestInstanceData.Maraudon.Alliance[8] = {
    Title = "Graine de la vie",
    Id = 7066,
    Level = 51,
    Attain = 45,
    Aim = "Chercher Remulos à Reflet-de-Lune, et lui donner la Graine de la vie.",
    Location = "Fantôme de Zaetar (Maraudon " .. yellow .. "[11]" .. white .. ")",
    Note = "Le Fantôme de Zaetar apparaît après avoir tué la Princesse Théradras " ..
        yellow ..
        "[11]" ..
        white .. ". Vous trouvez le Gardien Remulos à (Reflet-de-Lune - Sanctuaire de Remulos " .. yellow .. "36,41" .. white .. ").",
    Prequest = "Corruption de la Terre et de la Graine",
}
kQuestInstanceData.Maraudon.Alliance[9] = {
    Servers = { AtlasCFM.Server.TURTLE1 },
    Title = "Harnais de Chimère",
    Id = 41052,
    Level = 48,
    Attain = 38,
    Aim =
    "Récupérez le Harnais de Chimère à Maraudon et ramenez-le à Velos Frappe-Sèche à la Vallée des Nids de Chimère dans Féralas.",
    Location = "Velos Sharpstrike (Féralas - Vallée du Perchoir de Chimère " ..
        yellow .. "[82.0,62.3]" .. white .. " coin sud-est de Féralas)",
    Note = "Boss violet de Maraudon satir, Seigneur Vyletongue " .. yellow .. "[5]" .. white .. " lâche le Harnais de Chimérien.",
    Prequest = "Purification du Perchoir -> Nourrir les Jeunes",
    Rewards = {
        Text = "Récompense :",
        { id = 61517 }, --Chimaera's Eye Trinket
    }
}
kQuestInstanceData.Maraudon.Alliance[10] = {
    Servers = { AtlasCFM.Server.TURTLE1 },
    Title = "Pourquoi pas les deux ?",
    Id = 41142,
    Level = 50,
    Attain = 40,
    Aim =
    "Obtenez le Cœur de Landslide dans les profondeurs de Maraudon, et l'Essence de Corrosion à la Carrière de Fureur de Haine pour Frig Forgefoudres à Pic de l'Aerie",
    Location = "Frig Forgefoudres (Terres Ingrates - Pic de l'Aerie " .. yellow .. "[10.0, 49.3]" .. white .. ").",
    Note = "Landslide est à " .. yellow .. "[8]" .. white .. ".",
    Prequest = "Prouver un point -> Je l'ai lu dans un livre une fois",
    Folgequest = "Maîtrise Forgefoudres",
    Rewards = {
        Text = "Récompense :",
        { id = 40080 }, --Thunderforge Lance Polearm
    }
}
kQuestInstanceData.Maraudon.Alliance[11] = {
    Title = "Préparation",
    Id = 41281,
    Level = 48,
    Attain = 34,
    Aim =
    "Obtenez une tranche du corps de Landslide à Maraudon et apportez-la à Thegren près des Ruines de Corthan dans les Terres Ingrates.",
    Location = "Thegren <Artisan Gemmologue> (Terres Ingrates - Ruines de Corthan " .. yellow .. "[29, 27]" .. white .. ").",
    Note = red ..
        "Bijouterie uniquement." ..
        white .. " Ligne de quêtes pour la spécialisation Gemmologue.\nLandslide est à " .. yellow .. "[8]" .. white .. ".",
    Prequest = "Maîtriser la Gemmologie -> Le Sang de la Vie -> Démonstration",
    Folgequest = "Le Coup Final",
}
kQuestInstanceData.Maraudon.Horde[1] = {
    Title = "Fragments d'Ombréclat",
    Id = 7068,
    Level = 42,
    Attain = 38,
    Aim = "Récupérez 10 Fragments d'Ombréclats dans Maraudon, et rapportez-les à Uthel'nay, à Orgrimmar.",
    Location = "Uthel'nay (Orgrimmar - Vallée des Esprits " .. yellow .. "39,86" .. white .. ")",
    Note =
    "Vous obtenez les Fragments d'Ombregemme des 'Rumbleur d'Ombregemme' ou 'Écraseur d'Ombregemme' à l'extérieur de l'instance, du côté violet.",
    Rewards = kQuestInstanceData.Maraudon.Alliance[1].Rewards
}
kQuestInstanceData.Maraudon.Horde[2] = {
    Title = "La corruption de Vylelangue",
    Id = 7029,
    Level = 47,
    Attain = 41,
    Aim =
    "Remplir la Fiole céruléenne renforcée, au Bassin de cristal orange, dans Maraudon.\n\nEn faire usage sur les Vignes de Vylevrille pour forcer les Engeances Noxcives corrompues à en sortir.\n\nSoigner 8 plantes en tuant les Engeances Noxcives, puis retourner voir Vark Balafre-glorieuse, à Proie-de-l'Ombre.",
    Location = "Vark Cicatrice-de-Bataille (Désolace - Village Ombrelune " .. yellow .. "23,70" .. white .. ")",
    Note =
    "Vous pouvez remplir le Flacon à n'importe quelle source extérieure à l'instance côté Orange. Les plantes se trouvent dans les zones orange et violette à l'intérieur de l'instance.",
    Rewards = kQuestInstanceData.Maraudon.Alliance[2].Rewards
}
for i = 3, 6 do
    kQuestInstanceData.Maraudon.Horde[i] = kQuestInstanceData.Maraudon.Alliance[i]
end
kQuestInstanceData.Maraudon.Horde[7] = {
    Title = "Corruption de la terre et de la graine",
    Id = 7064,
    Level = 51,
    Attain = 45,
    Aim = "Anéantir la princesse Theradras et retourner voir Selendra près de Proie-de-l'Ombre, en Désolace.",
    Location = "Selendra (Désolace " .. yellow .. "27,77" .. white .. ")",
    Note = "Vous trouvez la Princesse Théradras à " .. yellow .. "[11]" .. white .. ".",
    Folgequest = "Graine de Vie",
    Rewards = kQuestInstanceData.Maraudon.Alliance[7].Rewards
}
kQuestInstanceData.Maraudon.Horde[8] = kQuestInstanceData.Maraudon.Alliance[8]
kQuestInstanceData.Maraudon.Horde[9] = {
    Servers = { AtlasCFM.Server.TURTLE1 },
    Title = "Préparation",
    Id = 41281,
    Level = 48,
    Attain = 34,
    Aim =
    "Obtenez une tranche du corps de Landslide à Maraudon et apportez-la à Thegren près des Ruines de Corthan dans les Terres Ingrates.",
    Location = "Thegren <Artisan Gemmologue> (Terres Ingrates - Ruines de Corthan " .. yellow .. "[29, 27]" .. white .. ").",
    Note = red ..
        "Bijouterie uniquement." ..
        white .. " Ligne de quêtes pour la spécialisation Gemmologue.\nLandslide est à " .. yellow .. "[8]" .. white .. ".",
    Prequest = "Maîtriser la Gemmologie -> Le Sang de la Vie -> Démonstration",
    Folgequest = "Le Coup Final",
}
kQuestInstanceData.Maraudon.Horde[10] = {
    Servers = { AtlasCFM.Server.TURTLE },
    Title = "Eaux Corrompues",
    Id = 41943,
    Level = 47,
    Attain = 41,
    Aim =
    "Purifiez les eaux corrompues et leur source à l'intérieur de Maraudon et retournez voir Ohona Rivièrebend à l'Anneau de Terre dans les Montagnes d'Âpregek.",
    Location = "Ohona Rivièrebend (Montagnes d'Âpregek - L'Anneau de Terre " .. yellow .. "[52, 70]" .. white .. ").",
    Note = "'Noxxion' est à " ..
        yellow .. "[2]" .. white .. ", 'Seigneur Vyletongue' est à " .. yellow .. "[5]" .. white .. ".",
    Rewards = {
        Text = "Récompense : Choisissez-en une",
        { id = 33863 }, -- Spiritwater Orb
        { id = 33864 }, -- Drape of Elusiveness
        { id = 33865 }, -- Tempestria's Crown
    }
}

--------------- Molten Core ---------------
kQuestInstanceData.MoltenCore = {
    Story =
    "Le Cœur du Magma se trouve tout au fond de Profondeurs de Rochenoire. Il est le cœur de Mont Rochenoire et l'endroit exact où, il y a longtemps, dans une tentative désespérée de renverser le cours de la guerre civile naine, l'empereur Thaurissan invoqua le seigneur élémentaire du feu, Ragnaros, dans le monde. Bien que le seigneur du feu soit incapable de s'éloigner du Cœur ardent, on croit que ses serviteurs élémentaires commandent les nains Marteau-du-Destin, qui sont en train de créer des armées en pierre vivante. Le lac en fusion où Ragnaros dort agit comme une faille reliant au plan du feu, permettant aux élémentaires malveillants de passer. Le principal parmi les agents de Ragnaros est Majordome Executus - car cet élémentaire rusé est le seul capable d'appeler le seigneur du feu de son sommeil.",
    Caption = "Cœur du Magma",
    Alliance = {},
    Horde = {}
}
kQuestInstanceData.MoltenCore.Alliance[1] = {
    Title = "Le Cœur du Magma",
    Id = 6822,
    Level = 60,
    Attain = 57,
    Aim =
    "Tuez 1 Seigneur du Feu, 1 Géant de lave, 1 Chien antique du Magma et 1 Surgisseur de lave, puis retournez voir le duc Hydraxis, en Azshara.",
    Location = "Duc Hydraxis (Azshara " .. yellow .. "79,73" .. white .. ")",
    Note = "Ce sont des non-boss à l'intérieur du Cœur du Magma.",
    Prequest = "Œil de l'Embraseur (" .. yellow .. "Pic de Blackrock supérieur" .. white .. ")", -- 6821",
    Folgequest = "Agent d'Hydraxis",
}
kQuestInstanceData.MoltenCore.Alliance[2] = {
    Title = "Les mains de l'ennemi",
    Id = 6824,
    Level = 60,
    Attain = 60,
    Aim = "Apportez les Mains de Lucifron, de Sulfuron, de Gehennas et de Shazzrah au duc Hydraxis, en Azshara.",
    Location = "Duc Hydraxis (Azshara " .. yellow .. "79,73" .. white .. ")",
    Note = "Lucifron se trouve à " .. yellow .. "[2]" .. white ..
        ", Sulfuron se trouve à " .. yellow .. "[8]" .. white .. " et Shazzrah se trouve à " .. yellow .. "[6]" .. white .. ".",

    Prequest = "Agent d'Hydraxis",
    Folgequest = "Récompense d'un Héros",
}
kQuestInstanceData.MoltenCore.Alliance[3] = {
    Title = "Tonneraan le Cherchevent",
    Id = 7786,
    Level = 60,
    Attain = 60,
    Aim =
    "Pour libérer Tonneraan le Cherchevent de sa prison, vous devez présenter au Généralissime Demitrian les moitiés droite et gauche des Liens du Cherchevent, 10 Barres d'élémentium enchantées, et l'Essence du seigneur du Feu, en Silithus.",
    Location = "Grand Seigneur Demitrian (Silithus " .. yellow .. "22,9" .. white .. ")",
    Note =
        "Fait partie de la quête de la Fureur-des-Dieux, Lame Bénie du Chercheur de Vent. Elle commence après avoir obtenu soit le Lien gauche ou droit du Chercheur de Vent auprès de Garr à " ..
        yellow ..
        "[4]" ..
        white ..
        " ou Baron Geddon à " ..
        yellow ..
        "[6]" ..
        white ..
        ". Ensuite, parlez au Grand Seigneur Demitrian pour commencer la suite de quêtes. L'Essence du Seigneur du Feu tombe de Ragnaros à " ..
        yellow .. "[10]" ..
        white ..
        ". Après la remise de cette partie, le Prince Thunderaan est invoqué et vous devez le tuer. C'est un boss de raid pour 40 joueurs.",
    Prequest = "Examinez le Récipient",
    Folgequest = "Lève-toi, Fureur-des-Dieux !",
}
kQuestInstanceData.MoltenCore.Alliance[4] = {
    Title = "Un contrat contraignant",
    Id = 7604,
    Level = 60,
    Attain = 60,
    Aim =
    "Apportez le Contrat de la Confrérie du thorium à Lokhtos Sombrescompte, si vous voulez recevoir les plans du marteau de sulfuron.",
    Location = "Lokhtos Négociant Sombre (Profondeurs de Rochenoire " .. yellow .. "[15]" .. white .. ")",
    Note =
        "Vous avez besoin d'un Lingot de Sulfuron pour obtenir le contrat de Lokhtos. Ils tombent de Golemagg l'Incinérateur dans le Cœur du Magma à " ..
        yellow .. "[7]" .. white .. ".",
    Rewards = {
        Text = "Récompense :",
        { id = 18592 }, --Plans: Sulfuron Hammer Pattern
    }
}
kQuestInstanceData.MoltenCore.Alliance[5] = {
    Title = "La feuille ancienne",
    Id = 7632,
    Level = 60,
    Attain = 60,
    Aim = "Trouvez le propriétaire de la Feuille ancienne pétrifiée. Bonne chance, vous, le monde est vaste.",
    Location = "Ancienne Feuille Pétrifiée (objets trouvés dans la Cache du Seigneur du Feu " .. yellow .. "[9]" .. white .. ")",
    Note = "S’insinue en Vartrus l’Ancien à (Felwood - Bois d’Irontree " .. yellow .. "49,24" .. white .. ").",
    Folgequest = "Lamina ancienne enveloppée de tendons (" .. yellow .. "Azuregos" .. white .. ")", -- 7634",
}
kQuestInstanceData.MoltenCore.Alliance[6] = {
    Title = "Le seul remède",
    Id = 8620,
    Level = 60,
    Attain = 60,
    Aim =
    "Retrouver les 8 chapitres perdus du « Draconique pour les nuls » et les combiner avec la Reliure magique, puis ramener l'exemplaire réparé du « Draconique pour les nuls, volume II » à Narain Divinambolesque, en Tanaris.",
    Location = "Narain Soothfancy (Tanaris " .. yellow .. "65,18" .. white .. ")",
    Note = "Une seule personne peut piller le chapitre. Draconic pour les Nuls VIII (tombe de Ragnaros " ..
        yellow .. "[10]" .. white .. ")",
    Prequest = "Leurre !",
    Folgequest =
    "Les Bonnes et Mauvaises Nouvelles (Vous devez avoir complété les chaînes de quêtes Stewvul, Ex-B.F.F. et Ne Me Demandez Jamais Mes Affaires)",
    Rewards = {
        Text = "Récompense :",
        { id = 21517 }, --Gnomish Turban of Psychic Might Head, Cloth
    }
}
kQuestInstanceData.MoltenCore.Alliance[7] = {
    Title = "Des lunettes d'observation ? Aucun problème !",
    Id = 8578,
    Level = 60,
    Attain = 60,
    Aim = "Retrouver les Lunettes de divination de Narain et les rapporter à Narain Divinambolesque en Tanaris.",
    Location = "Narain Soothfancy (Tanaris " .. yellow .. "65,18" .. white .. ")",
    Note = "Des butin du boss dans Cœur du Magma.",
    Prequest = "Stewvul, Ex-B.F.F.",
    Folgequest =
    "La bonne nouvelle et la mauvaise nouvelle (À terminer Draconic pour les Nuls et Ne jamais me demander sur mes chaînes de quêtes commerciales)",
    Rewards = {
        Text = "Récompense :",
        { id = 18253, quantity = 3 }, --Major Rejuvenation Potion Potion
    }
}
kQuestInstanceData.MoltenCore.Alliance[8] = {
    Servers = { AtlasCFM.Server.TURTLE1 },
    Title = "Purgation des flammes",
    Id = 41965,
    Level = 60,
    Attain = 60,
    Aim =
    "Pour fabriquer la torche purificatrice, Gorn Un Œil dans les tunnels Grumegueules au sud de Reflet-de-Lune a besoin d’une Flamme Purgante et de troncs de la Forêt des Étoiles.",
    Location = "Gorn Un-Œil (Tunnels Grumegueules " .. yellow .. "30, 64" .. white .. ")",
    Note = "Demande de départ à Nathok (Azshara " ..
        yellow .. "39, 20" .. white .. "). « Flamme purgante » tombe de « Ragnaros » " .. yellow .. "[12]" .. white .. ".",
    Prequest = "Pas seul ->> enseveli dans des ruines anciennes",
    Folgequest = "Peroth’arn, Héraut du Cauchemar",
    Rewards = {
        Text = "Récompense :",
        { id = 55469 }, --Torch of Purifying Embers
    }
}
for i = 1, 8 do
    kQuestInstanceData.MoltenCore.Horde[i] = kQuestInstanceData.MoltenCore.Alliance[i]
end

--------------- Naxxramas ---------------
kQuestInstanceData.Naxxramas = {
    Story =
    "Flottant au-dessus des Terres de la Peste, la nécropole connue sous le nom de Naxxramas sert de siège à l’un des officiers les plus puissants du Roi Liche, le redouté liche Kel’Thuzad. Les horreurs du passé et de nouvelles terreurs encore à déchaîner s’accumulent à l’intérieur de la nécropole alors que les serviteurs du Roi Liche préparent leur assaut. Bientôt, le Fléau marchera à nouveau...",
    Caption = "Naxxramas",
    Alliance = {},
    Horde = {}
}
kQuestInstanceData.Naxxramas.Alliance[1] = {
    Title = "La chute de Kel'Thuzad",
    Id = 9120,
    Level = 60,
    Attain = 60,
    Aim = "Apportez le Phylactère de Kel'Thuzad à la chapelle de l'Espoir de Lumière dans les Maleterres de l'Est.",
    Location = "Kel’Thuzad (Naxxramas " .. yellow .. "Vert 2" .. white .. ")",
    Note = "Père Inigo Montoy (Terres de la Peste de l’Est - Chapelle de l’Espoir de la Lumière " .. yellow .. "81,58" .. white .. ")",
    Rewards = {
        Text = "Récompense : Choisissez-en une",
        { id = 23206 }, --Mark of the Champion Trinket
        { id = 23207 }, --Mark of the Champion Trinket
    }
}
kQuestInstanceData.Naxxramas.Alliance[2] = {
    Title = "C'est tout ce que j'ai à mon répertoire...",
    Id = 9232,
    Level = 60,
    Attain = 60,
    Aim =
    "L'artisan Wilhelm de la chapelle de l'Espoir de Lumière, dans les Maleterres de l'Est, veut 2 Runes de givre, 2 Essences d'eau, 2 Saphirs bleus et 30 pièces d'or.",
    Location = "Artisan Wilhelm (Terres de la Peste de l’Est - Chapelle de l’Espoir de la Lumière " .. yellow .. "81,60" .. white .. ")",
    Note = "Les Runes de Gel viennent des Haches Impies dans Naxxramas.",
    Rewards = {
        Text = "Récompense : Choisissez-en une",
        { id = 22700 }, --Glacial Leggings Legs, Cloth
        { id = 22699 }, --Icebane Leggings Legs, Plate
        { id = 22702 }, --Icy Scale Leggings Legs, Mail
        { id = 22701 }, --Polar Leggings Legs, Leather
    }
}
kQuestInstanceData.Naxxramas.Alliance[3] = {
    Title = "Les échos de la guerre",
    Id = 9033,
    Level = 60,
    Attain = 60,
    Aim =
    "Le commandant Eligor Portelaube, de la chapelle de l'Espoir de Lumière dans les Maleterres de l'Est, veut que vous tuiez 5 Monstruosités vivantes, 5 Gargouilles peau de pierre, 8 Capitaines des chevaliers de la mort et 3 Traque-venin.",
    Location = "Commandant Eligor Dawnbringer (Terres de la Peste de l’Est - Chapelle de l’Espoir de la Lumière " ..
        yellow .. "82,58" .. white .. ")",
    Note =
    "Les monstres de cette quête sont des monstres inutiles au début de chaque aile de Naxxramas. Cette quête est un prérequis pour les quêtes d’armure de niveau 3.",
    Prequest = "La Citadelle de la Redoutable - Naxxramas",
}
kQuestInstanceData.Naxxramas.Alliance[4] = {
    Title = "Le destin de Ramaladni",
    Id = 9229,
    Level = 60,
    Attain = 60,
    Aim = "Entrez dans Naxxramas et découvrez le Destin de Ramaladni.",
    Location = "Korfax, Champion de la Lumière (Terres de la Peste de l’Est - Chapelle de l’Espoir de la Lumière " ..
        yellow .. "82,58" .. white .. ")",
    Note = "Un anneau pour cette quête déposera un monstres aléatoire à Naxxramas. Tous ceux qui ont la quête peuvent le récupérer.",
    Folgequest = "La Griffe Glacée de Ramaladni",
}
kQuestInstanceData.Naxxramas.Alliance[5] = {
    Title = "Emprise de glace de Ramaladni",
    Id = 9230,
    Level = 60,
    Attain = 60,
    Aim =
    "Korfax, à la chapelle de l'Espoir de Lumière dans les Maleterres de l'Est, veut que vous lui rameniez 1 Rune de givre, 1 Saphir bleu et 1 Barre d'arcanite.",
    Location = "Korfax, Champion de la Lumière (Terres de la Peste de l’Est - Chapelle de l’Espoir de la Lumière " ..
        yellow .. "82,58" .. white .. ")",
    Note = "Les Runes de Gel viennent des Haches Impies dans Naxxramas.",
    Prequest = "Le destin de Ramaladni",
    Rewards = {
        Text = "Récompense :",
        { id = 22707 }, --Ramaladni's Icy Grasp Ring
    }
}
for i = 1, 5 do
    kQuestInstanceData.Naxxramas.Horde[i] = kQuestInstanceData.Naxxramas.Alliance[i]
end

--------------- Onyxias Lair ---------------
kQuestInstanceData.OnyxiasLair = {
    Story =
    "Onyxia est la fille du puissant dragon Deathwing, et la sœur du malveillant Nefarion Seigneur de la Flèche Rocherne. On dit qu’Onyxia prend plaisir à corrompre les races mortelles en s’immisçant dans leurs affaires politiques. À cette fin, on pense qu’elle prend diverses formes humanoïdes et utilise son charme et son pouvoir pour influencer des affaires délicates entre les différentes races. Certains pensent qu’Onyxia a même adopté un alias autrefois utilisé par son père – le titre de Président de la Maison Royale. Lorsqu’elle ne s’immisce pas dans les affaires mortelles, Onyxia réside dans une grotte enflammée sous le Dragonmurk, un marais lugubre situé dans le Marais de la Poussière. Là, elle est gardée par ses semblables, les membres restants de la insidieuse Fuite du Dragon Noir.",
    Caption = "Tanière d’Onyxias",
    Alliance = {},
    Horde = {}
}
kQuestInstanceData.OnyxiasLair.Alliance[1] = {
    Title = "Forger Quel'Serrar",
    Id = 7509,
    Level = 60,
    Attain = 60,
    Aim =
    "Vous devez amener Onyxia à cracher le feu sur la Lame ancienne brute. Lorsque ce sera fait, ramassez la Lame ancienne chauffée. Attention, elle ne restera pas chaude éternellement. Le temps est très important.\n\nAvant de revenir me voir, il vous faudra tuer la bête et plonger la Lame ancienne chauffée dans son cadavre.\n\nSi vous y parvenez, Quel'Serrar sera à vous.",
    Location = "Gardien du savoir Lydros (Hache-tripes - Ouest ou Nord " .. yellow .. "[1] Bibliothèque" .. white .. ")",
    Note =
    "Déposez l’épée devant Onyxia quand elle est à 10 % à 15 % de santé. Elle devra respirer dessus et la chauffer. Quand Onyxia meurt, reprenez l’épée, cliquez sur son cadavre et utilisez l’épée. Ensuite, vous êtes prêt à remettre la quête.",
    Prequest = "Le Compendium de Foror (" .. yellow .. "Hache-tripes Ouest" .. white .. ") -> La Forge de Quel’Serrar", -- 7507 -> 7508",
    Rewards = {
        Text = "Récompense :",
        { id = 18348 }, --Quel'Serrar Main Hand, Sword
    }
}
kQuestInstanceData.OnyxiasLair.Alliance[2] = {
    Title = "Le seul remède",
    Id = 8620,
    Level = 60,
    Attain = 60,
    Aim =
    "Retrouver les 8 chapitres perdus du « Draconique pour les nuls » et les combiner avec la Reliure magique, puis ramener l'exemplaire réparé du « Draconique pour les nuls, volume II » à Narain Divinambolesque, en Tanaris.",
    Location = "Narain Soothfancy (Tanaris " ..
        yellow ..
        "65, 18" .. white .. ")" .. "Draconic pour les Nuls (butin d’Onyxia " .. yellow .. "[3]" .. white .. ")",
    Note = "Une seule personne peut piller le chapitre. Draconic pour les Nuls VI (butin d’Onyxia " ..
        yellow .. "[3]" .. white .. ")",
    Prequest = "Leurre !",
    Folgequest =
    "Les Bonnes et Mauvaises Nouvelles (Vous devez avoir complété les chaînes de quêtes Stewvul, Ex-B.F.F. et Ne Me Demandez Jamais Mes Affaires)",
    Rewards = {
        Text = "Récompense :",
        { id = 21517 }, --Gnomish Turban of Psychic Might Head, Cloth
    }
}
kQuestInstanceData.OnyxiasLair.Alliance[3] = {
    Title = "Victoire pour l'Alliance !",
    Id = 7495,
    Level = 60,
    Attain = 60,
    Aim = "Apportez la Tête d'Onyxia au roi Varian Wrynn à Hurlevent.",
    Location = "Tête d’Onyxia (chutes d’Onyxia " .. yellow .. "[3]" .. white .. ")",
    Note = "Le Haut-seigneur Bolvar Fordragon se trouve à (Hurlevent - Donjon de Hurlevent " ..
        yellow ..
        "78,20" ..
        white ..
        "). Une seule personne dans le raid peut récupérer cet objet et la quête ne peut être réalisée qu'une seule fois.\nLes récompenses listées concernent la suite.",
    Folgequest = "Célébrer les bons moments",
    Rewards = {
        Text = "Récompense : Choisissez-en une",
        { id = 18406 }, --Onyxia Blood Talisman Trinket
        { id = 18403 }, --Dragonslayer's Signet Ring
        { id = 18404 }, --Onyxia Tooth Pendant Neck
    }
}
kQuestInstanceData.OnyxiasLair.Horde[1] = kQuestInstanceData.OnyxiasLair.Alliance[1]
kQuestInstanceData.OnyxiasLair.Horde[2] = kQuestInstanceData.OnyxiasLair.Alliance[2]
kQuestInstanceData.OnyxiasLair.Horde[3] = createInheritedQuest(
    kQuestInstanceData.OnyxiasLair.Alliance[3],
    {
        Title = "Victoire pour la Horde !",
        Id = 7490,
        Aim = "Apportez la Tête d'Onyxia à Garrosh à Orgrimmar.",
        Note = "Thrall se trouve à (Orgrimmar - Vallée de la Sagesse " ..
            yellow ..
            "31, 37" ..
            white ..
            "). Une seule personne dans le raid peut récupérer cet objet et la quête ne peut être réalisée qu'une seule fois.\nLes récompenses listées concernent la suite.",
        Folgequest = "Pour que tous voient",
    }
)

--------------- Razorfen Downs ---------------
kQuestInstanceData.RazorfenDowns = {
    Story =
    "Fabriqué à partir des mêmes puissantes lianes que Razorfen Kraul, Razorfen Downs est la capitale traditionnelle de la race des quillboars. Le labyrinthe étendu et couvert de ronces abrite une véritable armée de quillboars loyaux ainsi que leurs grands prêtres - la tribu Death's Head. Récemment, cependant, une ombre menaçante est tombée sur le repaire rudimentaire. Des agents de la Flétrissure des morts-vivants - dirigés par le lich Amnennar l'Apporteur de Froid - ont pris contrôle de la race des quillboars et ont transformé le labyrinthe de ronces en bastion de puissance des morts-vivants. Maintenant, les quillboars livrent un combat désespéré pour récupérer leur ville bien-aimée avant qu'Amnennar n'étende son contrôle à travers les Tarides.",
    Caption = "Souilles de Tranchebauge",
    Alliance = {},
    Horde = {}
}
kQuestInstanceData.RazorfenDowns.Alliance[1] = {
    Title = "L'hôte du mal",
    Id = 6626,
    Level = 35,
    Attain = 28,
    Aim =
    "Tuer 8 Gardes de guerre Tranchebauge, 8 Tisseurs d'épines Tranchebauge et 8 Sectateur de la Tête de mort, puis retourner voir Myriam Chantelune, à l'entrée des Souilles de Tranchebauge.",
    Location = "Myriam Chante-Lune (Les Tarides " .. yellow .. "49,94" .. white .. ")",
    Note = "Vous pouvez trouver les monstres et le donneur de quête dans la zone juste avant l'entrée de l'instance.",
}
kQuestInstanceData.RazorfenDowns.Alliance[2] = {
    Title = "L'extinction de l'idole",
    Id = 3525,
    Level = 37,
    Attain = 32,
    Aim =
    "Escorter Belnistrasz jusqu'à l'Idole des hurans dans les Souilles de Tranchebauge.\n\nProtéger Belnistrasz tandis qu'il exécute le rituel pour arrêter l'idole.",
    Location = "Belnistrasz (Razorfen Downs " .. yellow .. "[2]" .. white .. ")",
    Note =
    "La pré-quête consiste simplement à accepter de l'aider. Plusieurs monstres apparaissent et attaquent Belnistrasz pendant qu’il tente de désactiver l’idole. Après avoir terminé la quête, vous pouvez la remettre au brasier devant l'idole.",
    Prequest = "Fléau des Downs",
    Rewards = {
        Text = "Récompense :",
        { id = 10710 }, --Dragonclaw Ring Ring
    }
}
kQuestInstanceData.RazorfenDowns.Alliance[3] = {
    Title = "Apportez la Lumière",
    Id = 3636,
    Level = 42,
    Attain = 39,
    Aim = "Tuer Amnennar le Porte-froid, aux Souilles de Tranchebauge, pour l'Archevêque Benedictus.",
    Location = "Archevêque Bendictus (Hurlevent - Cathédrale de la Lumière " .. yellow .. "39,27" .. white .. ")",
    Note = "Amnennar l'Apporteur de Froid est le dernier boss de Razorfen Downs. Vous pouvez le trouver à " ..
        yellow .. "[6]" .. white .. ".",
    Rewards = {
        Text = "Récompenses :",
        { id = 10823 }, --Vanquisher's Sword One-Hand, Sword
        { id = 10824 }, --Amberglow Talisman Neck
    }
}
kQuestInstanceData.RazorfenDowns.Horde[1] = kQuestInstanceData.RazorfenDowns.Alliance[1]
kQuestInstanceData.RazorfenDowns.Horde[2] = {
    Title = "Une alliance impie",
    Id = 6521,
    Level = 36,
    Attain = 28,
    Aim = "Apporter la Tête de l'Ambassadeur Malcin à Bragor Poing-de-sang, à Fossoyeuse.",
    Location = "Varimathras (Fossoyeuse - Quartier Royal " .. yellow .. "56,92" .. white .. ")",
    Note =
        "La quête précédente peut être obtenue auprès du dernier boss de Razorfen Kraul. Vous trouvez Malcin à l'extérieur (Les Tarides " ..
        yellow .. "48,92" .. white .. ").",
    Prequest = "Une alliance impie",
    Rewards = {
        Text = "Récompense : Choisissez-en une",
        { id = 17039 }, --Skullbreaker Main Hand, Mace
        { id = 17042 }, --Nail Spitter Gun
        { id = 17043 }, --Zealot's Robe Chest, Cloth
    }
}
kQuestInstanceData.RazorfenDowns.Horde[3] = {
    Title = "L'extinction de l'idole",
    Id = 3525,
    Level = 37,
    Attain = 32,
    Aim =
    "Escorter Belnistrasz jusqu'à l'Idole des hurans dans les Souilles de Tranchebauge.\n\nProtéger Belnistrasz tandis qu'il exécute le rituel pour arrêter l'idole.",
    Location = "Belnistrasz (Razorfen Downs " .. yellow .. "[2]" .. white .. ")",
    Note =
    "La pré-quête consiste simplement à accepter de l'aider. Plusieurs monstres apparaissent et attaquent Belnistrasz pendant qu’il tente de désactiver l’idole. Après avoir terminé la quête, vous pouvez la remettre au brasier devant l'idole.",
    Prequest = "Fléau des Downs",
    Rewards = {
        Text = "Récompense :",
        { id = 10710 }, --Dragonclaw Ring Ring
    }
}
kQuestInstanceData.RazorfenDowns.Horde[4] = {
    Title = "L'anéantissement",
    Id = 3341,
    Level = 42,
    Attain = 37,
    Aim = "Andrew Brownell veut que vous tuiez Amnennar le Porte-froid et que vous lui rameniez son crâne.",
    Location = "Andrew Brownell (Fossoyeuse - Le Quartier de la Magie " .. yellow .. "72,32" .. white .. ")",
    Note = "Amnennar le Porte-Froid est le dernier boss de Mortemines. Vous pouvez le trouver à " ..
        yellow .. "[6]" .. white .. ".",
    Rewards = {
        Text = "Récompenses :",
        { id = 10823 }, --Vanquisher's Sword One-Hand, Sword
        { id = 10824 }, --Amberglow Talisman Neck
    }
}
kQuestInstanceData.RazorfenDowns.Horde[5] = {
    Servers = { AtlasCFM.Server.TURTLE1 },
    Title = "Les Pouvoirs Au-Delà",
    Id = 40995,
    Level = 44,
    Attain = 38,
    Aim = "Pénétrez dans Mortemines, tuez Amnennar le Porte-Froid " ..
        yellow ..
        "[6]" .. white .. " et récupérez son phylactère pour l'Évêque Noir Mordren à l'Église de Stillward à Gilnéas.",
    Location = "Évêque Noir Mordren (Gilnéas - Église de Stillward " .. yellow .. "57.7,39.6" .. white .. ")",
    Note = "La suite de quêtes commence avec la quête 'À travers la Grande Magie' auprès de l'Évêque Noir Mordren.\nAmnennar le Porte-Froid " ..
        yellow ..
        "[6]" .. white .. " lâche le Phylactère d'Obsidienne.\nVous obtiendrez la récompense en terminant la dernière quête de la chaîne.",
    Prequest = "À travers la Grande Magie -> Le Sceptre de Ravenwood",
    Folgequest = "La Pierre de Greymane " .. yellow .. "[Ville de Gilnéas]" .. white .. "-> Don de l'Évêque Noir", -- 40996, 40997",
    Rewards = {
        Text = "Récompense : Choisissez-en une",
        { id = 61660 }, --Garalon's Might Two-Hand, Sword
        { id = 61661 }, --Varimathras' Cunning Staff
        { id = 61662 }, --Stillward Amulet Neck
    }
}

--------------- Razorfen Kraul ---------------
kQuestInstanceData.RazorfenKraul = {
    Story =
    "Il y a dix mille ans - pendant la Guerre des Anciens, le puissant demi-dieu, Agamaggan, est venu combattre la Légion ardente. Bien que le sanglier colossal soit tombé au combat, ses actions ont aidé à sauver Azeroth de la ruine. Pourtant, avec le temps, dans les zones où son sang est tombé, de gigantesques vignes épineuses ont poussé de la terre. Les Quilboars - considérés comme les descendants mortels du puissant dieu, sont venus occuper ces régions et les tenir sacrées. Le cœur de ces colonies d'épines était connu sous le nom de Kraal de Tranchebauge. La grande masse du Kraal de Tranchebauge fut conquise par la vieille sorcière, Charlga Flanc-Razeur. Sous son règne, les Quilboars chamaniques lancent des attaques contre les tribus rivales ainsi que les villages de la Horde. Certains spéculent que Charlga aurait même négocié avec des agents du Fléau - alignant sa tribu sans méfiance avec les rangs des Morts-vivants pour un dessein insidieux.",
    Caption = "Kraal de Tranchebauge",
    Alliance = {},
    Horde = {}
}
kQuestInstanceData.RazorfenKraul.Alliance[1] = {
    Title = "Racines de feuillebleue",
    Id = 1221,
    Level = 26,
    Attain = 20,
    Aim =
    "Prenez une Caisse percée.\nPrenez un Bâton de commandement de Sniffetarin.\nLisez le Manuel d'utilisateur de Sniffetarin.\n\nAu Kraal de Tranchebauge, utilisez la Caisse pour invoquer un Ecureuil Sniffetarin et le Bâton de commandement pour lui ordonner de chercher les racines.\n\nRapportez 6 Racines de feuillebleue, le Bâton de commandement de Sniffetarin et la Caisse percée à Mebok Mizzyrix, à Cabestan.",
    Location = "Mebok Mizzyrix (Les Tarides - Port-Racine " .. yellow .. "62,37" .. white .. ")",
    Note = "La Caisse, le Bâton et le Manuel se trouvent tous près de Mebok Mizzyrix.",
    Rewards = {
        Text = "Récompense :",
        { id = 6755 }, --A Small Container of Gems Container
    }
}
kQuestInstanceData.RazorfenKraul.Alliance[2] = {
    Title = "Le déclin et la mort",
    Id = 1142,
    Level = 30,
    Attain = 25,
    Aim = "Trouver et rapporter le Pendentif de Treshala à Treshala Ruissefriche à Darnassus.",
    Location = "Heraltha Fallowbrook (Kraal de Tranchebauge " .. yellow .. "[8]" .. white .. ")",
    Note =
        "Le pendentif est une récompense aléatoire. Vous devez rapporter le pendentif à Treshala Fallowbrook à Darnassus - Terrasse des Commerçants (" ..
        yellow .. "69,67" .. white .. ").",
    Rewards = {
        Text = "Récompense : Choisissez-en une",
        { id = 6751 }, --Mourning Shawl Back
        { id = 6752 }, --Lancer Boots Feet, Leather
    }
}
kQuestInstanceData.RazorfenKraul.Alliance[3] = {
    Title = "Willix l'Importateur",
    Id = 1144,
    Level = 30,
    Attain = 23,
    Aim = "Escorter Willix l'Importateur jusqu'à la sortie du Kraal de Tranchebauge.",
    Location = "Willix l'Importateur (Kraal de Tranchebauge " .. yellow .. "[8]" .. white .. ")",
    Note =
    "Willix l'Importateur doit être escorté jusqu'à l'entrée de l'instance. La quête lui est remise une fois terminée.",
    Rewards = {
        Text = "Récompense : Choisissez-en une",
        { id = 6748 }, --Monkey Ring Ring
        { id = 6750 }, --Snake Hoop Ring
        { id = 6749 }, --Tiger Band Ring
    }
}
kQuestInstanceData.RazorfenKraul.Alliance[4] = {
    Title = "La mégère du Kraal",
    Id = 1101,
    Level = 34,
    Attain = 29,
    Aim = "Apporter le Médaillon de Trancheflanc à Falfindel Gardevoie à Thalanaar.",
    Location = "Falfindel Waywarder (Feralas - Thalanaar " .. yellow .. "89,46" .. white .. ")",
    Note = "Charlga Razorflank " .. yellow .. "[7]" .. white .. " lâche le Médaillon nécessaire pour cette quête.",
    Prequest = "Journal de Lonebrow",
    Rewards = {
        Text = "Récompense : 1 et 2 ou 3",
        { id = 4197 }, --Berylline Pads Shoulder, Cloth
        { id = 6742 }, --Stonefist Girdle Waist, Mail
        { id = 6725 }, --Marbled Buckler Shield
    }
}
kQuestInstanceData.RazorfenKraul.Alliance[5] = {
    Title = "Une cotte de mailles en acier trempé",
    Id = 1701,
    Level = 28,
    Attain = 20,
    Aim = "Réunir les matériaux dont Furen Barbe-longue a besoin et lui apporter à Hurlevent.",
    Location = "Furen Longbeard (Hurlevent - Quartier des nains " .. yellow .. "57,16" .. white .. ")",
    Note = red ..
        "Guerrier uniquement" ..
        white ..
        ": Vous obtenez la Fiole de Phlogiston auprès de Roogug à " ..
        yellow ..
        "[1]" ..
        white ..
        ".\nLa quête suivante est différente selon la race. Sang brûlant pour les Humains, Corail de Fer pour les Nains et les Gnomes et Coquilles brûlées par le soleil pour les Elfes de la Nuit.", -- 1705, 1710, 1708",
    Prequest = "Le Fabricant de Boucliers",
    Folgequest = "(Voir la note)",
}
kQuestInstanceData.RazorfenKraul.Horde[1] = kQuestInstanceData.RazorfenKraul.Alliance[1]
kQuestInstanceData.RazorfenKraul.Horde[2] = {
    Title = "Willix l'Importateur",
    Id = 1144,
    Level = 30,
    Attain = 23,
    Aim = "Escorter Willix l'Importateur jusqu'à la sortie du Kraal de Tranchebauge.",
    Location = "Willix l'Importateur (Kraal de Tranchebauge " .. yellow .. "[8]" .. white .. ")",
    Note =
    "Willix l'Importateur doit être escorté jusqu'à l'entrée de l'instance. La quête lui est remise une fois terminée.",
    Rewards = {
        Text = "Récompense : Choisissez-en une",
        { id = 6748 }, --Monkey Ring Ring
        { id = 6750 }, --Snake Hoop Ring
        { id = 6749 }, --Tiger Band Ring
    }
}
kQuestInstanceData.RazorfenKraul.Horde[3] = {
    Title = "Corvée de guano",
    Id = 1109,
    Level = 33,
    Attain = 30,
    Aim = "Apporter 1 tas de Guano du kraal au maître apothicaire Faranell à Fossoyeuse.",
    Location = "Maître Apothicaire Faranell (Fossoyeuse - L'Apothicarium " .. yellow .. "48,69 " .. white .. ")",
    Note = "Le Guano du Kraal est lâché par n'importe quelle chauve-souris trouvée dans l'instance.",
    Folgequest = "Cœurs de Zèle (" .. yellow .. "[Monastère écarlate]" .. white .. ")", -- 1113",
}
kQuestInstanceData.RazorfenKraul.Horde[4] = {
    Title = "Un destin funeste",
    Id = 1102,
    Level = 34,
    Attain = 29,
    Aim = "Apporter le Cœur de Trancheflanc à Cime-de-Pierre le Vieil, aux Pitons-du-Tonnerre.",
    Location = "Auld Stonespire (Thunder Bluff " .. yellow .. "36,59" .. white .. ")",
    Note = "Vous pouvez trouver Charlga Razorflank à " .. yellow .. "[7]" .. white .. ".",
    Rewards = {
        Text = "Récompense : Choisissez-en une",
        { id = 4197 }, --Berylline Pads Shoulder, Cloth
        { id = 6742 }, --Stonefist Girdle Waist, Mail
        { id = 6725 }, --Marbled Buckler Shield
    }
}
kQuestInstanceData.RazorfenKraul.Horde[5] = {
    Title = "Armure de brutalité",
    Id = 1838,
    Level = 30,
    Attain = 20,
    Aim = "Apportez à Thun'grim Mirefeu 15 Lingots de Fer cendré, 10 Azurites en poudre, 10 Barres de Fer et une Fiole de Phlogiston.",
    Location = "Thun'grim Firegaze (Les Tarides " .. yellow .. "57,30" .. white .. ")",
    Note = red ..
        "Guerrier uniquement" ..
        white ..
        ": Vous obtenez la Fiole de Phlogiston auprès de Roogug à " ..
        yellow .. "[1]" .. white .. ".\nTerminer cette quête vous permet de commencer quatre nouvelles quêtes auprès du même PNJ.",
    Prequest = "Parlez avec Thun'grim",
    Folgequest = "(Voir la note)",
}
kQuestInstanceData.RazorfenKraul.Horde[6] = {
    Servers = { AtlasCFM.Server.TURTLE1 },
    Title = "Cœur de Ronce Corrompu",
    Id = 41758,
    Level = 30,
    Attain = 20,
    Aim =
    "Détruisez l'incarnation vivante de la corruption naturelle dans les profondeurs de Razorfen Kraul, et apportez le Cœur de Ronce Corrompu à Kym Wildmane à Hautebrande.",
    Location = "Kym Wildmane (Thunder Bluff - La Montée des Anciens " .. yellow .. "77,29" .. white .. ")",
    Note = "Tainted Brambleheart est déposé par Rotthorn, situé à " .. yellow .. "[5]|r.",
    Rewards = {
        Text = "Récompense : Choisissez-en une",
        { id = 41854 }, --Wildbranch Leggings, Cloth
        { id = 41855 }, --Fenweave Gloves, Mail
    }
}

--------------- SM: Library ---------------
kQuestInstanceData.ScarletMonasteryLibrary = {
    Story =
    "Le monastère fut autrefois un fier bastion de la prêtrise de Lordaeron – un centre d’apprentissage et d’illumination. Avec l’essor du Fléau des morts-vivants pendant la Troisième Guerre, le paisible monastère fut transformé en bastion de la fanatique Croisade Écarlate. Les Croisés sont intolérants envers toutes les races non humaines, quelle que soit leur alliance ou affiliation. Ils croient que tous les étrangers sont de potentiels porteurs de la peste des morts-vivants – et doivent être détruits. Les rapports indiquent que les aventuriers entrant dans le monastère sont contraints de faire face à la Commandante Écarlate Mograine – qui commande une grande garnison de guerriers fanatiquement dévoués. Cependant, le véritable maître du monastère est la Grande Inquisitrice Whitemane – une prêtresse redoutable qui possède la capacité de ressusciter les guerriers tombés pour combattre en son nom.",
    Caption = "Monastère Scarlet : Bibliothèque",
    Alliance = {},
    Horde = {}
}
kQuestInstanceData.ScarletMonasteryLibrary.Alliance[1] = {
    Title = "Au nom de la Lumière",
    Id = 1053,
    Level = 40,
    Attain = 34,
    Aim =
    "Tuer la Grande inquisitrice Blanchetête, Mograine le Commandant de la Croisade, Hérode le Champion de la Croisade et le Maître-chien Loksey, et retourner faire un rapport à Raleigh le Dévot à Austrivage.",
    Location = "Raleigh le Dévot (Hillsbrad Foothills - Southshore " .. yellow .. "51,58" .. white .. ")",
    Note = "Cette ligne de quêtes commence à Frère Crowley avec la quête « Frère Anton » dans Hurlevent - Cathédrale de la Lumière (" ..
        yellow ..
        "42,24" ..
        white ..
        "). \nVous pouvez trouver la Grande Inquisitrice Whitemane et la Commandante Écarlate Mograine à " ..
        yellow .. "SM : Cathédrale [2]" .. white .. ", Hérode à " .. yellow ..
        "SM : Armurerie [1]" .. white .. " et Maître des Chiens Loksey à " .. yellow .. "SM : Bibliothèque [1]" .. white .. ".",
    Prequest = "Frère Anton - > sur le Chemin Écarlate",
    Rewards = {
        Text = "Récompense :",
        { id = 6829 },  --Sword of Serenity One-Hand, Sword
        { id = 6830 },  --Bonebiter Two-Hand, Axe
        { id = 6831 },  --Black Menace One-Hand, Dagger
        { id = 11262 }, --Orb of Lorica Held In Off-hand
    }
}
kQuestInstanceData.ScarletMonasteryLibrary.Alliance[2] = {
    Title = "Mythologie des titans",
    Id = 1050,
    Level = 38,
    Attain = 28,
    Aim = "Reprendre « la Mythologie des titans » au Monastère et le rapporter à la Bibliothécaire Mae Blêmepoussière à Forgefer.",
    Location = "Bibliothécaire Mae Paledust (Forge de Fer - Salle des Explorateurs " .. yellow .. "74,12" .. white .. ")",
    Note = "Le livre est posé par terre, à gauche d’un des couloirs menant à l’Arcaniste Doan (" ..
        yellow .. "[2]" .. white .. ").",
    Rewards = {
        Text = "Récompense :",
        { id = 7746 }, --Explorers' League Commendation Neck
    }
}
kQuestInstanceData.ScarletMonasteryLibrary.Alliance[3] = {
    Title = "Rituels du Pouvoir",
    Id = 1951,
    Level = 40,
    Attain = 30,
    Aim = "Apportez le livre des « Rituels du pouvoir » à Tabetha dans le marécage d'Âprefange.",
    Location = "Tabetha (Marais des Chagrins " .. yellow .. "43,57" .. white .. ")",
    Note = red ..
        "Mage seulement" ..
        white ..
        ": Vous pouvez trouver le livre dans le dernier couloir menant à l’Arcaniste Doan (" .. yellow .. "[2]" .. white .. ").",
    Prequest = "Obtenez le scoop",
    Folgequest = "Baguette du Mage",
}
kQuestInstanceData.ScarletMonasteryLibrary.Horde[1] = {
    Title = "Des cœurs zélés",
    Id = 1113,
    Level = 33,
    Attain = 30,
    Aim = "Le maître apothicaire Faranell, à Fossoyeuse, veut 20 Cœurs zélés.",
    Location = "Maître Apothicaire Faranell (Fossoyeuse - L'Apothicarium " .. yellow .. "48,69" .. white .. ")",
    Note = "Tous les monstres du Monastère Écarlate laissent tomber des Cœurs de Zélam.",
    Prequest = "Y vais, j’y vais, guano ! (" .. yellow .. "[Razorfen Kraul]" .. white .. ")", -- 1109",
}
kQuestInstanceData.ScarletMonasteryLibrary.Horde[2] = {
    Title = "Au monastère Écarlate",
    Id = 1048,
    Level = 42,
    Attain = 33,
    Aim =
    "Tuer la grande inquisitrice Blanchetête, le commandant Mograine de la Croisade, le champion Hérode et le maître-chien Loksey, et retourner faire son rapport à Varimathras à Fossoyeuse.",
    Location = "Varimathras (Fossoyeuse - Quartier Royal " .. yellow .. "56,92" .. white .. ")",
    Note = "Vous pouvez trouver l'Inquisiteur suprême Whitemane et le Commandant écarlate Mograine à " ..
        yellow .. "SM : Cathédrale [2]" .. white .. ", Hérode à " .. yellow ..
        "SM : Armurerie [1]" .. white .. " et Maître des Chiens Loksey à " .. yellow .. "SM : Bibliothèque [1]" .. white .. ".",
    Rewards = {
        Text = "Récompense : Choisissez-en une",
        { id = 6802 },  --Sword of Omen One-Hand, Sword
        { id = 6803 },  --Prophetic Cane Held In Off-hand
        { id = 10711 }, --Dragon's Blood Necklace Neck
    }
}
kQuestInstanceData.ScarletMonasteryLibrary.Horde[3] = {
    Title = "Compendium des Déchus",
    Id = 1049,
    Level = 38,
    Attain = 28,
    Aim =
    "Trouver le « Compendium des Déchus » au Monastère dans les Clairières de Tirisfal et retourner voir le Sage Recherche-la-Vérité aux Pitons-du-Tonnerre.",
    Location = "Érudit Chercheur de Vérité (Orgrimmar " .. yellow .. "34,47" .. white .. ")",
    Note = "Vous pouvez trouver le livre dans la section Bibliothèque du Monastère écarlate.",
    Rewards = {
        Text = "Récompense : Choisissez-en une",
        { id = 7747 },  --Vile Protector Shield
        { id = 17508 }, --Forcestone Buckler Shield
        { id = 7749 },  --Omega Orb Held In Off-hand
    }
}
kQuestInstanceData.ScarletMonasteryLibrary.Horde[4] = {
    Title = "L'épreuve de la Connaissance",
    Id = 1160,
    Level = 36,
    Attain = 25,
    Aim = "Trouver « Les commencements de la menace des morts-vivants » et le rapporter à Parqual Fintallas à Fossoyeuse.",
    Location = "Parqual Fintallas (Fossoyeuse - L'Apothicarium " .. yellow .. "57,65" .. white .. ")",
    Note = "La suite de quêtes commence chez Dorn Traqueur de Plaines avec la quête 'Épreuve de foi' (Mille Pointes " ..
        yellow .. "53,41" .. white .. "). Vous pouvez trouver le livre dans la Bibliothèque du Monastère écarlate.",
    Prequest = "Épreuve de foi -> Épreuve du savoir",
    Folgequest = "Épreuve du savoir",
}
kQuestInstanceData.ScarletMonasteryLibrary.Horde[5] = {
    Title = "Rituels du Pouvoir",
    Id = 1951,
    Level = 40,
    Attain = 30,
    Aim = "Apportez le livre des « Rituels du pouvoir » à Tabetha dans le marécage d'Âprefange.",
    Location = "Tabetha (Marais des Chagrins " .. yellow .. "43,57" .. white .. ")",
    Note = red ..
        "Mage seulement" ..
        white ..
        ": Vous pouvez trouver le livre dans le dernier couloir menant à l’Arcaniste Doan (" .. yellow .. "[2]" .. white .. ").",
    Prequest = "Obtenez le scoop",
    Folgequest = "Baguette du Mage",
}

--------------- SM: Armory ---------------
kQuestInstanceData.ScarletMonasteryArmory = {
    Story = kQuestInstanceData.ScarletMonasteryLibrary.Story,
    Caption = "Monastère écarlate : Armurerie",
    Alliance = {},
    Horde = {}
}
kQuestInstanceData.ScarletMonasteryArmory.Alliance[1] = kQuestInstanceData.ScarletMonasteryLibrary.Alliance[1]
kQuestInstanceData.ScarletMonasteryArmory.Horde[1] = kQuestInstanceData.ScarletMonasteryLibrary.Horde[1]
kQuestInstanceData.ScarletMonasteryArmory.Horde[2] = kQuestInstanceData.ScarletMonasteryLibrary.Horde[2]
kQuestInstanceData.ScarletMonasteryArmory.Horde[3] = {
    Servers = { AtlasCFM.Server.TURTLE1 },
    Title = "Évoquant l'acier",
    Id = 41368,
    Level = 39,
    Attain = 33,
    Aim = "Tuez le intendant d'armurerie Daghelm et ramenez le journal de Basil à celui-ci à Fossoyeuse.",
    Location = "Basil Frye (Fossoyeuse " .. yellow .. "60, 29" .. white .. ")",
    Note = "Butin de l'intendant d'armurerie Daghelm [2].",
    Rewards = {
        Text = "Récompense : Choisissez-en une",
        { id = 7964 }, --Solid Sharpening Stone Enchant
        { id = 7965 }, --Solid Weightstone Enchant
    }
}

--------------- SM: Cathedral ---------------
kQuestInstanceData.ScarletMonasteryCathedral = {
    Story = kQuestInstanceData.ScarletMonasteryLibrary.Story,
    Caption = "Monastère écarlate : Cathédrale",
    Alliance = {},
    Horde = {}
}
kQuestInstanceData.ScarletMonasteryCathedral.Alliance[1] = kQuestInstanceData.ScarletMonasteryLibrary.Alliance[1]
kQuestInstanceData.ScarletMonasteryCathedral.Alliance[2] = {
    Servers = { AtlasCFM.Server.TURTLE1 },
    Title = "L'Orbe de Kaladus",
    Id = 40233,
    Level = 38,
    Attain = 30,
    Aim =
    "Pénétrez dans le Monastère écarlate et trouvez l'Orbe de Kaladus, récupérez-le et retournez auprès du Paladin de garde Janathos à la Forteresse de Sorrowguard.",
    Location = "Paladin de garde Janathos (Marais des Chagrins - Forteresse de Sorrowguard " .. yellow .. "2,51" .. white .. ")",
    Note = "Un coffre en bois ancien contient l'objet. Vous pouvez trouver l'Orbe de Kaladus dans la seconde chambre, à gauche de " ..
        yellow .. "[2]" .. white .. ".",
    Prequest = "Contes du passé -> Le Tome oublié -> Retourner à Janathos",
    Rewards = {
        Text = "Récompense : Choisissez-en une",
        { id = 60316 }, --Truthkeeper Mantle Shoulder, Plate
        { id = 60317 }, --Lightgraced Mallet Main Hand, Mace
        { id = 60318 }, --Sorrowguard Clutch Waist, Leather
    }
}
kQuestInstanceData.ScarletMonasteryCathedral.Alliance[3] = {
    Servers = { AtlasCFM.Server.TURTLE1 },
    Title = "Corruption écarlate",
    Id = 40935,
    Level = 44,
    Attain = 35,
    Aim = "Découvrez la vérité sur le destin de l'Inquisiteur suprême Fairbanks " ..
        yellow .. "[1]" .. white .. " pour le Frère Elias à la Taverne Shademore à Gilneas. Inquisiteur suprême Fairbanks tué",
    Location = "Frère Elias <Émissaire de la Croisade écarlate> (Gilneas - Ruines de Greyshire - Taverne Shademore " ..
        yellow .. "[33.6,54.1]" .. white .. ", 2ème étage.)",
    Note = "Alliés contre les morts-vivants commence avec le même PNJ.",
    Prequest = "Alliés contre les morts-vivants",
    Rewards = {
        Text = "Récompense :",
        { id = 61478 }, --Ring of Holy Sacrement Ring
    }
}
kQuestInstanceData.ScarletMonasteryCathedral.Horde[1] = kQuestInstanceData.ScarletMonasteryLibrary.Horde[1]
kQuestInstanceData.ScarletMonasteryCathedral.Horde[2] = kQuestInstanceData.ScarletMonasteryLibrary.Horde[2]

--------------- SM: Graveyard ---------------
kQuestInstanceData.ScarletMonasteryGraveyard = {
    Story = kQuestInstanceData.ScarletMonasteryLibrary.Story,
    Caption = "Monastère écarlate : Cimetière",
    Alliance = {},
    Horde = {}
}
kQuestInstanceData.ScarletMonasteryGraveyard.Horde[1] = kQuestInstanceData.ScarletMonasteryLibrary.Horde[1]
kQuestInstanceData.ScarletMonasteryGraveyard.Horde[2] = {
    Title = "La vengeance de Vorrel",
    Id = 1051,
    Level = 33,
    Attain = 25,
    Aim = "Rapporter l'anneau de mariage de Vorrel Sengutz à Monica Sengutz à Moulin-de-Tarren.",
    Location = "Vorrel Sengutz (Monastère Écarlate - Cimetière " .. yellow .. "[1]" .. white .. ")",
    Note =
        "Vous pouvez trouver Vorrel Sengutz au début de la section du cimetière du Monastère Écarlate. Nancy Vishas, qui laisse tomber l’anneau nécessaire pour cette quête, se trouve dans une maison des montagnes Alterac (" ..
        yellow .. "31,32" .. white .. ").",
    Rewards = {
        Text = "Récompense : 1 et 2 ou 3",
        { id = 7751 }, --Vorrel's Boots Feet, Leather
        { id = 7750 }, --Mantle of Woe Shoulder, Cloth
        { id = 4643 }, --Grimsteel Cape Back
    }
}
kQuestInstanceData.ScarletMonasteryGraveyard.Horde[3] = {
    Servers = { AtlasCFM.Server.TURTLE1 },
    Title = "Peindre les Roses en rouge",
    Id = 60116,
    Level = 29,
    Attain = 27,
    Aim =
    "Éliminer les forces Écarlate à l’extérieur du Monastère Écarlate, puis retourner auprès de Burgess de la Garde de la Mort à Brill. \nÉclaireur écarlate tué (5)\nScarlet Preserver tué (5)\nSentinelle écarlate tuée (10)",
    Location = "Burgess de la Garde de la Mort (Clairières de Tirisfal - Brill " .. yellow .. "61,52" .. white .. ")",
    Note =
    "Tu peux finir cette quête dehors. \nLa quête commence à l’aubergiste Norman <Innkeeper> dans la Ville Souterraine avec la quête « Écarlate avec rage ».",
    Prequest = "Scarlet avec rage",
    Rewards = {
        Text = "Récompense : Choisissez-en une",
        { id = 51832 }, --Nathrezim Wedge Main Hand, Axe
        { id = 51833 }, --Femur Staff Staff
        { id = 51834 }, --Scarlet Pillar Two-Hand, Mace
    }
}

--------------- Scholomance ---------------
kQuestInstanceData.Scholomance = {
    Story =
    "La Scholomance est hébergée dans une série de cryptes sous la forteresse en ruines de Caer Darrow. Autrefois propriété de la noble famille Barov, Caer Darrow tomba en ruines après la Seconde Guerre. Alors que le sorcier Kel’thuzad recrutait des partisans pour son culte des damnés, il promettait souvent l’immortalité en échange de servir son Roi-Liche. La famille Barov succomba à l’influence charismatique de Kel’thuzad et fit don du donjon et de ses cryptes au Fléau. Les cultistes tuèrent alors les Barov et transformèrent les anciennes cryptes en une école de nécromancie connue sous le nom de Scholomance. Bien que Kel’thuzad ne réside plus dans les cryptes, des cultistes et instructeurs dévoués subsistent. Le puissant lich Ras Frostwhisper règne sur le site et le garde au nom du Fléau – tandis que le nécromancien mortel, Darkmaster Gandling, est le directeur insidieux de l’école.",
    Caption = "Scholomance",
    Alliance = {},
    Horde = {}
}
kQuestInstanceData.Scholomance.Alliance[1] = {
    Title = "Portée contaminée",
    Id = 5529,
    Level = 58,
    Attain = 55,
    Aim = "Tuer 20 Jeunes pestiférés, puis retourner auprès de Betina Bigglezink à la Chapelle de l'Espoir de Lumière.",
    Location = "Betina Bigglezink (Terres de la Peste de l’Est - Chapelle de l’Espoir de la Lumière " .. yellow .. "81,59" .. white .. ")",
    Note = "Les Nouveau-Nés Tourmentés sont en route vers Rattlegore dans une grande pièce.",
    Folgequest = "Écaille de dragon en bonne santé",
}
kQuestInstanceData.Scholomance.Alliance[2] = {
    Title = "Ecaille de dragon luisante",
    Id = 5582,
    Level = 58,
    Attain = 55,
    Aim = "Apportez l'Ecaille de dragon luisante à Betina Bigglezink à la chapelle de l'Espoir de Lumière dans les Maleterres de l'Est.",
    Location = "Écaille de dragon en bonne santé (chute aléatoire dans Scholomance)",
    Note =
        "Les Dragonneaux Envahis laissent tomber les Écailles de Dragon Saines (8 % de chances de tomber). Vous pouvez trouver Betina Bigglezink à Maleterres de l'Est - Chapelle de l’Espoir de la Lumière (" ..
        yellow .. "81,59" .. white .. ").",
    Prequest = "Petits Tourmentés",
}
kQuestInstanceData.Scholomance.Alliance[3] = {
    Title = "Docteur Theolen Krastinov, le boucher",
    Id = 5382,
    Level = 60,
    Attain = 55,
    Aim =
    "Trouver le docteur Theolen Krastinov à l'intérieur de la Scholomance. Le tuer, puis brûler le Cadavre d'Eva Sarkhoff et le Cadavre de Lucien Sarkhoff. Retourner auprès d'Eva Sarkhoff quand la tâche est accomplie.",
    Location = "Eva Sarkhoff (Maleterres de l'Ouest - Caer Darrow " .. yellow .. "70,73" .. white .. ")",
    Note = "Vous trouvez le Docteur Theolen Krastinov, les restes d'Eva Sarkhoff et les restes de Lucien Sarkhoff à " ..
        yellow .. "[9]" .. white .. ".",
    Folgequest = "Le Sac des Horreurs de Krastinov",
}
kQuestInstanceData.Scholomance.Alliance[4] = {
    Title = "Sac des horreurs de Krastinov",
    Id = 5515,
    Level = 60,
    Attain = 55,
    Aim =
    "Trouver Jandice Barov dans Scholomance et la tuer. Sur son cadavre, récupérer le Sac des horreurs de Krastinov. Rapporter le sac à Eva Sarkhoff.",
    Location = "Eva Sarkhoff (Maleterres de l'Ouest - Caer Darrow " .. yellow .. "70,73" .. white .. ")",
    Note = "Vous pouvez trouver Jandice Barov à " .. yellow .. "[3]" .. white .. ".",
    Prequest = "Docteur Theolen Krastinov, le Boucher",
    Folgequest = "Kirtonos le Héraut",
}
kQuestInstanceData.Scholomance.Alliance[5] = {
    Title = "Kirtonos le Héraut",
    Id = 5384,
    Level = 60,
    Attain = 55,
    Aim =
    "Retournez à la Scholomance avec le Sang des innocents. Trouvez le porche et placez le Sang des innocents dans le brasero. Kirtonos viendra dévorer votre âme.\n\nCombattez vaillamment, sans perdre un pouce de terrain ! Détruisez Kirtonos et retournez auprès d'Eva Sarkhoff.",
    Location = "Eva Sarkhoff (Maleterres de l'Ouest - Caer Darrow " .. yellow .. "70,73" .. white .. ")",
    Note = "Le porche est à " .. yellow .. "[2]" .. white .. ".",
    Prequest = "Le Sac des Horreurs de Krastinov",
    Folgequest = "L'Humain, Ras Frostwhisper",
    Rewards = {
        Text = "Récompense : 1 et 2 ou 3",
        { id = 13544 }, --Spectral Essence Trinket
        { id = 15805 }, --Penelope's Rose Held In Off-hand
        { id = 15806 }, --Mirah's Song One-Hand, Sword
    }
}
kQuestInstanceData.Scholomance.Alliance[6] = {
    Title = "La Liche, Ras Murmegivre",
    Id = 5466,
    Level = 60,
    Attain = 57,
    Aim =
    "Trouver Ras Murmegivre dans Scholomance. Après l'avoir trouvé, utiliser le Souvenir lié sur son visage mort-vivant. Si sa transformation en mortel réussit, l'abattre et prendre la Tête humaine de Ras Murmegivre. Apporter la tête au Magistrat Marduke.",
    Location = "Magistrat Marduke (Maleterres de l'Ouest - Caer Darrow " .. yellow .. "70,73" .. white .. ")",
    Note = "Vous pouvez trouver Ras Frostwhisper à " .. yellow .. "[7]" .. white .. ".",
    Prequest = "L'Humain, Ras Frostwhisper -> Souvenir Lié",
    Rewards = {
        Text = "Récompense : 1 et 2 ou 3 ou 4",
        { id = 14002 }, --Darrowshire Strongguard Shield
        { id = 13982 }, --Warblade of Caer Darrow Two-Hand, Sword
        { id = 13986 }, --Crown of Caer Darrow Head, Cloth
        { id = 13984 }, --Darrowspike One-Hand, Dagger
    }
}
kQuestInstanceData.Scholomance.Alliance[7] = {
    Title = "Fortune de la famille Barov",
    Id = 5343,
    Level = 60,
    Attain = 52,
    Aim =
    "S'aventurer jusqu'à la Scholomance et récupérer la fortune de la famille Barov. Cette fortune se compose de quatre titres de propriété : le titre de propriété de Caer Darrow ; le titre de propriété de Brill ; le titre de propriété de Moulin-de-Tarren ; et le titre de propriété d'Austrivage. Revenir auprès de Weldon Barov quand la tâche est accomplie.",
    Location = "Weldon Barov (Maleterres de l'Ouest - Camp de Frimelvent " .. yellow .. "43,83" .. white .. ")",
    Note = "Vous pouvez trouver L'Acte de Caer Darrow à " ..
        yellow ..
        "[12]" ..
        white .. ", L'Acte de Brill à " .. yellow .. "[7]" .. white .. ", L'Acte de Moulin-de-Tarren à " .. yellow ..
        "[4]" .. white .. " et L'Acte de Rive-Sud à " .. yellow .. "[1]" .. white .. ".",
    Folgequest = "Le Dernier Barov",
}
kQuestInstanceData.Scholomance.Alliance[8] = {
    Title = "Gambit d'Alexi",
    Id = 4771,
    Level = 60,
    Attain = 57,
    Aim = "Placer le Gambit de l'aube dans la Chambre des visions de Scholomance. Vaincre Vectus, puis retourner auprès de Betina Bigglezink.",
    Location = "Betina Bigglezink (Terres de la Peste de l’Est - Chapelle de l’Espoir de la Lumière " .. yellow .. "81,59" .. white .. ")",
    Note = "L'Essence des Couvées commence avec Tinkee Steamboil (Steppes Ardentes - Crête de la Flamme " ..
        yellow .. "65,23" .. white .. "). La Salle d'Observation est à " .. yellow .. "[6]" .. white .. ".",
    Prequest = "Essence des Couvées -> Betina Bigglezink",
    Rewards = {
        Text = "Récompenses :",
        { id = 15853 }, --Windreaper One-Hand, Axe
        { id = 15854 }, --Dancing Sliver Staff
    }
}
kQuestInstanceData.Scholomance.Alliance[9] = {
    Title = "Livraison de diablotin",
    Id = 7629,
    Level = 60,
    Attain = 60,
    Aim =
    "Apportez le Diablotin en bouteille au laboratoire d'alchimie de la Scholomance. Une fois le parchemin créé, rapportez la bouteille à Gorzeeki Fouregard.",
    Location = "Gorzeeki Wildeyes (Steppes Ardentes " .. yellow .. "12,31" .. white .. ")",
    Note = red .. "Sorcier uniquement" .. white .. ": Vous trouvez le laboratoire d'alchimie à " .. yellow .. "[7]" .. white .. ".",
    Prequest = "Mor'zul Porte-sang -> Poussière d'étoile Xorothienne",
    Folgequest = "Destrier de l'effroi de Xoroth (" .. yellow .. "Hache-tripes Ouest" .. white .. ")", -- 7631",
}
kQuestInstanceData.Scholomance.Alliance[10] = {
    Title = "Le morceau gauche de l'amulette du seigneur Valthalak",
    Id = 8969,
    Level = 60,
    Attain = 58,
    Aim =
    "Utilisez le Brasero de signal pour invoquer l'esprit de Kormok, puis tuez-le. Retournez voir Bodley, à l'intérieur du mont Rochenoire, avec le Morceau gauche de l'amulette du seigneur Valthalak et le Brasero de signal.",
    Location = "Bodley (Montagne Blackrock " .. yellow .. "[D] sur la carte d’entrée" .. white .. ")",
    Note =
        "Le Révélateur de fantômes extra-dimensionnel est nécessaire pour voir Bodley. Vous l'obtenez à partir de la quête « À la recherche d'Anthion ».\n\nKormok est convoqué à " ..
        yellow .. "[7]" .. white .. ".",
    Prequest = "Composantes importantes",
    Folgequest = "Je vois l'île Alcaz dans votre avenir...",
}
kQuestInstanceData.Scholomance.Alliance[11] = {
    Title = "Le morceau droit de l'amulette du seigneur Valthalak",
    Id = 8992,
    Level = 60,
    Attain = 58,
    Aim =
    "Utilisez le Brasero de signal pour invoquer l'esprit de Kormok, puis tuez-le. Retournez voir Bodley, à l'intérieur du mont Rochenoire, avec l'Amulette du seigneur Valthalak reconstituée et le Brasero de signal.",
    Location = "Bodley (Montagne Blackrock " .. yellow .. "[D] sur la carte d’entrée" .. white .. ")",
    Note =
        "Le Révélateur de fantômes extra-dimensionnel est nécessaire pour voir Bodley. Vous l'obtenez à partir de la quête « À la recherche d'Anthion ».\n\nKormok est convoqué à " ..
        yellow .. "[7]" .. white .. ".",
    Prequest = "Plus de composants importants",
    Folgequest = "Préparations finales (" .. yellow .. "Pic de Blackrock supérieur" .. white .. ")", -- 8994",
}
kQuestInstanceData.Scholomance.Alliance[12] = {
    Servers = { AtlasCFM.Server.TURTLE1 },
    Title = "Une faveur pour Farsan",
    Id = 40237,
    Level = 58,
    Attain = 55,
    Aim = "Pénétrez dans la Scholomance et récupérez le livre 'Invocation et Commandement du Feu' pour Strahad Farsan à Cabestan.",
    Location = "Strahad Farsan (Les Tarides - Cabestan " .. yellow .. "62.6,35.5" .. white .. ")",
    Note =
    "La série de quêtes commence auprès de l'Artisan Wilhelm (Terres de l'Est de la Peste - Chapelle de l'Espoir de la Lumière) avec la quête « Une nouvelle frontière runique ». !!! Vous recevrez cette récompense après avoir terminé la dernière quête de la série de quêtes.",
    Prequest = "Une nouvelle frontière runique -> Les secrets de la Forge Sombre -> Les secrets de la Forge Sombre",
    Folgequest = "Une rencontre avec le seigneur de l'effroi",
    Rewards = {
        Text = "Récompense :",
        { id = 81060 }, --Tempered Runeblade Two-Hand, Sword
    }
}
for i = 1, 12 do
    if i ~= 7 then
        kQuestInstanceData.Scholomance.Horde[i] = kQuestInstanceData.Scholomance.Alliance[i]
    end
end
kQuestInstanceData.Scholomance.Horde[7] = createInheritedQuest(
    kQuestInstanceData.Scholomance.Alliance[7],
    {
        Aim =
        "Pénétrez à la Scholomance et récupérez la fortune de la famille Barov. Quatre actes composent cette fortune : l'Acte de Caer Darrow ; l'Acte de Brill ; l'Acte de Moulin-de-Tarren ; et l'Acte de Baie-du-Butin. Retournez auprès d'Alexi Barov lorsque vous avez accompli cette tâche.",
        Location = "Alexi Barov (Clairières de Tirisfal - Le Rempart " .. yellow .. "80,73" .. white .. ")",
    }
)

--------------- Shadowfang Keep ---------------
kQuestInstanceData.ShadowfangKeep = {
    Story =
    "Pendant la Troisième Guerre, les magiciens du Kirin Tor ont combattu contre les armées mortes-vivantes du Fléau. Lorsque les magiciens de Dalaran mouraient au combat, ils ressuscitaient peu après, ajoutant leur ancienne puissance au Fléau croissant. Frustré par leur manque de progrès (et contre l'avis de ses pairs), l'Archimage Arugal décida de convoquer des entités extra-dimensionnelles pour renforcer les rangs déclinants de Dalaran. L'invocation d'Arugal fit entrer les worgens voraces dans le monde d'Azeroth. Les hommes-loups sauvages massacraient non seulement le Fléau, mais se retournèrent rapidement contre les magiciens eux-mêmes. Les worgens mirent le siège devant le château du noble Baron Silverlaine. Situé au-dessus du petit village de Boisdoré, le château tomba rapidement dans l'ombre et la ruine. Fou de culpabilité, Arugal adopta les worgens comme ses enfants et se retira dans ce qui fut surnommé « Donjon de Fangombre ». On dit qu'il y réside toujours, protégé par son immense animal de compagnie, Fenrus, et hanté par le fantôme vengeur du Baron Silverlaine.",
    Caption = "Donjon d'Ombrecroc",
    Alliance = {},
    Horde = {}
}
kQuestInstanceData.ShadowfangKeep.Alliance[1] = {
    Title = "Le test de droiture",
    Id = 1654,
    Level = 22,
    Attain = 20,
    Aim =
    "Utiliser les Notes sur les armes de Jordan, trouver du Bois de chêne de blanchepierre, la Cargaison de Minerai raffiné de Bailor, le Marteau de forge de Jordan et une Gemme de Kor, puis revenir voir Jordan Morpuits à Forgefer.",
    Location = "Jordan Stilwell (Dun Morogh - Entrée de Forgefer " .. yellow .. "52,36" .. white .. ")",
    Note = red ..
        "Paladin uniquement" ..
        white .. ": Pour voir la note, cliquez sur " .. yellow .. "[Informations sur le Test de la Justice]" .. white .. ".",
    Prequest = "Le Tome de la Vaillance -> Le Test de la Justice",
    Folgequest = "L'Épreuve de la Justice",
    Rewards = {
        Text = "Récompense :",
        { id = 6953 }, --Verigan's Fist Two-Hand, Mace
    },
    Page = kQuestInstanceData.TheDeadmines.Alliance[6].Page
}
kQuestInstanceData.ShadowfangKeep.Alliance[2] = {
    Title = "L'Orbe de Soran'ruk",
    Id = 1740,
    Level = 25,
    Attain = 20,
    Aim = "Trouvez 3 Fragments de Soran'ruk et 1 Grand fragment de Soran'ruk et rapportez-les à Doan Karhan, dans les Tarides.",
    Location = "Doan Karhan (Terres désolées " .. yellow .. "49,57" .. white .. ")",
    Note = red ..
        "SEULEMENT CHASSEUR DE DÉMONS" ..
        white ..
        ": Vous obtenez les 3 fragments de Soran'ruk auprès des acolytes du Crépuscule dans " ..
        yellow ..
        "[Profondeurs de Brassenoire]" ..
        white ..
        ".\nVous obtenez le grand fragment de Soran'ruk dans " ..
        yellow .. "[Donjon d’Ombrefange]" .. white .. " auprès des Ombrelances Amesombres.",
    Rewards = {
        Text = "Récompense : Choisissez-en une",
        { id = 6898 },  --Orb of Soran'ruk Held In Off-hand
        { id = 15109 }, --Staff of Soran'ruk Staff
    }
}
kQuestInstanceData.ShadowfangKeep.Alliance[3] = {
    Servers = { AtlasCFM.Server.TURTLE1 },
    Title = "La folie d'Arugal",
    Id = 60108,
    Level = 27,
    Attain = 22,
    Location = "Grand Sorcier Andromath (Hurlevent - Le Quartier des Mages, Tour des Mages)",
    Note = "Le Grand Sorcier Andromath vous a chargé de la mort de l'Archimage Arugal " ..
        yellow .. "[12]" .. white .. ". Retournez le voir lorsque vous aurez terminé.",
    Rewards = {
        Text = "Récompense :",
        { id = 51805 }, --Signet of Arugal Ring
    }
}
kQuestInstanceData.ShadowfangKeep.Alliance[4] = {
    Servers = { AtlasCFM.Server.TURTLE1 },
    Title = "Le Sorcier Disparu",
    Id = 60109,
    Level = 24,
    Attain = 22,
    Aim =
    "Le Grand Sorcier Andromath veut que vous vous rendiez au Donjon d’Ombrecroc dans la Forêt d’Arguin et découvriez ce qu’il est advenu du Sorcier Ashcrombe.",
    Location = "Grand Sorcier Andromath (Hurlevent - Le Quartier des Mages, Tour des Mages)",
    Note = "Le Sorcier Ashcrombe est dans la cage " .. yellow .. "[1]" .. white .. ".",
}
kQuestInstanceData.ShadowfangKeep.Alliance[5] = {
    Servers = { AtlasCFM.Server.TURTLE1 },
    Title = "Sang de Vorgendor",
    Id = 41378,
    Level = 60,
    Attain = 60,
    Aim =
    "Rassemblez du sang de worgen pour Fandral Staghelm. Il nécessite des échantillons de sang de Karazhan, de la ville de Gilneas et du Donjon d’Ombrecroc.",
    Location = "Archidruide Fandral Staghelm (Darnassus - Enclave de Cénarius " .. yellow .. "35,9" .. white .. ").",
    Note = "[Sang d’Ombrecroc] tombe des worgens." ..
        white ..
        "\n[La Faux de la Déesse] préquête commence avec La Faux d’Elune tombée de Seigneur Blackwood II " ..
        yellow .. "(Salles Inférieures de Karazhan [5]).",
    Prequest = "Faux de la Déesse",
    Folgequest = "Sang de Loup",
}
kQuestInstanceData.ShadowfangKeep.Horde[1] = {
    Title = "Des nécrotraqueurs à Ombrecroc",
    Id = 1098,
    Level = 25,
    Attain = 18,
    Aim = "Trouvez les Nécrotraqueurs Adamant et Vincent.",
    Location = "Grand Exécuteur Hadrec (Forêt d’Arguin - Le Sépulcre " .. yellow .. "43,40" .. white .. ")",
    Note = "Vous trouvez le Surveillant de la Mort Adamant à " ..
        yellow ..
        "[1]" ..
        white ..
        ". Le Surveillant de la Mort Vincent est sur le côté droit lorsque vous entrez dans la cour à " ..
        yellow .. "[2]" .. white .. ".",
    Rewards = {
        Text = "Récompense :",
        { id = 3324 }, --Ghostly Mantle Shoulder, Cloth
    }
}
kQuestInstanceData.ShadowfangKeep.Horde[2] = {
    Title = "Le Livre d'Ur",
    Id = 1013,
    Level = 26,
    Attain = 16,
    Aim = "Apportez le Livre d'Ur au Gardien Bel'dugur à l'Apothicarium, à Fossoyeuse.",
    Location = "Gardien Bel’dugur (Fossoyeuse - L’Apothicarium " .. yellow .. "53,54" .. white .. ")",
    Note = "Vous trouvez le livre à " .. yellow .. "[8]" .. white .. " sur le côté gauche lorsque vous entrez dans la pièce.",
    Rewards = {
        Text = "Récompense : Choisissez-en une",
        { id = 6335 }, --Grizzled Boots Feet, Leather
        { id = 4534 }, --Steel-clasped Bracers Wrist, Mail
    }
}
kQuestInstanceData.ShadowfangKeep.Horde[3] = {
    Title = "Arugal doit mourir",
    Id = 1014,
    Level = 27,
    Attain = 18,
    Aim = "Tuer Arugal et apporter sa Tête à Dalar Tisselaube au Sépulcre.",
    Location = "Dalar Tisseaube (Forêt d’Arguin - Le Sépulcre " .. yellow .. "44,39" .. white .. ")",
    Note = "Vous trouvez l’Archimage Arugal à " .. yellow .. "[12]" .. white .. ".",
    Rewards = {
        Text = "Récompense :",
        { id = 6414 }, --Seal of Sylvanas Ring
    }
}
kQuestInstanceData.ShadowfangKeep.Horde[4] = {
    Title = "L'Orbe de Soran'ruk",
    Id = 1740,
    Level = 25,
    Attain = 20,
    Aim = "Trouvez 3 Fragments de Soran'ruk et 1 Grand fragment de Soran'ruk et rapportez-les à Doan Karhan, dans les Tarides.",
    Location = "Doan Karhan (Terres désolées " .. yellow .. "49,57" .. white .. ")",
    Note = red ..
        "SEULEMENT CHASSEUR DE DÉMONS" ..
        white ..
        ": Vous obtenez les 3 fragments de Soran'ruk auprès des acolytes du Crépuscule dans " ..
        yellow ..
        "[Profondeurs de Brassenoire]" ..
        white ..
        ".\nVous obtenez le grand fragment de Soran'ruk dans " ..
        yellow .. "[Donjon d’Ombrefange]" .. white .. " auprès des Ombrelances Amesombres.",
    Rewards = {
        Text = "Récompense : Choisissez-en une",
        { id = 6898 }, --Orb of Soran'ruk Held In Off-hand
    }
}
kQuestInstanceData.ShadowfangKeep.Horde[5] = {
    Servers = { AtlasCFM.Server.TURTLE1 },
    Title = "Dans les Mâchoires",
    Id = 40281,
    Level = 25,
    Attain = 15,
    Aim =
    "Trouvez les affaires de Melenas dans la bibliothèque du Donjon d’Ombrecroc et rendez-les à Pierce Shackleton dans le Norfendre.",
    Location = "Pierce Shackleton (Fossoyeuse - Quartier de la Magie " .. yellow .. "85.4,13.6" .. white .. ")",
    Note = "Vous trouvez les affaires de Melenas à " ..
        yellow ..
        "[12]" ..
        white ..
        ", une boîte sur le sol entre deux étagères à gauche.\nLa chaîne de quêtes commence avec le Duc Nargelas (Clairières de Tirisfal - Bourg de la Vallée, à l’ouest des Clairières de Tirisfal).\nLa récompense de quête sera obtenue après avoir terminé la quête suivante.",
    Prequest = "Héritage de Darlthos -> Un Type de Serrure Différent -> Voies de la Magie",
    Folgequest = "Héritage de Darlthos",
    Rewards = {
        Text = "Récompense : Choisissez-en une",
        { id = 60392 }, --Sword of Laneron Two-Hand, Sword
        { id = 60393 }, --Shield of Mathela Shield
    }
}
kQuestInstanceData.ShadowfangKeep.Horde[6] = {
    Servers = { AtlasCFM.Server.TURTLE1 },
    Title = "Trop tard pour le prélat",
    Id = 41366,
    Level = 22,
    Attain = 16,
    Aim = "Tuez le prélat Ironmane et retournez voir le Père Brightcopf à Glenshire.",
    Location = "Père Brightcopf (Glenshire " .. yellow .. "20.8, 68.7" .. white .. ")",
    Note =
        "Vous devez tuer le prélat Ironmane [13].\nLa chaîne de quêtes commence auprès de Deathguard Podrig (Forêt des Pins Argentés - Le Sépulcre " ..
        yellow .. "43, 42" .. white .. ")",
    Prequest = "Pour protéger les morts-vivants -> Pour aider Brightcopf",
    Rewards = {
        Text = "Récompense :",
        { id = 70225 }, --Necklace of Redemption Neck
    }
}
kQuestInstanceData.ShadowfangKeep.Horde[7] = {
    Servers = { AtlasCFM.Server.TURTLE1 },
    Title = "Le Loup, la Sorcière et la Faux",
    Id = 41381,
    Level = 60,
    Attain = 60,
    Aim =
    "Rassemblez le sang de worgen pour Magatha Grimtotem. Elle requiert des échantillons de sang de Karazhan, de la ville de Gilnéas et du Donjon d'Ombrecroc.",
    Location = "Magatha Grimtotem (Hauteur de Tonnerre - L'Âge des Anciens " .. yellow .. "70,31" .. white .. ").",
    Note = "[Sang d’Ombrecroc] tombe des worgens." ..
        white ..
        "\n[La Faux de la Déesse] préquête commence avec La Faux d’Elune tombée de Seigneur Blackwood II " ..
        yellow .. "(Salles Inférieures de Karazhan [5]).",
    Prequest = "Faux de la Déesse",
    Folgequest = "Sang de Loup",
}

--------------- Stratholme ---------------
kQuestInstanceData.Stratholme = {
    Story =
    "Autrefois joyau du nord de Lordaeron, la ville de Stratholme est le lieu où le prince Arthas s'est retourné contre son mentor, Uther Lightbringer, et a massacré des centaines de ses propres sujets appréciés pour avoir contracté la redoutable peste de la non-vie. La descente aux enfers d'Arthas et sa remise ultime au Roi Liche suivirent bientôt. La ville brisée est désormais habitée par la Flétrissure des morts-vivants - dirigée par le puissant lich, Kel'thuzad. Un contingent de Croisés Écarlates, dirigé par le Grand Croisé Dathrohan, contrôle également une partie de la ville ravagée. Les deux factions sont en combat violent constant. Les aventuriers assez courageux (ou insensés) pour entrer à Stratholme devront bientôt affronter les deux factions. On dit que la ville est gardée par trois énormes tours de guet, ainsi que par de puissants nécromanciens, banshees et abominations. Il y a aussi eu des rapports concernant un Chevalier de la Mort maléfique chevauchant une monture impie - distribuant sa colère de manière indiscriminée à tous ceux qui s'aventurent dans le royaume de la Flétrissure.",
    Caption = "Stratholme",
    Alliance = {},
    Horde = {}
}
kQuestInstanceData.Stratholme.Alliance[1] = {
    Title = "La chair ne ment pas",
    Id = 5212,
    Level = 60,
    Attain = 55,
    Aim =
    "Récupérer 10 Échantillons de chair pestiférée à Stratholme puis les rapporter à Betina Bigglezink. Vous pensez que toutes les créatures de Stratholme possèdent de tels échantillons de chair.",
    Location = "Betina Bigglezink (Terres de la Peste de l’Est - Chapelle de l’Espoir de la Lumière " .. yellow .. "81,59" .. white .. ")",
    Note = "La plupart des monstres à Stratholme peuvent lâcher les Échantillons de Chair Infectée.",
    Folgequest = "L'Agent Actif",
}
kQuestInstanceData.Stratholme.Alliance[2] = {
    Title = "L'agent actif",
    Id = 5213,
    Level = 60,
    Attain = 55,
    Aim = "Se rendre jusqu'à Stratholme et fouiller les ziggourats. Trouver et ramener de nouvelles informations sur le Fléau à Betina Bigglezink.",
    Location = "Betina Bigglezink (Terres de la Peste de l’Est - Chapelle de l’Espoir de la Lumière " .. yellow .. "81,59" .. white .. ")",
    Note = "Les Données de la Flétrissure se trouvent dans l'une des 3 Tours que vous trouverez à proximité " ..
        yellow .. "[15]" .. white .. ", " .. yellow .. "[16]" .. white .. " et " .. yellow .. "[17]" .. white .. ".",
    Prequest = "La Chair ne Ment Pas",
    Rewards = {
        Text = "Récompense : Choisissez-en une",
        { id = 13209 }, --Seal of the Dawn Trinket
        { id = 19812 }, --Rune of the Dawn Trinket
    }
}
kQuestInstanceData.Stratholme.Alliance[3] = {
    Title = "Les demeures du Sacré",
    Id = 5243,
    Level = 60,
    Attain = 55,
    Aim =
    "Rendez-vous à Stratholme, au nord. Fouillez les caisses de fournitures qui encombrent la cité et récupérez 5 Eaux sacrées de Stratholme. Retournez auprès de Leonid Barthalomew le Révéré quand vous aurez récolté assez de fioles bénites.",
    Location = "Léonid Barthalomew le Révéré (Maleterres de l'Est - Chapelle de l’Espoir de la Lumière " ..
        yellow .. "80,58" .. white .. ")",
    Note =
    "Vous pouvez trouver de l'Eau Sainte dans des coffres partout à Stratholme. Mais si vous ouvrez un coffre, des bugs peuvent apparaître et vous attaquer.",
    Rewards = {
        Text = "Récompense : 1 et 2 et 3 ou 4",
        { id = 3928, quantity = 5 }, --Superior Healing Potion Potion
        { id = 6149, quantity = 5 }, --Greater Mana Potion Potion
        { id = 13216 },              --Crown of the Penitent Head, Cloth
        { id = 13217 },              --Band of the Penitent Ring
    }
}
kQuestInstanceData.Stratholme.Alliance[4] = {
    Title = "Le grand Fras Siabi",
    Id = 5214,
    Level = 60,
    Attain = 55,
    Aim =
    "Trouver le magasin de tabac de Fras Siabi dans Stratholme et récupérer une boîte de Tabac de Siabi. Retourner auprès de Smokey LaRue quand le travail est fait.",
    Location = "Smokey LaRue (Terres de l'Est de la Peste - Chapelle de l'Espoir de la Lumière " .. yellow .. "80,58" .. white .. ")",
    Note = "Vous trouvez la boutique de fumée près de " .. yellow .. "[1]" .. white .. ". Fras Siabi apparaît lorsque vous ouvrez la boîte.",
    Rewards = {
        Text = "Récompense :",
        { id = 13171 }, --Smokey's Lighter Trinket
    }
}
kQuestInstanceData.Stratholme.Alliance[5] = {
    Title = "Âmes tourmentées",
    Id = 5282,
    Level = 60,
    Attain = 55,
    Aim =
    "Se servir de la Pétoire d'Egan sur les citoyens fantomatiques et spectraux de Stratholme. Quand les esprits sans repos se libèrent de leur enveloppes fantomatiques, utiliser de nouveau la Pétoire – ils seront enfin libres !\n\nLibérer 15 Esprits sans repos puis retourner auprès d'Egan.",
    Location = "Egan (Terres de l'Est de la Peste " .. yellow .. "14,33" .. white .. ")",
    Note = "Vous obtenez la pré-quête de Gardien Alen (Terres de l'Est de la Peste - Chapelle de l'Espoir de la Lumière " ..
        yellow .. "79,63" .. white .. "). Les citoyens spectraux parcourent toute Stratholme.",
    Prequest = "Les Âmes Agitées",
    Rewards = {
        Text = "Récompense :",
        { id = 13315 }, --Testament of Hope Held In Off-hand
    }
}
kQuestInstanceData.Stratholme.Alliance[6] = {
    Title = "De l'amour et de la famille",
    Id = 5848,
    Level = 60,
    Attain = 52,
    Aim =
    "Se rendre à Stratholme, dans la partie nord des Maleterres. C'est dans le Bastion écarlate que se trouve le tableau De l'amour et de la famille, caché derrière une autre peinture représentant les lunes jumelles.\n\nRapporter le tableau à Tirion Fordring.",
    Location = "Artiste Renfray (Terres de l'Ouest de la Peste - Caer Darrow " .. yellow .. "65,75" .. white .. ")",
    Note = "Vous obtenez la pré-quête de Tirion Fordring (Terres de l'Ouest de la Peste " ..
        yellow .. "7,43" .. white .. "). Vous pouvez trouver l'image près de " .. yellow .. "[10]" .. white .. ".",
    Prequest = "Rédemption -> D'Amour et de Famille",
    Folgequest = "Trouvez Myranda",
}
kQuestInstanceData.Stratholme.Alliance[7] = {
    Title = "Don de Menethil",
    Id = 5463,
    Level = 60,
    Attain = 57,
    Aim = "Voyager jusqu'à Stratholme et trouver le cadeau de Menethil. Placer le Souvenir de la mémoire sur le sol impie.",
    Location = "Léonid Barthalomew le Révéré (Maleterres de l'Est - Chapelle de l’Espoir de la Lumière " ..
        yellow .. "80,58" .. white .. ")",
    Note = "Vous obtenez la pré-quête du Magistrat Marduke (Terres de l'Ouest de la Peste - Caer Darrow " ..
        yellow .. "70,73" .. white .. "). Vous trouvez le panneau près de " ..
        yellow ..
        "[19]" .. white .. ". Voir aussi : " .. yellow .. "[Le Liche, Ras Frostwhisper]" .. white .. " Dans Scholomance.",
    Prequest = "Le Humain Ras Frostraunen -> Le Mourant, Ras Frostwhisper",
    Folgequest = "Don de Menethil",
}
kQuestInstanceData.Stratholme.Alliance[8] = {
    Title = "La rétribution d'Aurius",
    Id = 5125,
    Level = 60,
    Attain = 55,
    Aim = "Tuez le Baron.",
    Location = "Aurius (Stratholme " .. yellow .. "[13]" .. white .. ")",
    Note =
        "Pour commencer la quête, vous devez donner à Aurius [Le Médaillon de Foi]. Vous obtenez le Médaillon dans un coffre (Coffre-fort de Malor " ..
        yellow ..
        "[7]" ..
        white ..
        ") dans la première salle du bastion (avant que les chemins ne se séparent). Après avoir donné le Médaillon à Aurius, il soutiendra votre groupe dans le combat contre le Baron " ..
        yellow .. "[19]" .. white .. ". Après avoir tué le Baron, vous devez parler à nouveau à Aurius pour obtenir les Récompenses.",
    Rewards = {
        Text = "Récompense : Choisissez-en une",
        { id = 17044 }, --Will of the Martyr Neck
        { id = 17045 }, --Blood of the Martyr Ring
    }
}
kQuestInstanceData.Stratholme.Alliance[9] = {
    Title = "L'archiviste",
    Id = 5251,
    Level = 60,
    Attain = 55,
    Aim =
    "Voyager jusqu'à Stratholme et trouver l'Archiviste Galford de la Croisade écarlate. L'abattre et brûler les Archives écarlates.",
    Location = "Duc Nicholas Zverenhoff (Maleterres de l'Est - Chapelle de l'Espoir de Lumière " ..
        yellow .. "81,59" .. white .. ")",
    Note = "Vous pouvez trouver l'Archive et l'Archiviste à " .. yellow .. "[10]" .. white .. ".",
    Folgequest = "La Vérité S'effondre",
}
kQuestInstanceData.Stratholme.Alliance[10] = {
    Title = "La vérité vient du ciel",
    Id = 5262,
    Level = 60,
    Attain = 55,
    Aim = "Apporter la Tête de Balnazzar au duc Nicholas Zverenhoff dans les Maleterres de l'Est.",
    Location = "Balnazzar (Stratholme " .. yellow .. "[11]" .. white .. ")",
    Note = "(Vous trouverez le Duc Nicholas Zverenhoff dans les Maleterres de l'Est - Chapelle de l'Espoir de Lumière" ..
        yellow .. "81,59" .. white .. ").",
    Prequest = "L'Archiviste",
    Folgequest = "Au-Delà et Plus Loin",
}
kQuestInstanceData.Stratholme.Alliance[11] = {
    Title = "Au-dessus et au-delà",
    Id = 5263,
    Level = 60,
    Attain = 55,
    Aim = "S'aventurer dans Stratholme et tuer le baron Vaillefendre. Prendre sa tête et retourner auprès du duc Nicholas Zverenhoff.",
    Location = "Duc Nicholas Zverenhoff (Maleterres de l'Est - Chapelle de l'Espoir de Lumière " ..
        yellow .. "81,59" .. white .. ")",
    Note = "Vous pouvez trouver le Baron à " .. yellow .. "[19]" .. white .. ".",
    Prequest = "La Vérité S'effondre",
    Rewards = {
        Text = "Récompense : Choisissez-en une",
        { id = 13243 }, --Argent Defender Shield
        { id = 13249 }, --Argent Crusader Staff
        { id = 13246 }, --Argent Avenger One-Hand, Sword
    }
}
kQuestInstanceData.Stratholme.Alliance[12] = {
    Title = "La supplique du mort",
    Id = 8945,
    Level = 60,
    Attain = 58,
    Aim = "Entrez à Stratholme et sauvez Ysida Harmon du baron Vaillefendre.",
    Location = "Anthion Harmon (Maleterres de l'Est - Stratholme)",
    Note =
        "(Anthion se tient juste à l'extérieur du portail de Stratholme. Vous avez besoin du Détecteur de Fantômes Extra-Dimensionnel pour le voir. Il provient de la pré-quête. La ligne de quête commence avec Juste Compensation. Deliana à Forgefer" ..
        yellow ..
        "43,52" ..
        white ..
        " pour l'Alliance, Mokvar à Orgrimmar" ..
        yellow .. "38,37" .. white .. ") pour la Horde.\nCeci est le fameux 'run du Baron de 45 minutes'.",
    Prequest = "À la Recherche d'Anthion",
    Folgequest = "Preuve de Vie",
}
kQuestInstanceData.Stratholme.Alliance[13] = {
    Title = "Le morceau gauche de l'amulette du seigneur Valthalak",
    Id = 8968,
    Level = 60,
    Attain = 58,
    Aim =
    "Utilisez le Brasero de signal pour invoquer Jarien et Sothos et les tuer. Retournez voir Bodley, à l'intérieur du mont Rochenoire, avec le Morceau gauche de l'amulette du seigneur Valthalak et le Brasero de signal.",
    Location = "Bodley (Montagne Blackrock " .. yellow .. "[D] sur la carte d’entrée" .. white .. ")",
    Note =
        "Le Détecteur de Fantômes Extra-Dimensionnel est nécessaire pour voir Bodley. Vous l'obtenez de la quête 'À la Recherche d'Anthion'.\n\nJarien et Sothos sont summonés à " ..
        yellow .. "[11]" .. white .. ".",
    Prequest = "Composantes importantes",
    Folgequest = "Je vois l'île Alcaz dans votre avenir...",
}
kQuestInstanceData.Stratholme.Alliance[14] = {
    Title = "Le morceau droit de l'amulette du seigneur Valthalak",
    Id = 8991,
    Level = 60,
    Attain = 58,
    Aim =
    "Utilisez le Brasero de signal pour invoquer Jarien et Sothos, puis tuez-les. Retournez voir Bodley, à l'intérieur du mont Rochenoire, avec l'Amulette du seigneur Valthalak reconstituée et le Brasero de signal.",
    Location = "Bodley (Montagne Blackrock " .. yellow .. "[D] sur la carte d’entrée" .. white .. ")",
    Note =
        "Le Détecteur de Fantômes Extra-Dimensionnel est nécessaire pour voir Bodley. Vous l'obtenez de la quête 'À la Recherche d'Anthion'.\n\nJarien et Sothos sont summonés à " ..
        yellow .. "[11]" .. white .. ".",
    Prequest = "Plus de composants importants",
    Folgequest = "Préparations finales (" .. yellow .. "Pic de Blackrock supérieur" .. white .. ")", -- 8994",
}
kQuestInstanceData.Stratholme.Alliance[15] = {
    Title = "Atiesh, grand bâton du Gardien",
    Id = 9257,
    Level = 60,
    Attain = 60,
    Aim =
    "Anachronos, aux Grottes du temps en Tanaris, veut que vous emportiez Atiesh, le grand bâton du Gardien, à Stratholme et que vous le placiez sur la Terre consacrée. Abattez l'entité qui sera extraite du bâton et retournez le voir.",
    Location = "Anachronos (Tanaris - Cavernes du Temps " .. yellow .. "65,49" .. white .. ")",
    Note = "Athis est summoné à " .. yellow .. "[2]" .. white .. ".",
    Prequest = "Cadre d'Athis -> Athis, le Grand bâton Profané",
    Rewards = {
        Text = "Récompense : Choisissez-en une",
        { id = 22589 }, --Atiesh, Greatstaff of the Guardian Staff
        { id = 22630 }, --Atiesh, Greatstaff of the Guardian Staff
        { id = 22631 }, --Atiesh, Greatstaff of the Guardian Staff
        { id = 22632 }, --Atiesh, Greatstaff of the Guardian Staff
    }
}
kQuestInstanceData.Stratholme.Alliance[16] = {
    Title = "la corruption",
    Id = 5307,
    Level = 60,
    Attain = 50,
    Aim =
    "Trouver le Fabricant d'épées de la Garde noire à Stratholme et le tuer. Récupérer l'Insigne de la Garde noire et retourner auprès de Seril Plaie-du-Fléau.",
    Location = "Seril Fléau (Printemps d’Hiver - Everlook " .. yellow .. "61,37" .. white .. ")",
    Note = red ..
        "Forgeron uniquement" ..
        white .. ": Le forgeron de la Garde Noire est invoqué près de " .. yellow .. "[15]" .. white .. ".",
    Rewards = {
        Text = "Récompense :",
        { id = 12825 }, --Plans: Blazing Rapier Pattern
    }
}
kQuestInstanceData.Stratholme.Alliance[17] = {
    Title = "Douce sérénité",
    Id = 5305,
    Level = 60,
    Attain = 50,
    Aim =
    "Aller jusqu'à Stratholme et tuer le Forgeur de marteaux cramoisi. Récupérer son Tablier et le rapporter à Lilith.",
    Location = "Lilith la Souple (Printemps d’Hiver - Everlook " .. yellow .. "61,37" .. white .. ")",
    Note = red ..
        "Forgeron uniquement" .. white .. ": Le Forgeron du Marteau Cramoisi est convoqué à " .. yellow .. "[8]" .. white .. ".",
    Rewards = {
        Text = "Récompense :",
        { id = 12824 }, --Plans: Enchanted Battlehammer Pattern
    }
}
kQuestInstanceData.Stratholme.Alliance[18] = {
    Servers = { AtlasCFM.Server.TURTLE1 },
    Title = "Pour construire un Pounder",
    Id = 80401,
    Level = 60,
    Attain = 30,
    Aim =
    "Le dernier composant dont j’ai besoin est une tige d’adamantite de haute qualité utilisée pour l’endosquelette. Je crois que les forges de Stratholme fabriquaient autrefois ce genre de baguettes.",
    Location = "Oglethorpe Obnoticus <Maître Ingénieur Gnome> (Vallée Stranglethorn ; Baie à Butin " ..
        yellow .. "28.4,76.3" .. white .. ").",
    Note = red ..
        "(Ingénieurs uniquement)" ..
        white ..
        "Cette quête nécessite de collecter 3 objets.  \n1) Servomoteur calibré au thorium (Monastère Écarlate de Myrmidon Écarlate)\n2) Noyau de Golem Parfait (Profondeurs de Roche Noire de Seigneur golem Argelmach)\n3) Bâton d’adamantite (Stratholme de Forgeur de marteaux écarlate " ..
        yellow ..
        "[8]" ..
        white ..
        ")\n« Brise-foule 9-60 » dans Gnomeregan lance « Unité centrale intacte du Brise-foule » qui lance le pré-Quête « Un cerveau percutant ».",
    Prequest = "Un cerveau qui batt à tout rompre",
    Rewards = {
        Text = "Récompense : Choisissez-en une",
        { id = 81253 }, --Reinforced Red Pounder Mount
        { id = 81252 }, --Reinforced Green Pounder Mount
        { id = 81251 }, --Reinforced Blue Pounder Mount
        { id = 81250 }, --Reinforced Black Pounder Mount
    }
}
kQuestInstanceData.Stratholme.Alliance[19] = {
    Title = "Réveiller le Porteur de Cendres",
    Id = 20002,
    Level = 60,
    Attain = 60,
    Aim = "Récupérer Tabard du Porteur de Cendres (tuer le Grand Croisé Dathrohan) et le Cap d’Alexandros de Stratholme.",
    Location = "Tirion Fordring (Maleterres de l'Ouest - Chapelle de l’Espoir de la Lumière " .. yellow .. "67.3,24.2" .. white .. ").",
    Note = "Tabard du Porteur de Cendres tombe de Grand Croisé Dathrohan " ..
        yellow ..
        "[11]" ..
        white ..
        ", le cap d’Alexandros tombe du baron Rivendare" ..
        yellow ..
        "[19]" .. white .. "\nLa quête commence à Naxxramas après avoir tué 4 Cavaliers avec la quête « Orbe de Pure Lumière »",
    Prequest = "Orbe de Lumière Pure - > Cherchez de l’aide ailleurs",
    Folgequest = "Esprit du Porteur de Cendres",
    Rewards = {
        Text = "Récompense :",
        { id = 82002 }, --Tabard of the Ashbringer Tabard
    }
}
kQuestInstanceData.Stratholme.Alliance[20] = {
    Servers = { AtlasCFM.Server.TURTLE1 },
    Title = "Broche familiale Rothlen",
    Id = 41000,
    Level = 60,
    Attain = 55,
    Aim = "Récupérer la broche de la famille Rothlen de Stratholme pour le duc Rothlen à Karazhan.",
    Location = "Duc Rothlen (Karazhan " .. yellow .. "[Karazhan - c]" .. white .. ")",
    Note = "Broche de la famille Rothlen à côté du patron L’Impardonné " ..
        yellow ..
        "[4]" ..
        white ..
        " dans la poitrine. \nLa chaîne de quêtes commence avec un objet épique aléatoire qui tombe « Notes de cuisine griffonnées » " ..
        yellow .. "[Karazhan]" .. white .. ".",
    Prequest = "Notes de cuisine griffonnées " ..
        yellow .. "[Karazhan]" .. white .. " -> Objets trouvés " .. yellow .. "[Karazhan]" .. white .. "", -- 40998, 40999",
    Folgequest = "La recette secrète (" .. yellow .. "[Karazhan]" .. white .. ")",
}
kQuestInstanceData.Stratholme.Alliance[21] = {
    Servers = { AtlasCFM.Server.TURTLE1 },
    Title = "La clé de Karazhan VII",
    Id = 40826,
    Level = 60,
    Attain = 58,
    Aim =
    "Trouvez quatre Échos de Medivh. Ils pourraient être trouvés dans des lieux d’une grande importance pour le mage. Puis retournez à Vandol avec la clé.",
    Location = "Dolvan Bracewind (Marécage d’Âprefange - Creux de l’Ouest " .. yellow .. "[71.1,73.2]" .. white .. ")",
    Note = "Deuxième Plume de Medivh sur le sol à l'endroit où se trouve Elder Farwhisper (Festival lunaire) " ..
        yellow ..
        "[5]" ..
        white ..
        " Première Plume de Medivh " ..
        yellow ..
        "[Fossoyeuse]" ..
        white .. " derrière le trône d'entrée. " .. yellow .. "Troisième Plume de Medivh" ..
        white ..
        " [Monts Alterac] " .. yellow .. "[30.8,87.4]" .. white .. "au bout de la première falaise (ouest) " ..
        yellow .. ".\nQuatrième Plume de Medivh" .. white .. " [Hyjal] " .. yellow .. "[31.8,70.5]" .. white .. ".",
    Prequest = "au bout de la falaise",
    Folgequest = "(La Clé de Karazhan VI" .. yellow .. "Hache-tripes Ouest" .. white .. ")",
}
for i = 1, 17 do
    kQuestInstanceData.Stratholme.Horde[i] = kQuestInstanceData.Stratholme.Alliance[i]
end
kQuestInstanceData.Stratholme.Horde[18] = {
    Title = "La Clé de Karazhan VIII ",
    Id = 6163,
    Level = 60,
    Attain = 56,
    Aim = "Aller à Stratholme et tuer Ramstein Grandgosier. Prendre sa tête, et l'apporter à Nathanos.",
    Location = "(Voyagez à Stratholme et tuez Ramstein le Glouton. Prenez sa tête en souvenir pour Nathanos. " .. yellow .. "26,74" .. white .. ")",
    Note = "Nathanos le Flétrisseur Maleterres de l'Est " ..
        yellow .. "[18]" .. white .. ".",
    Prequest = "Vous recevez également la pré-quête de Nathanos le Flétrisseur. Vous pouvez trouver Ramstein à",
    Rewards = {
        Text = "Récompense : Choisissez-en une",
        { id = 18022 }, --Royal Seal of Alexis Ring
        { id = 17001 }, --Elemental Circle Ring
    }
}
kQuestInstanceData.Stratholme.Horde[19] = {
    Servers = { AtlasCFM.Server.TURTLE1 },
    Title = "Pour construire un Pounder",
    Id = 80401,
    Level = 60,
    Attain = 30,
    Aim =
    "Le dernier composant dont j’ai besoin est une tige d’adamantite de haute qualité utilisée pour l’endosquelette. Je crois que les forges de Stratholme fabriquaient autrefois ce genre de baguettes.",
    Location = "Oglethorpe Obnoticus <Maître Ingénieur Gnome> (Vallée Stranglethorn ; Baie à Butin " ..
        yellow .. "28.4,76.3" .. white .. ").",
    Note = red ..
        "(Ingénieurs uniquement)" ..
        white ..
        "Cette quête nécessite de collecter 3 objets.  \n1) Servomoteur calibré au thorium (Monastère Écarlate de Myrmidon Écarlate)\n2) Noyau de Golem Parfait (Profondeurs de Roche Noire de Seigneur golem Argelmach)\n3) Bâton d’adamantite (Stratholme de Forgeur de marteaux écarlate " ..
        yellow ..
        "[8]" ..
        white ..
        ")\n« Brise-foule 9-60 » dans Gnomeregan lance « Unité centrale intacte du Brise-foule » qui lance le pré-Quête « Un cerveau percutant ».",
    Prequest = "Un cerveau qui batt à tout rompre",
    Rewards = {
        Text = "Récompense : Choisissez-en une",
        { id = 81253 }, --Reinforced Red Pounder Mount
        { id = 81252 }, --Reinforced Green Pounder Mount
        { id = 81251 }, --Reinforced Blue Pounder Mount
        { id = 81250 }, --Reinforced Black Pounder Mount
    }
}
kQuestInstanceData.Stratholme.Horde[20] = kQuestInstanceData.Stratholme.Alliance[19]
kQuestInstanceData.Stratholme.Horde[21] = kQuestInstanceData.Stratholme.Alliance[21]

--------------- Ruins of Ahn'Qiraj ---------------
kQuestInstanceData.TheRuinsofAhnQiraj = {
    Story =
    "L'Ordre du Seigneur des Forestiers -> Aile de Crépuscule, Oh comme je te hais...",
    Caption = "Ruines d'Ahn'Qiraj",
    Alliance = {},
    Horde = {}
}
kQuestInstanceData.TheRuinsofAhnQiraj.Alliance[1] = {
    Title = "La chute d'Ossirian",
    Id = 8791,
    Level = 60,
    Attain = 60,
    Aim = "Remettez la Tête d'Ossirian l'Intouché au commandant Mar'alith, au Fort cénarien en Silithus.",
    Location = "(Remettez la Tête d'Ossirian l'Intouché au Commandant Mar'alith à la Tanière des Cénarions dans Silithus. " .. yellow .. "[6]" .. white .. ")",
    Note = "Tête d'Ossirian l'Intouché (obtention à partir d'Ossirian l'Intouché " .. yellow .. "49,34" .. white .. ")",
    Rewards = {
        Text = "Récompense : Choisissez-en une",
        { id = 21504 }, --Charm of the Shifting Sands Neck
        { id = 21507 }, --Amulet of the Shifting Sands Neck
        { id = 21505 }, --Choker of the Shifting Sands Neck
        { id = 21506 }, --Pendant of the Shifting Sands Neck
    }
}
kQuestInstanceData.TheRuinsofAhnQiraj.Alliance[2] = {
    Title = "Le poison parfait",
    Id = 9023,
    Level = 60,
    Attain = 60,
    Aim = "Dirk Tonnebois, du Fort cénarien en Silithus, veut que vous lui rameniez la Glande à venin de Venoxis et la Glande à venin de Kurinaxx.",
    Location = "(Dirk Thunderwood à la Tanière des Cénarions veut que vous lui apportiez le Sacde Venin de Venoxis et le Sac de Venin de Kurinnaxx. " .. yellow .. "52,39" .. white .. ")",
    Note = "Dirk Thunderwood Silithus - Tanière des Cénarions " ..
        yellow ..
        "Zul’Gurub" .. white .. "Le Sac de Venin de Venoxis tombe du Grand-prêtre Venoxis dans " .. yellow .. "Ruines d'Ahn'Qiraj" .. white ..
        " à " .. yellow .. "[1]" .. white .. ".",
    Rewards = {
        Text = "Récompense : Choisissez-en une",
        { id = 22378 }, --Ravenholdt Slicer One-Hand, Sword
        { id = 22379 }, --Shivsprocket's Shiv Main Hand, Dagger
        { id = 22377 }, --The Thunderwood Poker One-Hand, Dagger
        { id = 22348 }, --Doomulus Prime Two-Hand, Mace
        { id = 22347 }, --Fahrad's Reloading Repeater Crossbow
        { id = 22380 }, --Simone's Cultivating Hammer Main Hand, Mace
    }
}
kQuestInstanceData.TheRuinsofAhnQiraj.Alliance[3] = {
    Servers = { AtlasCFM.Server.TURTLE1 },
    Title = ". Le Sac de Venin de Kurinnaxx tombe dans le",
    Id = 70001,
    Level = 60,
    Attain = 60,
    Aim = "Perdu dans les Sables",
    Location = "Archimage Xylem (Azshara " .. yellow .. "28,47" .. white .. ")",
    Note = red ..
        "Mage seulement" ..
        white ..
        ": quête préalable auprès du Garde-lore Lydros (Gouffre de Rage - Ouest ou Nord " ..
        yellow .. "[1] Bibliothèque" .. white .. "). Fragment d'Obsidienne Parfait en butin de " .. yellow .. "[3]" .. white .. ".",
    Prequest = "Rafraîchissement Arcanique -> Un Type de Convocation Spécial",
    Rewards = {
        Text = "Récompense :",
        { id = 83002 }, --Tome of Refreshment Ritual Pattern
    }
}
kQuestInstanceData.TheRuinsofAhnQiraj.Alliance[4] = {
    Servers = { AtlasCFM.Server.TURTLE1 },
    Title = "Yeux Noueux",
    Id = 42002,
    Level = 60,
    Attain = 60,
    Aim = "Trouvez l'épée à l'intérieur des Ruines d'Ahn’Qiraj.",
    Location = "Masse de Tentacules Noueux (Repaire de Bois-Brisé - Peroth'arn" .. yellow .. "[10]" .. white .. ")",
    Note = red ..
        "Pour démonistes uniquement !" ..
        white .. " Remettez-la à Lame d'Argent Enfouie dans le Sable (Ruines d'Ahn'Qiraj " .. yellow .. "? " .. white .. ").",
    Folgequest = "La Lame d'Argent -> Trempée de Pouvoir -> L'Appel de la Faille",
}

for i = 1, 4 do
    kQuestInstanceData.TheRuinsofAhnQiraj.Horde[i] = kQuestInstanceData.TheRuinsofAhnQiraj.Alliance[i]
end

--------------- The Stockade ---------------
kQuestInstanceData.TheStockade = {
    Story =
    "Les Mortemines sont un complexe pénitentiaire de haute sécurité, caché sous le quartier des canaux de la ville de Hurlevent. Présidé par le Gardien Thelwater, les Mortemines abritent des voleurs de bas étage, des insurgés politiques, des meurtriers et un certain nombre des criminels les plus dangereux de la région. Récemment, une révolte menée par les prisonniers a plongé les Mortemines dans un état de pandémonium - où les gardes ont été chassés et les détenus circulent librement. Le Gardien Thelwater a réussi à s'échapper de la zone de détention et recrute actuellement des aventuriers courageux pour s'infiltrer dans la prison et tuer le cerveau de l'insurrection - le rusé criminel Bazil Thredd.",
    Caption = "La Prison",
    Alliance = {},
    Horde = {}
}
kQuestInstanceData.TheStockade.Alliance[1] = {
    Title = "Ce qui se passait ailleurs…",
    Id = 386,
    Level = 25,
    Attain = 22,
    Aim = "Apportez la tête de Targorr le Terrifiant au Garde Berton à Comté-du-Lac.",
    Location = "Gardien Berton (Montagnes de la Rouge, Comté-du-Lac " .. yellow .. "26,46" .. white .. ")",
    Note = "Vous pouvez trouver Targorr à " .. yellow .. "[1]" .. white .. ".",
    Rewards = {
        Text = "Récompense : Choisissez-en une",
        { id = 3400 }, --Lucine Longsword Main Hand, Sword
        { id = 1317 }, --Hardened Root Staff Staff
    }
}
kQuestInstanceData.TheStockade.Alliance[2] = {
    Title = "Crime et Châtiments",
    Id = 377,
    Level = 26,
    Attain = 22,
    Aim = "Le conseiller Millstipe de Sombre-Comté désire que vous lui rapportiez la main de Dextren Ward.",
    Location = "Millstipe (Bois de la Pénombre - Sombre-Comté " .. yellow .. "72,47" .. white .. ")",
    Note = "Vous pouvez trouver Dextren à " .. yellow .. "[5]" .. white .. ".",
    Rewards = {
        Text = "Récompense : Choisissez-en une",
        { id = 2033 }, --Ambassador's Boots Feet, Leather
        { id = 2906 }, --Darkshire Mail Leggings Legs, Mail
    }
}
kQuestInstanceData.TheStockade.Alliance[3] = {
    Title = "Écraser la rébellion",
    Id = 387,
    Level = 26,
    Attain = 22,
    Aim =
    "Tuez 10 Prisonniers, 8 Détenus et 8 Insurgés dans la Prison pour le Gardien Thelwater de Hurlevent.",
    Location = "Gardien Thelwater (Hurlevent - Les Mortemines " .. yellow .. "41,58" .. white .. ")",
}
kQuestInstanceData.TheStockade.Alliance[4] = {
    Title = "La couleur du Sang",
    Id = 388,
    Level = 26,
    Attain = 22,
    Aim = "Rapporter 10 foulards en laine rouge à Nikova Raskol de Hurlevent.",
    Location = "Nikova Raskol (Hurlevent - Vieille Ville " .. yellow .. "73,46" .. white .. ")",
    Note = "Tous les monstres trouvés à l'intérieur de l'instance laissent tomber des Bandanas en Laine Rouge.",
}
kQuestInstanceData.TheStockade.Alliance[5] = {
    Title = "Fureur dans les Profondeurs",
    Id = 378,
    Level = 27,
    Attain = 22,
    Aim = "Rapportez la tête de Kam Furie-du-fond à Motley Garmaçon à Dun Modr.",
    Location = "Motley Garmason (Paluns - Dun Modr " .. yellow .. "49,18" .. white .. ")",
    Note = "La quête précédente peut aussi être obtenue auprès de Motley. Vous pouvez trouver Kam Furieprofonde à " ..
        yellow .. "[2]" .. white .. ".",
    Prequest = "La Guerre des Sombresforges",
    Rewards = {
        Text = "Récompense : Choisissez-en une",
        { id = 3562 }, --Belt of Vindication Waist, Leather
        { id = 1264 }, --Headbasher Two-Hand, Mace
    }
}
kQuestInstanceData.TheStockade.Alliance[6] = {
    Title = "Les Emeutes de la Prison",
    Id = 391,
    Level = 29,
    Attain = 16,
    Aim = "Tuez Bazil Thredd et rapportez sa tête au Gardien Thelwater, à la Prison.",
    Location = "Gardien Thelwater (Hurlevent - Les Mortemines " .. yellow .. "41,58" .. white .. ")",
    Note = "Pour plus de détails sur la quête précédente, voir " ..
        yellow ..
        "[Les Mortemines, La Confrérie des Défilae]" ..
        white .. ".\nVous pouvez trouver Bazil Thredd à " .. yellow .. "[4]" .. white .. ".",
    Prequest = "La Confrérie des Défilae -> Bazil Thredd",
    Folgequest = "Le Visiteur Curieux",
}
kQuestInstanceData.TheStockade.Alliance[7] = {
    Servers = { AtlasCFM.Server.TURTLE1 },
    Title = "La Recherche à la Prison",
    Id = 55221,
    Level = 24,
    Attain = 18,
    Aim = "Plongez dans la Prison et trouvez des informations sur Martin Corinth.",
    Location = "Maître Mathias Shaw <Chef de SI:7> (Hurlevent - Vieille Ville, quartier des Voleurs " ..
        yellow .. "75.8,59.8" .. white .. ")",
    Note = "Vous pouvez trouver les informations de Martin Corinth dans la Caisse de Documents Scellés " ..
        yellow ..
        "[1]" ..
        white ..
        " dans la pièce en face de l'entrée du donjon.\nLa chaîne de quêtes commence avec la quête 'Découvrir le Mystère' auprès de Seigneur Commandant Ryke (Paluns - Vigie du Faucon " ..
        yellow ..
        "36.4,67.3" .. white .. " sous la tente)\nVous recevrez la récompense après avoir terminé la dernière quête de la chaîne de quêtes.",
    Prequest = "Rapport de Robb",
    Folgequest = "Enquête sur Corinth",
    Rewards = {
        Text = "Récompense : Choisissez-en une",
        { id = 81416 }, --Valiant Medallion Neck
        { id = 81417 }, --Ambient Talisman Neck
        { id = 81418 }, --Magnificent Necklace Neck
    }
}

--------------- The Sunken Temple ---------------
kQuestInstanceData.TheSunkenTemple = {
    Story =
    "Il y a plus de mille ans, le puissant Empire Gurubashi fut déchiré par une immense guerre civile. Un groupe influent de prêtres trolls, connus sous le nom d'Atal'ai, tenta de ramener un ancien dieu du sang nommé Hakkar le Dépouilleur d'Âmes. Bien que les prêtres aient été vaincus et finalement exilés, le grand empire troll s'effondra sur lui-même. Les prêtres exilés s'enfuirent loin au nord, dans le Marais des Chagrins. Là, ils érigèrent un grand temple dédié à Hakkar - où ils pouvaient préparer son arrivée dans le monde physique. Le grand Aspect dragon, Ysera, apprit les plans des Atal'ai et détruisit le temple sous les marais. À ce jour, les ruines immergées du temple sont gardées par les dragons verts qui empêchent quiconque d'entrer ou de sortir. Cependant, on croit que certains des fanatiques Atal'ai ont peut-être survécu à la colère d'Ysera - et se sont à nouveau consacrés au sombre service de Hakkar.",
    Caption = "Le temple englouti",
    Alliance = {},
    Horde = {}
}
kQuestInstanceData.TheSunkenTemple.Alliance[1] = {
    Title = "Dans le temple d'Atal'Hakkar",
    Id = 1475,
    Level = 50,
    Attain = 41,
    Aim = "Rassembler 10 Tablettes atal'ai pour Brohann Ventrabière à Hurlevent.",
    Location = "Brohann Caskbelly (Hurlevent - Quartier des Nains " .. yellow .. "64,20" .. white .. ")",
    Note =
    "La ligne de pré-quêtes provient du même PNJ et comporte plusieurs étapes.\nVous pouvez trouver les Tablettes partout dans le Temple, à l'extérieur comme à l'intérieur de l'instance.",
    Prequest = "À la Recherche du Temple -> Le Conte de Rhapsodie",
    Rewards = {
        Text = "Récompense :",
        { id = 1490 }, --Guardian Talisman Trinket
    }
}
kQuestInstanceData.TheSunkenTemple.Alliance[2] = {
    Title = "Brouillard maléfique",
    Id = 4143,
    Level = 52,
    Attain = 47,
    Aim = "Récupérez 5 Échantillons de brume atal'ai puis retournez voir Muigin dans le cratère d'Un'Goro.",
    Location = "Gregan Brassegueule (Féralas " .. yellow .. "45,25" .. white .. ")",
    Note = "La pré-quête 'Muigin et Larion' commence auprès de Muigin (Cratère d'Un'Goro - Refugie du Marshal " ..
        yellow .. "42,9" .. white .. "). Vous obtenez la Brume des Profonds Lurkers, vers Fangeux ou Oozes dans le Temple.",
    Prequest = "Muigin et Larion -> Une visite à Gregan",
}
kQuestInstanceData.TheSunkenTemple.Alliance[3] = {
    Title = "Dans les profondeurs",
    Id = 3446,
    Level = 51,
    Attain = 46,
    Aim = "Trouver l'Autel d'Hakkar dans le Temple englouti du marais des Chagrins.",
    Location = "Marvon Rivetseeker (Tanaris " .. yellow .. "52,45" .. white .. ")",
    Note = "L'Autel est à " ..
        yellow ..
        "[1]" ..
        white ..
        ".\nLa suite de quêtes de l'Alliance commence auprès d'Angelas Moonbreeze (Feralas - Fort de Feathermoon " ..
        yellow ..
        "31.8,45.6" ..
        white ..
        ") avec la quête 'Le Temple Englouti'.\nLa suite de quêtes de la Horde commence auprès du Sorcier Uzer'i (Feralas - Camp Mojache " ..
        yellow .. "74.4,43.4" .. white .. ") avec la quête 'Le Temple Englouti'.",
    Prequest = "Le Cercle de Pierre",
    Folgequest = "Le Secret du Cercle",
}
kQuestInstanceData.TheSunkenTemple.Alliance[4] = {
    Title = "Le secret du cercle",
    Id = 3447,
    Level = 51,
    Attain = 46,
    Aim = "Voyager jusqu'au Temple englouti et découvrir le secret du cercle de statues.",
    Location = "Autel de Hakkar (Temple Englouti " .. yellow .. "1" .. white .. ")",
    Note = "Vous trouvez les statues à " .. yellow .. "[1]" .. white .. ". Voir la carte pour l'ordre de leur activation.",
    Prequest = "Dans les Profondeurs",
    Rewards = {
        Text = "Récompense :",
        { id = 10773 }, --Hakkari Urn Container
    }
}
kQuestInstanceData.TheSunkenTemple.Alliance[5] = {
    Title = "Le dieu Hakkar",
    Id = 3528,
    Level = 53,
    Attain = 40,
    Aim = "Apportez l'Œuf d'Hakkar rempli à Yeh'kinya dans Tanaris.",
    Location = "Yeh'kinya (Tanaris - Port de Steamwheedle " .. yellow .. "66,22" .. white .. ")",
    Note = "La suite de quêtes commence avec 'Esprits Stridents' au même PNJ (Voir " ..
        yellow ..
        "[Zul'Farrak]" ..
        white ..
        ").\nVous devez utiliser l'Oeuf à " ..
        yellow ..
        "[3]" ..
        white ..
        " pour commencer l'Événement. Une fois qu'il commence, des ennemis apparaissent et vous attaquent. Certains d'entre eux laissent tomber le sang de Hakkar. Avec ce sang, vous pouvez éteindre les torches autour du cercle. Après cela, l'Avatar de Hakkar apparaît. Vous le tuez et récupérez 'l'Essence de Hakkar' que vous utilisez pour remplir l'œuf.",
    Prequest = "Esprits Stridents -> L'Ancien Œuf",
    Rewards = {
        Text = "Récompense : Choisissez-en une",
        { id = 10749 }, --Avenguard Helm Head, Plate
        { id = 10750 }, --Lifeforce Dirk One-Hand, Dagger
        { id = 10751 }, --Gemburst Circlet Head, Cloth
    }
}
kQuestInstanceData.TheSunkenTemple.Alliance[6] = {
    Title = "Jammal'an le Prophète",
    Id = 1446,
    Level = 53,
    Attain = 38,
    Aim = "L'Exilé atal'ai des Hinterlands veut la Tête de Jammal'an.",
    Location = "L'Exilé Atal'ai (Les Hinterlands " .. yellow .. "33,75" .. white .. ")",
    Note = "Vous trouvez Jammal'an à " .. yellow .. "[4]" .. white .. ".",
    Rewards = {
        Text = "Récompense : Choisissez-en une",
        { id = 11123 }, --Rainstrider Leggings Legs, Cloth
        { id = 11124 }, --Helm of Exile Head, Mail
    }
}
kQuestInstanceData.TheSunkenTemple.Alliance[7] = {
    Title = "L'Essence d'Eranikus",
    Id = 3373,
    Level = 55,
    Attain = 48,
    Aim = "Placer l'Essence d'Eranikus dans le Réceptacle d'essence situé dans son antre dans le Temple englouti.",
    Location = "L'Essence d'Eranikus (tombée de l'Ombre d'Eranikus " .. yellow .. "[6]" .. white .. ")",
    Note = "Vous trouvez la Fontaine d'Essence à côté de l'endroit où se trouve l'Ombre d'Eranikus à " ..
        yellow ..
        "[6]" ..
        white ..
        ".\n" ..
        red ..
        "Ne" ..
        white ..
        " vendez ni ne jetez le bijou de récompense Essence Enchaînée d'Eranikus. Vous en aurez besoin pour la prochaine quête auprès d'Itharius (Marécages des Chagrins - Grotte d'Itharius " ..
        yellow .. "[13.6,71.7]" .. white .. ", après lui avoir parlé, vous obtiendrez un objet qui commence la quête.",
    Folgequest = "L'Essence d'Eranikus",
    Rewards = {
        Text = "Récompense :",
        { id = 10455 }, --Chained Essence of Eranikus Trinket
    }
}
kQuestInstanceData.TheSunkenTemple.Alliance[8] = {
    Title = "Les trolls d'un même plumage…",
    Id = 8422,
    Level = 52,
    Attain = 50,
    Aim = "Apporter 6 Plumes vaudou des trolls du Temple englouti.",
    Location = "Impsy (Felwood " .. yellow .. "42,45" .. white .. ")",
    Note = red ..
        "Sorcier uniquement" ..
        white ..
        ": La plume tombe de chacun des trolls nommés sur les corniches surplombant la grande salle avec le trou au centre.",
    Prequest = "Une Demande d'Imp -> Le Mauvais Matériel",
    Rewards = {
        Text = "Récompense : Choisissez-en une",
        { id = 20536 }, --Soul Harvester Staff
        { id = 20534 }, --Abyss Shard Trinket
        { id = 20530 }, --Robes of Servitude Chest, Cloth
    }
}
kQuestInstanceData.TheSunkenTemple.Alliance[9] = {
    Title = "Plumes vaudou",
    Id = 8425,
    Level = 52,
    Attain = 50,
    Aim = "Apportez les Plumes vaudou des trolls du Temple englouti au Héros de la Horde tombé au combat.",
    Location = "Héros Déchu de la Horde (Marais des Chagrins " .. yellow .. "34,66" .. white .. ")",
    Note = red ..
        "Guerrier uniquement" ..
        white ..
        ": La plume tombe de chacun des trolls nommés sur les corniches surplombant la grande salle avec le trou au centre.\nLa suite de quêtes de la Horde commence à Orgrimmar chez le maître d'armes Sorek " ..
        yellow .. "80.4,32.3" .. white .. ".",
    Prequest = "Un Esprit Troublé -> Guerre contre les Ombreservants",
    Rewards = {
        Text = "Récompense : Choisissez-en une",
        { id = 20521 }, --Fury Visor Head, Plate
        { id = 20130 }, --Diamond Flask Trinket
        { id = 20517 }, --Razorsteel Shoulders Shoulder, Plate
    }
}
kQuestInstanceData.TheSunkenTemple.Alliance[10] = {
    Title = "Un meilleur ingrédient",
    Id = 9053,
    Level = 52,
    Attain = 50,
    Aim = "Récupérez une Liane putride sur le Gardien au fond du Temple englouti et revenez voir Torwa le Guide.",
    Location = "Torwa Sentinelle (Cratère d'Un'Goro " .. yellow .. "72,76" .. white .. ")",
    Note = red ..
        "Druide uniquement" ..
        white ..
        ": La Vigne Putride tombe d'Atal'alarion qui est invoqué à " ..
        yellow .. "[1]" .. white .. " en activant les statues dans l'ordre indiqué sur la carte.",
    Prequest = "Torwa Sentinelle -> Test Toxique",
    Rewards = {
        Text = "Récompense : Choisissez-en une",
        { id = 22274 }, --Grizzled Pelt Chest, Leather
        { id = 22272 }, --Forest's Embrace Chest, Leather
        { id = 22458 }, --Moonshadow Stave Staff
    }
}
kQuestInstanceData.TheSunkenTemple.Alliance[11] = {
    Title = "Le drake vert",
    Id = 8232,
    Level = 52,
    Attain = 50,
    Aim =
    "Apportez la Dent de Morphaz à Ogtinc en Azshara. Ogtinc demeure au sommet des falaises au nord-est des ruines d'Eldarath.",
    Location = "Ogtinc (Azshara " .. yellow .. "42,43" .. white .. ")",
    Note = red .. "Chasseur uniquement" .. white .. ": Morphaz se trouve à " .. yellow .. "[5]" .. white .. ".",
    Prequest = "Le Charme du Chasseur -> Frappe des Vagues",
    Rewards = {
        Text = "Récompense : Choisissez-en une",
        { id = 20083 }, --Hunting Spear Polearm
        { id = 19991 }, --Devilsaur Eye Trinket
        { id = 19992 }, --Devilsaur Tooth Trinket
    }
}
kQuestInstanceData.TheSunkenTemple.Alliance[12] = {
    Title = "Détruire Morphaz",
    Id = 8253,
    Level = 52,
    Attain = 50,
    Aim = "Récupérer le Fragment d'arcane sur Morphaz et le rendre à l'archimage Xylem.",
    Location = "Archimage Xylem (Azshara " .. yellow .. "29,40" .. white .. ")",
    Note = red .. "Mage seulement" .. white .. ": Morphaz se trouve à " .. yellow .. "[5]" .. white .. ".",
    Prequest = "Poussière Magique -> Le Corail de la Sirène",
    Rewards = {
        Text = "Récompense : Choisissez-en une",
        { id = 20035 }, --Glacial Spike One-Hand, Dagger
        { id = 20037 }, --Arcane Crystal Pendant Neck
        { id = 20036 }, --Fire Ruby Trinket
    }
}
kQuestInstanceData.TheSunkenTemple.Alliance[13] = {
    Title = "Sang de Morphaz",
    Id = 8257,
    Level = 52,
    Attain = 50,
    Aim =
    "Tuez Morphaz dans le temple englouti d'Atal'Hakkar, et ramenez son sang à Greta Sabot-de-mousse à Gangrebois. L'entrée du temple englouti se trouve dans le marais des Chagrins.",
    Location = "Ogtinc (Azshara " .. yellow .. "42,43" .. white .. ")",
    Note = red ..
        "Prêtre uniquement" ..
        white ..
        ": Morphaz se trouve à " ..
        yellow ..
        "[5]" .. white .. ". Greta Hoofmousse se trouve à Bois des Chants - Sanctuaire Émeraude (" .. yellow .. "51,82" .. white .. ").",
    Prequest = "Aide Cénarienne -> L'Ichor de Non-Mort",
    Rewards = {
        Text = "Récompense : Choisissez-en une",
        { id = 19990 }, --Blessed Prayer Beads Trinket
        { id = 20082 }, --Woestave Wand
        { id = 20006 }, --Circle of Hope Ring
    }
}
kQuestInstanceData.TheSunkenTemple.Alliance[14] = {
    Title = "La clé d'azur",
    Id = 8236,
    Level = 52,
    Attain = 50,
    Aim = "Rendre la Clé d'azur au seigneur Jorach Ravenholdt.",
    Location = "Archimage Xylem (Azshara " .. yellow .. "29,40" .. white .. ")",
    Note = red ..
        "Voleur uniquement" ..
        white ..
        ": La Clé Azurée tombe de Morphaz à " ..
        yellow ..
        "[5]" ..
        white .. ". Seigneur Jorach Ravenholdt est dans les montagnes d'Alterac - Ravenholdt (" .. yellow .. "86,79" .. white .. ").",
    Prequest = "Une demande simple -> Fragments codés",
    Rewards = {
        Text = "Récompense : Choisissez-en une",
        { id = 19984 }, --Ebon Mask Head, Leather
        { id = 20255 }, --Whisperwalk Boots Feet, Leather
        { id = 19982 }, --Duskbat Drape Back
    }
}
kQuestInstanceData.TheSunkenTemple.Alliance[15] = {
    Title = "Eranikus, le tyran du Rêve",
    Id = 8733,
    Level = 60,
    Attain = 60,
    Aim = "Rendez-vous sur Teldrassil et trouvez l'agent de Malfurion à l'extérieur des remparts de Darnassus.",
    Location = "Malfurion Stormrage (Apparaît à l'Ombre d'Eranikus " .. yellow .. "[8]" .. white .. ")",
    Note = "Sylve-lumière de la forêt (Teldrassil " .. yellow .. "37,47" .. white .. ")",
    Prequest = "La Charge des Vols de Dragons",
    Folgequest = "Tyrande et Remulos",
}
kQuestInstanceData.TheSunkenTemple.Alliance[16] = {
    Servers = { AtlasCFM.Server.TURTLE1 },
    Title = "Par tous les moyens nécessaires IV",
    Id = 40400,
    Level = 53,
    Attain = 47,
    Aim =
    "Voyagez au Temple englouti, trouvez le Dragonien Hazzas, tuez-le et rapportez le Cœur de Hazzas à Niremius Darkwind.",
    Location = "Niremius Darkwind (Gangrefeu " .. yellow .. "40,30" .. white .. ")",
    Note = "Lâché par [7] boss. Récompense de la quête suivante.",
    Prequest = "Par tous les moyens nécessaires I -> Par tous les moyens nécessaires II -> Par tous les moyens nécessaires III",
    Folgequest = "Par tous les moyens nécessaires V",
    Rewards = {
        Text = "Récompense :",
        { id = 60536 }, --Darkwind Glaive One-Hand, Sword
    }
}
kQuestInstanceData.TheSunkenTemple.Alliance[17] = {
    Title = "Forger la pierre de pouvoir",
    Id = 8418,
    Level = 52,
    Attain = 50,
    Aim = "Apportez des Plumes vaudou ambres, bleues et vertes.",
    Location = "Commandant Ashlam Valorfist (Maleterres de l'Ouest - Camp Frigidelame " .. yellow .. "43,85" .. white .. ")",
    Note = red ..
        "Paladin uniquement" ..
        white ..
        ": La plume tombe de chacun des trolls nommés sur les corniches surplombant la grande salle avec le trou au centre.",
    Prequest = "Pierres de Fléau inertes",
    Rewards = {
        Text = "Récompense : 1 et 2 ou 3 ou 4",
        { id = 20620 }, --Holy Mightstone Enchant
        { id = 20504 }, --Lightforged Blade Two-Hand, Sword
        { id = 20512 }, --Sanctified Orb Trinket
        { id = 20505 }, --Chivalrous Signet Ring
    }
}
kQuestInstanceData.TheSunkenTemple.Alliance[18] = {
    Servers = { AtlasCFM.Server.TURTLE1 },
    Title = "Dans le Rêve III",
    Id = 40959,
    Level = 60,
    Attain = 58,
    Aim =
    "Rassemblez un Fragment de Liaison auprès des Brise-falaise en Azshara, un Prisma Arcanique Surchargé des Torrents Arcanes dans l'aile Ouest de Hache-tripes, un Éclat du Dormeur de Tisserand dans le Temple englouti et une Baguette d' arcanite. Rapportez les objets collectés à Itharius dans le Marais des Chagrins.",
    Location = "Ralathius (Hyjal - Nordanaar " .. yellow .. "85,30" .. white .. ")",
    Note = "Tisseur " ..
        yellow ..
        "[6]" ..
        white ..
        " 1 des 4 dragons lâche l'Éclat du Dormeur, apparaîtra après avoir tué Jammal'an le Prophète " ..
        yellow ..
        "[4]" .. white .. ". La barrière du Prophète disparaîtra après avoir dégagé 6 balcons " .. blue .. "[C]" ..
        white ..
        "\nEn terminant cette suite de quêtes, vous obtenez le collier et vous pourrez entrer dans l'instance de raid Hyjal Sanctum Émeraude.",
    Prequest = "Dans le Rêve I -> Dans le Rêve II",
    Folgequest = "Dans le Rêve IV",
    Rewards = {
        Text = "Récompense :",
        { id = 50545 }, --Gemstone of Ysera Neck
    }
}
kQuestInstanceData.TheSunkenTemple.Alliance[19] = {
    Servers = { AtlasCFM.Server.TURTLE1 },
    Title = "La Canne du Marcheur du Faille",
    Id = 41323,
    Level = 54,
    Attain = 30,
    Aim = "Retournez avec la Canne du Marcheur du Faille auprès d'Akh Z'ador en Azshara.",
    Location = "Akh Z'ador (Azshara " .. yellow .. "51,37" .. white .. ")",
    Note = "Début de la suite de quêtes auprès de Sanv K'la (Marais des Chagrins " ..
        yellow ..
        "25, 30" ..
        white ..
        "). Jammal'an le Prophète " ..
        yellow .. "[4]." .. white .. "\nEn terminant cette suite de quêtes, vous obtenez une Gemme de Draenethyst Pur.",
    Prequest = "Le Charme de Sanv -> Trouver Akh Z'ador -> Fatigue de Faille : Corps",
    Folgequest = "Novice dans une terre stérile",
    Rewards = {
        Text = "Récompense :",
        { id = 41385 }, --Pure Draenethyst Gemstone Quest Item
    }
}
kQuestInstanceData.TheSunkenTemple.Horde[1] = {
    Title = "Le temple d'Atal'Hakkar",
    Id = 1445,
    Level = 50,
    Attain = 38,
    Aim = "Rassembler 20 Fétiches d'Hakkar et les apporter à Fel'Zerul à Pierrêche.",
    Location = "Fel'Zerul (Marais des Chagrins - Stonard " .. yellow .. "47,54" .. white .. ")",
    Note = "Tous les ennemis dans le Temple lâchent des fétiches.\nLa suite de quêtes commence à Fel'Zerul (Marais des Chagrins - Stonard " ..
        yellow .. "47,54" .. white .. ")",
    Prequest = "Bassin des Larmes -> Retournez à Fel'Zerul",
    Rewards = kQuestInstanceData.TheSunkenTemple.Alliance[1].Rewards
}
kQuestInstanceData.TheSunkenTemple.Horde[2] = {
    Title = "Carburant de baguette",
    Id = 4146,
    Level = 52,
    Attain = 47,
    Aim = "Remettre la Baguette déchargée et 5 Échantillons de brume atal'ai à Larion au refuge des Marshal.",
    Location = "Liv Rizzlefix (Tarides " .. yellow .. "62,38" .. white .. ")",
    Note = "La pré-quête 'Larion et Muigin' commence à Larion (Cratère d'Un'Goro " ..
        yellow .. "45,8" .. white .. "). Vous obtenez la Brume des Profonds Lurkers, vers Fangeux ou Oozes dans le Temple.",
    Prequest = "Larion et Muigin -> Atelier de Marvon",
}
for i = 3, 16 do
    kQuestInstanceData.TheSunkenTemple.Horde[i] = kQuestInstanceData.TheSunkenTemple.Alliance[i]
end
kQuestInstanceData.TheSunkenTemple.Horde[17] = {
    Title = "Vaudou !",
    Id = 8413,
    Level = 52,
    Attain = 50,
    Aim = "Apportez les Plumes vaudou à Bath'rah la Vigie des vents.",
    Location = "Bath'rah le Gardien du Vent (Montagnes d'Alterac " .. yellow .. "80,67" .. white .. ")",
    Note = red ..
        "Chaman uniquement" ..
        white ..
        ": La plume tombe de chacun des trolls nommés sur les corniches surplombant la grande salle avec le trou au centre.",
    Prequest = "Totem spirituel",
    Rewards = {
        Text = "Récompense : Choisissez-en une",
        { id = 20369 }, --Azurite Fists Hands, Mail
        { id = 20503 }, --Enamored Water Spirit Trinket
        { id = 20556 }, --Wildstaff Staff
    }
}
kQuestInstanceData.TheSunkenTemple.Horde[18] = {
    Servers = { AtlasCFM.Server.TURTLE1 },
    Title = "La Crise de Maul'ogg VII",
    Id = 40270,
    Level = 54,
    Attain = 45,
    Aim =
    "Pénétrez dans les profondeurs du Temple d'Atal'Hakkar et récupérez la Canne Atal'ai, puis apportez-la à Insom'ni pour terminer le sort.",
    Location = "Insom'ni <Le Grand Ermite> (Île de Kazon, au nord de l'île de Gillijim " ..
        yellow .. "57.2,10.1" .. white .. ")",
    Note = "Canne Atal'ai dans le petit coffre en bois vert sur le sol derrière Jammal'an le Prophète " ..
        yellow ..
        "[4]" ..
        white ..
        ".\nLa suite de quêtes commence à Haz'gorg le Grand Voyant (Vallée de Strangleronce - Île de Gillijim (à l'ouest de Baie-du-Butin) - Refuge de Maul'Ogg, à l'intérieur de la grotte sud-est " ..
        yellow .. "78.1,81" .. white .. ".)\nVous recevrez la récompense en terminant la dernière quête de la suite de quêtes.",
    Prequest = "La Crise de Maul'ogg VI",
    Folgequest = "La Crise de Maul'ogg VIII",
    Rewards = {
        Text = "Récompense : Choisissez-en une",
        { id = 60346 }, --The Ogre Mantle Shoulder, Leather
        { id = 60347 }, --Staff of the Ogre Seer Staff
        { id = 60348 }, --Favor of Cruk'Zogg Neck
    }
}
kQuestInstanceData.TheSunkenTemple.Horde[19] = {
    Servers = { AtlasCFM.Server.TURTLE1 },
    Title = "Dans le Rêve III",
    Id = 40959,
    Level = 60,
    Attain = 58,
    Aim =
    "Rassemblez un Fragment de Liaison auprès des Brise-falaise en Azshara, un Prisma Arcanique Surchargé des Torrents Arcanes dans l'aile Ouest de Hache-tripes, un Éclat du Dormeur de Tisserand dans le Temple englouti et une Baguette d' arcanite. Rapportez les objets collectés à Itharius dans le Marais des Chagrins.",
    Location = "Ralathius (Hyjal - Nordanaar " .. yellow .. "85,30" .. white .. ")",
    Note = "Tisseur " ..
        yellow ..
        "[6]" ..
        white ..
        " 1 des 4 dragons lâche l'Éclat du Dormeur, apparaîtra après avoir tué Jammal'an le Prophète " ..
        yellow ..
        "[4]" .. white .. ". La barrière du Prophète disparaîtra après avoir dégagé 6 balcons " .. blue .. "[C]" ..
        white ..
        "\nEn terminant cette suite de quêtes, vous obtenez le collier et vous pourrez entrer dans l'instance de raid Hyjal Sanctum Émeraude.",
    Prequest = "Dans le Rêve I -> Dans le Rêve II",
    Folgequest = "Dans le Rêve IV",
    Rewards = {
        Text = "Récompense :",
        { id = 50545 }, --Gemstone of Ysera Neck
    }
}
kQuestInstanceData.TheSunkenTemple.Horde[20] = {
    Servers = { AtlasCFM.Server.TURTLE1 },
    Title = "La Canne du Marcheur du Faille",
    Id = 41323,
    Level = 54,
    Attain = 30,
    Aim = "Retournez avec la Canne du Marcheur du Faille auprès d'Akh Z'ador en Azshara.",
    Location = "Akh Z'ador (Azshara " .. yellow .. "51,37" .. white .. ")",
    Note = "Début de la suite de quêtes auprès de Sanv K'la (Marais des Chagrins " ..
        yellow ..
        "25, 30" ..
        white ..
        "). Jammal'an le Prophète " ..
        yellow .. "[4]." .. white .. "\nEn terminant cette suite de quêtes, vous obtenez une Gemme de Draenethyst Pur.",
    Prequest = "Le Charme de Sanv -> Trouver Akh Z'ador -> Fatigue de Faille : Corps",
    Folgequest = "Novice dans une terre stérile",
    Rewards = {
        Text = "Récompense :",
        { id = 41385 }, --Pure Draenethyst Gemstone Quest Item
    }
}

--------------- Temple of Ahn'Qiraj ---------------
kQuestInstanceData.TheTempleofAhnQiraj = {
    Story =
    "Au cœur d'Ahn'Qiraj se trouve un ancien complexe de temples. Construit à l'époque avant l'histoire enregistrée, il est à la fois un monument aux dieux indicibles et un immense terrain de reproduction pour l'armée qiraji. Depuis la fin de la Guerre des Sables Changeantes il y a mille ans, les Empereurs Jumeaux de l'empire qiraji ont été piégés à l'intérieur de leur temple, à peine contenus derrière la barrière magique érigée par le dragon de bronze Anachronos et les elfes de la nuit. Maintenant que le Sceptre des Sables Changeantes a été reconstitué et que le sceau a été brisé, l'accès au sanctum intérieur d'Ahn'Qiraj est ouvert. Au-delà de la folie rampante des ruches, sous le Temple d'Ahn'Qiraj, des légions de qiraji se préparent à l'invasion. Ils doivent être arrêtés à tout prix avant de pouvoir déchaîner de nouveau leurs armées insectoïdes voraces sur Kalimdor, et qu'une seconde Guerre des Sables Changeantes éclate !",
    Caption = "Le temple d'Ahn'Qiraj",
    Alliance = {},
    Horde = {}
}
kQuestInstanceData.TheTempleofAhnQiraj.Alliance[1] = {
    Title = "L'héritage de C'Thun",
    Id = 8801,
    Level = 60,
    Attain = 60,
    Aim = "Remettre l'Oeil de C'Thun a Caelastrasz, dans le temple d'Ahn'Qiraj.",
    Location = "Œil de C'Thun (droppé par C'Thun " .. yellow .. "[9]" .. white .. ")",
    Note = "Caelestrasz (Temple d’Ahn’Qiraj " .. yellow .. "2'" .. white .. ")\nLes récompenses listées concernent le suivi.",
    Folgequest = "Le Sauveur de Kalimdor",
    Rewards = {
        Text = "Récompense : Choisissez-en une",
        { id = 21712 }, --Amulet of the Fallen God Neck
        { id = 21710 }, --Cloak of the Fallen God Back
        { id = 21709 }, --Ring of the Fallen God Ring
    }
}
kQuestInstanceData.TheTempleofAhnQiraj.Alliance[2] = {
    Title = "Les secrets des Qiraji",
    Id = 8784,
    Level = 60,
    Attain = 60,
    Aim = "Remettre l'Ancien artéfact qiraji aux dragons qui se cachent près de l'entrée du temple.",
    Location = "Ancien artefact Qiraji (chute aléatoire dans le temple d’Ahn’Qiraj)",
    Note = "Tourne vers Andorgos (Temple d’Ahn’Qiraj " .. yellow .. "1'" .. white .. ").",
}
kQuestInstanceData.TheTempleofAhnQiraj.Horde[1] = kQuestInstanceData.TheTempleofAhnQiraj.Alliance[1]
kQuestInstanceData.TheTempleofAhnQiraj.Horde[2] = kQuestInstanceData.TheTempleofAhnQiraj.Alliance[2]

--------------- Zul'Farrak ---------------
kQuestInstanceData.ZulFarrak = {
    Story =
    "Cette ville balayée par le soleil abrite les trolls Fureur des Sables, connus pour leur cruauté particulière et leur mysticisme sombre. Les légendes des trolls parlent d’une épée puissante appelée Sul’thraze le Fouet, une arme capable d’inspirer la peur et la faiblesse même aux ennemis les plus redoutables. Il y a longtemps, l’arme était divisée en deux. Cependant, des rumeurs circulent selon lesquelles les deux moitiés pourraient se trouver quelque part dans les murs de Zul’Farrak. Des rapports suggèrent également qu’un groupe de mercenaires fuyant Gadgetzan aurait erré dans la ville et se serait retrouvé piégé. Leur sort reste inconnu. Mais peut-être le plus troublant de tout sont les chuchotements étouffés d’une créature ancienne dormant dans un bassin sacré au cœur de la ville – un puissant demi-dieu capable de semer une destruction indicible sur tout aventurier assez insensé pour le réveiller.",
    Caption = "Zul’Farrak",
    Alliance = {},
    Horde = {}
}
kQuestInstanceData.ZulFarrak.Alliance[1] = {
    Title = "Médaillon de Nekrum",
    Id = 2991,
    Level = 47,
    Attain = 40,
    Aim = "Apportez le Médaillon de Nekrum à Thadius Sinissombre, dans les Terres Foudroyées.",
    Location = "Thadius Grimshade (Les Terres Diaboliques - Donjon Nethergarde " .. yellow .. "66,19" .. white .. ")",
    Note = "La ligne de quête commence au Maître Gryphon Talonaxe (Les Terres Profondes - Forteresse de Wildhammer " ..
        yellow ..
        "9,44" ..
        white ..
        "). \nNekrum apparaît à " .. yellow .. "[4]" .. white .. " avec la dernière foule, vous combattez pour l’événement du Temple.",
    Prequest = "Cages en écorce de détriment -> Thadius Grimshade",
    Folgequest = "La Divination",
}
kQuestInstanceData.ZulFarrak.Alliance[2] = {
    Title = "Agent durcissant troll",
    Id = 3042,
    Level = 45,
    Attain = 40,
    Aim = "Apporter 20 Fioles d'agent durcissant troll à Trenton Martelume, à Gadgetzan.",
    Location = "Trenton Lighthammer (Tanaris - Gadgetzan " .. yellow .. "51,28" .. white .. ")",
    Note = "Chaque Troll peut lâcher les Tempéraments.",
}
kQuestInstanceData.ZulFarrak.Alliance[3] = {
    Title = "Les carapaces de scarabées",
    Id = 2865,
    Level = 45,
    Attain = 40,
    Aim = "Rapporter 5 Carapaces de scarabée intactes à Tran'rek à Gadgetzan.",
    Location = "Tran’rek (Tanaris - Gadgetzan " .. yellow .. "51,26" .. white .. ")",
    Note = "La demande commence à Krazek (Vallée Stranglethorn - Baie du Butin " ..
        yellow ..
        "25,77" ..
        white .. "). \nChaque scarabée peut lâcher les carapaces. Beaucoup de scarabées sont à " .. yellow .. "[2]" .. white .. ".",
    Prequest = "Tran’rek",
}
kQuestInstanceData.ZulFarrak.Alliance[4] = {
    Title = "Tiare des abysses",
    Id = 2846,
    Level = 46,
    Attain = 40,
    Aim = "Apportez la Tiare des abysses à Tabetha au marécage d'Âprefange.",
    Location = "Tabetha (Marais des Chagrins " .. yellow .. "46,57" .. white .. ")",
    Note = "L’Hydromancien Velratha laisse tomber la Tiare des Profondeurs à " .. yellow .. "[6]" .. white .. ".",
    Prequest = "La tâche de Tabetha",
    Rewards = {
        Text = "Récompenses :",
        { id = 9527 }, --Spellshifter Rod Staff
        { id = 9531 }, --Gemshale Pauldrons Shoulder, Plate
    }
}
kQuestInstanceData.ZulFarrak.Alliance[5] = {
    Title = "La prophétie de Mosh'aru",
    Id = 3527,
    Level = 47,
    Attain = 40,
    Aim = "Apportez les Première et Deuxième tablettes Mosh'Aru à Yeh'kinya, à Tanaris.",
    Location = "Yeh'kinya (Tanaris - Port de Steamwheedle " .. yellow .. "66,22" .. white .. ")",
    Note = "Vous obtenez la demande du même PNJ.\nLes Tablettes tombent de Theka le Martyr à " ..
        yellow .. "[2]" .. white .. " et Hydromancien Velratha à " .. yellow .. "[6]" .. white .. ".",
    Prequest = "Esprits Screecher",
    Folgequest = "L’Œuf Ancien",
}
kQuestInstanceData.ZulFarrak.Alliance[6] = {
    Title = "Bâtonnet divino-matic",
    Id = 2768,
    Level = 47,
    Attain = 40,
    Aim = "Apportez le Bâtonnet divino-matic à l'Ingénieur en chef Vizisanie, à Gadgetzan.",
    Location = "Ingénieur en chef Bilgewhizzle (Tanaris - Gadgetzan " .. yellow .. "52,28" .. white .. ")",
    Note = "Tu as la canne du sergent Bly. Vous pouvez le trouver à " ..
        yellow .. "[4]" .. white .. " après l’événement du Temple.",
    Rewards = {
        Text = "Récompense : Choisissez-en une",
        { id = 9533 }, --Masons Fraternity Ring Ring
        { id = 9534 }, --Engineer's Guild Headpiece Head, Leather
    }
}
kQuestInstanceData.ZulFarrak.Alliance[7] = {
    Title = "Gahz’rilla",
    Id = 2770,
    Level = 50,
    Attain = 40,
    Aim = "Rapporter l'Ecaille électrifiée de Gahz'rilla à Lachnouf Zéboulon dans les Salines.",
    Location = "Boulons en laiton Wizzle (Mille aiguilles - Mirage Raceway " .. yellow .. "78,77" .. white .. ")",
    Note = "Vous obtenez la demande de Klockmort Spannerspan (Dun Morogh - Installation de Récupération de Gnomeregan " ..
        yellow ..
        "23.6,28" ..
        white ..
        "). Il n’est pas nécessaire d’avoir la demande pour obtenir la quête Gahz’rilla.\nVous invoquez Gahz’rilla à " ..
        yellow ..
        "[6]" ..
        white ..
        " avec le maillet de Zul’Farrak.\nLe Maillet Sacré vient de Qiaga le Gardien (Les Terres Arrière-Terres - L’Autel de Zul " ..
        yellow .. "49,70" ..
        white ..
        ") et doit être achevé à l’autel de Jinta’Alor à " ..
        yellow .. "59,77" .. white .. " avant qu’elle ne puisse être utilisée à Zul’Farrak.",
    Prequest = "Les frères Brassbolts",
    Rewards = {
        Text = "Récompense :",
        { id = 11122 }, --Carrot on a Stick Trinket
    }
}
kQuestInstanceData.ZulFarrak.Alliance[8] = {
    Servers = { AtlasCFM.Server.TURTLE1 },
    Title = "Dérivant sur le sable",
    Id = 40519,
    Level = 46,
    Attain = 40,
    Aim =
    "Aventurez-vous à Zul’Farrak et trouvez les Vestiges Anciens des Trolls, puis ramenez-les à Hansu Go’sha aux Ruines de la Lune du Sud à Tanaris.",
    Location = "Hansu Go’sha (Tanaris " .. yellow .. "42,73" .. white .. ")",
    Note = "Dans la pièce avec le Sorcier Zum’Rah " ..
        yellow .. "[3]" .. white .. " Ancien récipient funéraire (petite boîte verte en bois).",
    Rewards = {
        Text = "Récompense :",
        { id = 60759 }, --Southmoon Pendant Neck
    }
}
kQuestInstanceData.ZulFarrak.Alliance[9] = {
    Servers = { AtlasCFM.Server.TURTLE1 },
    Title = "L’Ancien Farraki",
    Id = 41811,
    Level = 46,
    Attain = 40,
    Aim =
    "Aventurez-vous à Zul’Farrak, tuez Zel’jeb l’Ancien, puis retournez à Zalsu le Vagabond, que l’on trouve au sud de Zul’Farrak.",
    Location = "Zalsu le Vagabond (Tanaris " .. yellow .. "39,34" .. white .. ")",
    Note = "Zel’jeb l’Ancien " ..
        yellow .. "[8]" .. white .. ". Il te faut 'Flamme de Farrak' " .. yellow .. "[6]" .. white .. " Pour le tuer.",
    Rewards = {
        Text = "Récompense : Choisissez-en une",
        { id = 41916 }, --Dune Wanderer's Hauberk
        { id = 41917 }, --Desert Seeker's Pants
    }
}
kQuestInstanceData.ZulFarrak.Horde[1] = {
    Title = "Le dieu-araignée",
    Id = 2936,
    Level = 45,
    Attain = 40,
    Aim = "Lire la Tablette de Theka pour connaître le véritable nom du dieu-araignée des Fanécorces, puis retourner voir Maître Gadrin.",
    Location = "Maître Gadrin (Durotar - Village Sen'jin " .. yellow .. "55,74" .. white .. ")",
    Note =
        "La chaîne de quêtes commence à une Bouteille de Venin, qui se trouve sur les tables dans les villages trolls des Hinterlands.\nVous trouvez la Tablette à " ..
        yellow .. "[2]" .. white .. ".",
    Prequest = "Bouteilles de Venin -> Consulter Maître Gadrin",
    Folgequest = "Invocation de Shadra",
}
for i = 2, 9 do
    kQuestInstanceData.ZulFarrak.Horde[i] = kQuestInstanceData.ZulFarrak.Alliance[i]
end
kQuestInstanceData.ZulFarrak.Horde[10] = {
    Servers = { AtlasCFM.Server.TURTLE1 },
    Title = "Fin Ukorz Sandscalp",
    Id = 40527,
    Level = 48,
    Attain = 40,
    Aim = "Tuez Ukorz Sandscalp et Ruuzlu " ..
        yellow .. "[7]" .. white .. " dans Zul'Farrak pour le Champion Taza'go au Village de Sandmoon dans Tanaris.",
    Location =
    "Champion Taza'go (Tanaris - Village de Sandmoon ; coin nord-est de Tanaris, nord-ouest de Port de Tonnebière)",
    Note = "La chaîne de quêtes commence avec la quête 'Rédemption Sandfury I' auprès du Voyant Maz'ek dans le Village de Sandmoon (Tanaris) " ..
        yellow .. "59.1,17.1" .. white .. ".",
    Prequest = "Détresse des Sandfury",
    Rewards = {
        Text = "Récompense : Choisissez-en une",
        { id = 60764 }, --The Dune Blade Main Hand, Sword
        { id = 60765 }, --Sandmoon Greaves Legs, Mail
    }
}

--------------- Zul'Gurub ---------------
kQuestInstanceData.ZulGurub = {
    Story = {
        ["Page1"] =
        "Il y a plus de mille ans, le puissant Empire Gurubashi a été déchiré par une immense guerre civile. Un groupe influent de prêtres trolls, connus sous le nom des Atal'ai, a invoqué l'avatar d'un ancien et terrifiant dieu du sang nommé Hakkar le Dévoreur d'Âmes. Bien que les prêtres aient été vaincus et finalement exilés, le grand empire troll s'est effondré sur lui-même. Les prêtres exilés s'enfuirent loin au nord, dans le Marais des Chagrins, où ils érigèrent un grand temple pour Hakkar afin de préparer son arrivée dans le monde physique.",
        ["Page2"] =
        "Avec le temps, les prêtres Atal'ai découvrirent que la forme physique de Hakkar ne pouvait être invoquée que dans l'ancienne capitale de l'Empire Gurubashi, Zul'Gurub. Malheureusement, les prêtres ont rencontré un succès récent dans leur quête pour appeler Hakkar - les rapports confirment la présence du redouté Dévoreur d'Âmes au cœur des ruines Gurubashi.\n\nPour apaiser le dieu du sang, les trolls de la région se sont rassemblés et ont envoyé un contingent de Grands Prêtres dans la ville antique. Chaque prêtre était un puissant champion des Dieux Primordiaux - Chauve-souris, Panthère, Tigre, Araignée et Serpent - mais malgré leurs meilleurs efforts, ils sont tombés sous l'emprise de Hakkar. Maintenant, les champions et leurs aspects des Dieux Primordiaux alimentent la puissance impressionnante du Dévoreur d'Âmes. Tout aventurier assez courageux pour s'aventurer dans ces ruines inquiétantes doit vaincre les Grands Prêtres s'il veut avoir une chance d'affronter le puissant dieu du sang.",
        ["MaxPages"] = "2",
    },
    Caption = {
        "Zul’Gurub",
        "Zul'Gurub (page 2)",
    },
    Alliance = {},
    Horde = {}
}
kQuestInstanceData.ZulGurub.Alliance[1] = {
    Title = "Une collection de têtes",
    Id = 8201,
    Level = 60,
    Attain = 58,
    Aim = "Attachez 5 Têtes de canalistes, puis ramenez la Collection de têtes de Gurubashi à Exzhal sur l'île des Zandalar.",
    Location = "Exzhal (Vallée de Strangleronce - Île de Yojamba " .. yellow .. "15,15" .. white .. ")",
    Note = "Assurez-vous de piller tous les prêtres.",
    Rewards = {
        Text = "Récompense : Choisissez-en une",
        { id = 20213 }, --Belt of Shrunken Heads Waist, Plate
        { id = 20215 }, --Belt of Shriveled Heads Waist, Mail
        { id = 20216 }, --Belt of Preserved Heads Waist, Leather
        { id = 20217 }, --Belt of Tiny Heads Waist, Cloth
    }
}
kQuestInstanceData.ZulGurub.Alliance[2] = {
    Title = "Le cœur d'Hakkar",
    Id = 8183,
    Level = 60,
    Attain = 58,
    Aim = "Donnez le Cœur d'Hakkar à Molthor sur l'île de Yojamba.",
    Location = "Cœur de Hakkar (tombe de Hakkar " .. yellow .. "[11]" .. white .. ")",
    Note = "Molthor (Vallée de Strangleronce - Île Yojamba " .. yellow .. "15,15" .. white .. ")",
    Rewards = {
        Text = "Récompense : Choisissez-en une",
        { id = 19948 }, --Zandalarian Hero Badge Trinket
        { id = 19950 }, --Zandalarian Hero Charm Trinket
        { id = 19949 }, --Zandalarian Hero Medallion Trinket
    }
}
kQuestInstanceData.ZulGurub.Alliance[3] = {
    Title = "Mètre ruban de Nat",
    Id = 8227,
    Level = 60,
    Attain = 58,
    Aim = "Rendez le Mètre ruban de Nat à Nat Pagle, au marécage d'Âprefange.",
    Location = "Boîte de pêche cabossée (Zul'Gurub - Nord-Est par l'eau depuis l'île de Hakkar)",
    Note = "Nat Pagle se trouve dans le marécage de Chagrin (" ..
        yellow ..
        "59,60" ..
        white ..
        "). Remettre la quête vous permet d'acheter des Appâts de Raton-Boue à Nat Pagle pour invoquer Gahz'ranka dans Zul'Gurub.",
}
kQuestInstanceData.ZulGurub.Alliance[4] = {
    Title = "Le poison parfait",
    Id = 9023,
    Level = 60,
    Attain = 60,
    Aim = "Dirk Tonnebois, du Fort cénarien en Silithus, veut que vous lui rameniez la Glande à venin de Venoxis et la Glande à venin de Kurinaxx.",
    Location = "(Dirk Thunderwood à la Tanière des Cénarions veut que vous lui apportiez le Sacde Venin de Venoxis et le Sac de Venin de Kurinnaxx. " .. yellow .. "52,39" .. white .. ")",
    Note = "Dirk Thunderwood Silithus - Tanière des Cénarions " ..
        yellow .. "Zul’Gurub" .. white .. " à " .. yellow .. "[2]" .. white ..
        "Le Sac de Venin de Venoxis tombe du Grand-prêtre Venoxis dans " ..
        yellow .. "Ruines d'Ahn'Qiraj" .. white .. " à " .. yellow .. "[1]" .. white .. ".",
    Rewards = {
        Text = "Récompense : Choisissez-en une",
        { id = 22378 }, --Ravenholdt Slicer One-Hand, Sword
        { id = 22379 }, --Shivsprocket's Shiv Main Hand, Dagger
        { id = 22377 }, --The Thunderwood Poker One-Hand, Dagger
        { id = 22348 }, --Doomulus Prime Two-Hand, Mace
        { id = 22347 }, --Fahrad's Reloading Repeater Crossbow
        { id = 22380 }, --Simone's Cultivating Hammer Main Hand, Mace
    }
}
kQuestInstanceData.ZulGurub.Alliance[5] = {
    Servers = { AtlasCFM.Server.TURTLE1 },
    Title = "À Cœur Vaillant Rien d’Impossible",
    Id = 41960,
    Level = 60,
    Attain = 60,
    Aim =
    "Infiltrez Zul’Gurub et revenez avec les Défenses de Haut-parleur Jam’wahli à Insom’ni sur l’île Kazon près de l’île de Gilijim.",
    Location = "Insom'ni (île de Gillijim - île Kazon " .. yellow .. "56,16" .. white .. ")",
    Note = "Demande de départ à Nathok (Azshara " ..
        yellow ..
        "39, 20" ..
        white ..
        "). 'Haut-parleur Jam'wahli' (Zul'Gurub - " .. yellow .. "0, 0" .. white .. ") laisse tomber les 'Défenses de Jam’wahli'.",
    Prequest = "La Flûte des Esprits",
    Folgequest = "Caché en Pleine Vue",
}
kQuestInstanceData.ZulGurub.Alliance[6] = {
    Servers = { AtlasCFM.Server.TURTLE1 },
    Title = "Assécher le Dévoreur d’Âmes",
    Id = 70003,
    Level = 60,
    Attain = 60,
    Aim = "Tuez Hakkar le Dévoreur d’Âmes et ramenez l’Essence du Puits à Daio le Décrépit.",
    Location = "Daio le Décrépit (Terres Dévastées - La Cicatrice Souillée " .. yellow .. "34, 50" .. white .. ")",
    Note = red .. "Exclusif Démoniste ! " .. white .. "'Hakkar' " .. yellow .. "[11]" .. white .. ") laisse tomber l’'Essence du Puits'.",
    Prequest = "Les Liens de la Prison, Le Carcasse de la Prison -> Suppression -> La Guidance d’un Fou",
}
for i = 1, 6 do
    kQuestInstanceData.ZulGurub.Horde[i] = kQuestInstanceData.ZulGurub.Alliance[i]
end

--------------- Gnomeregan ---------------
kQuestInstanceData.Gnomeregan = {
    Story =
    "Située à Dun Morogh, la merveille technologique connue sous le nom de Gnomeregan est la capitale des gnomes depuis des générations. Récemment, une race hostile de troggs mutants a infesté plusieurs régions de Dun Morogh - y compris la grande ville gnome. Dans une tentative désespérée de détruire les troggs envahisseurs, le Grand Ingénieur Mekkatorque ordonna la vidange d'urgence des réservoirs de déchets radioactifs de la ville. Plusieurs gnomes ont cherché refuge contre les polluants aéroportés en attendant que les troggs meurent ou fuient. Malheureusement, bien que les troggs soient irradiés par l’assaut toxique, leur siège continua sans relâche. Les gnomes qui ne furent pas tués par les émanations nocives furent forcés de fuir, cherchant refuge dans la ville naine voisine de Forgefer. Là, le Grand Ingénieur Mekkatorque entreprit de recruter des âmes courageuses pour aider son peuple à reprendre sa ville bien-aimée. Il se murmure que l'ancien conseiller de confiance de Mekkatorque, Mekgineer Thermaplugg, trahit son peuple en permettant l’invasion. Maintenant, sa santé mentale brisée, Thermaplugg reste à Gnomeregan - poursuivant ses sombres desseins et agissant comme le nouveau techno-seigneur de la ville.",
    Caption = "Gnomeregan",
    Alliance = {},
    Horde = {}
}
kQuestInstanceData.Gnomeregan.Alliance[1] = {
    Title = "Sauver le cerveau de Techbot !",
    Id = 2922,
    Level = 26,
    Attain = 20,
    Aim = "Rapportez la Mémoire principale de Techbot au maître-artisan Suprétincelle à Forgefer.",
    Location = "Tinkmaster Overspark (Dun Morogh - Installation de Revalorisation de Gnomeregan " ..
        yellow .. "24.4,29.8" .. white .. ")",
    Note = "Vous obtenez la pré-quête de Frère Sarno (Hurlevent - Place de la Cathédrale " ..
        yellow ..
        "40,30" ..
        white ..
        ").\nVous trouvez Techbot avant d'entrer dans l'instance près de la porte arrière, à " ..
        yellow .. "[4] sur la carte d'entrée" .. white .. ".",
    Prequest = "Maître bricoleur Overspark",
}
kQuestInstanceData.Gnomeregan.Alliance[2] = {
    Title = "Gnogaine",
    Id = 2926,
    Level = 27,
    Attain = 20,
    Aim =
    "Utiliser la Flasque de collecte plombée vide sur les Envahisseurs ou les Pilleurs irradiés pour recueillir des retombées radioactives. Une fois pleine, rapportez-la à Ozzie Virevolt à Kharanos.",
    Location = "Ozzie Togglevolt (Dun Morogh - Kharanos " .. yellow .. "45,49" .. white .. ")",
    Note = "Vous obtenez la pré-quête de Gnoarn (Dun Morogh - Installation de Revalorisation de Gnomeregan " ..
        yellow ..
        "24.5,30.4" ..
        white ..
        ").\nPour obtenir des retombées, vous devez utiliser la fiole sur " ..
        red .. "vivants" .. white .. " Envahisseurs irradiés ou Pillards irradiés.",
    Prequest = "Le Jour d'après",
    Folgequest = "Le seul remède est plus de lueur verte",
}
kQuestInstanceData.Gnomeregan.Alliance[3] = {
    Title = "Encore plus de Lueur verte !",
    Id = 2962,
    Level = 30,
    Attain = 20,
    Aim =
    "Voyager à Gnomeregan et rapporter de la Matière radioactive à haut potentiel. Attention, la matière radioactive est instable et se désactive rapidement.\n\nUne fois la tâche achevée, conserver la Flasque plombée lourde, pour Ozzie.",
    Location = "Ozzie Togglevolt (Dun Morogh - Kharanos " .. yellow .. "45,49" .. white .. ")",
    Note = "Pour obtenir des retombées, vous devez utiliser la fiole sur " .. red .. "vivants" .. white .. " Slimes ou Horreurs irradiés.",
    Prequest = "Gnogaine",
}
kQuestInstanceData.Gnomeregan.Alliance[4] = {
    Title = "Excavateurs gyrodrilmatiques",
    Id = 2928,
    Level = 30,
    Attain = 20,
    Aim = "Apportez 24 Entrailles mécaniques de robot à Shoni, à Hurlevent.",
    Location = "Shoni le Silencieux (Hurlevent - Quartier des Nains " .. yellow .. "55,12" .. white .. ")",
    Note = "Tous les robots peuvent lâcher les tripes mécaniques.",
    Rewards = {
        Text = "Récompense : Choisissez-en une",
        { id = 9608 }, --Shoni's Disarming Tool Off Hand, Axe
        { id = 9609 }, --Shilly Mitts Hands, Cloth
    }
}
kQuestInstanceData.Gnomeregan.Alliance[5] = {
    Title = "Les cerveaux mécaniques",
    Id = 2924,
    Level = 30,
    Attain = 24,
    Aim = "Rapporter 12 Cerveaux mécaniques à Pléthorloge Cléventail à Forgefer.",
    Location = "Klockmort Spannerspan (Dun Morogh - Installation de Revalorisation de Gnomeregan " ..
        yellow .. "23.6,28" .. white .. ")",
    Note = "Vous obtenez la pré-quête de Mathiel (Darnassus - Terrasse du Guerrier " ..
        yellow ..
        "59,45" ..
        white ..
        "). La pré-quête n'est qu'une quête indicatrice et n'est pas requise pour obtenir cette quête. Les artificiels essentiels proviennent des machines dispersées dans l'instance.",
    Prequest = "Essentiels de Klockmort",
}
kQuestInstanceData.Gnomeregan.Alliance[6] = {
    Title = "Sauvetage de données",
    Id = 2930,
    Level = 30,
    Attain = 25,
    Aim = "Apporter une Carte perforée prismatique au Maître mécanicien Fontuyau, à Forgefer.",
    Location = "Maître mécanicien Castpipe (Dun Morogh - Installation de Revalorisation de Gnomeregan " ..
        yellow .. "24.1,29.8" .. white .. ")",
    Note = "Vous obtenez la pré-quête de Gaxim Rustfizzle (Montagnes de Serres-Rocheuses " ..
        yellow ..
        "59,67" ..
        white ..
        "). La pré-quête n'est qu'une quête indicatrice et n'est pas requise pour obtenir cette quête. La carte blanche est un butin aléatoire. Vous trouvez le premier terminal à côté de l'entrée arrière avant d'entrer dans l'instance à " ..
        yellow .. "[3] sur la carte d'entrée" .. white .. ". Le 3005-B est à " .. yellow .. "[3]" ..
        white ..
        ", le 3005-C à " .. yellow .. "[5]" .. white .. " et le 3005-D est à " .. yellow .. "[6]" .. white .. ".",
    Prequest = "Tâche de Castpipe",
    Rewards = {
        Text = "Récompenses :",
        { id = 9605 }, --Repairman's Cape Back
        { id = 9604 }, --Mechanic's Pipehammer Two-Hand, Mace
    }
}
kQuestInstanceData.Gnomeregan.Alliance[7] = {
    Title = "Une jolie pagaille",
    Id = 2904,
    Level = 30,
    Attain = 24,
    Aim = "Escorter Kernobee jusqu'à la sortie de la Fuite du temps, puis faire un rapport à Scooty, à Baie-du-Butin.",
    Location = "Kernobee (Gnomeregan " .. yellow .. "[3]" .. white .. ")",
    Note = "Quête d'escorte ! Vous trouvez Scooty dans la vallée de Strangleronce - Baie-du-Butin (" .. yellow .. "27,77" .. white .. ").",
    Rewards = {
        Text = "Récompense : Choisissez-en une",
        { id = 9535 }, --Fire-welded Bracers Wrist, Mail
        { id = 9536 }, --Fairywing Mantle Shoulder, Cloth
    }
}
kQuestInstanceData.Gnomeregan.Alliance[8] = {
    Title = "La grande trahison",
    Id = 2929,
    Level = 35,
    Attain = 25,
    Aim =
    "Aller à Gnomeregan et tuer le mekgénieur Thermojoncteur. Puis retourner voir le Grand Bricoleur Mekkanivelle.",
    Location = "Grand bricoleur Mekkatorque (Dun Morogh - Installation de récupération de Gnomeregan " ..
        yellow .. "24.2,29.7" .. white .. ")",
    Note = "Vous trouvez Thermaplugg à " ..
        yellow ..
        "[8]" ..
        white ..
        ". Il est le dernier boss de Gnomeregan.\nPendant le combat, vous devez désactiver les colonnes en appuyant sur le bouton sur le côté.",
    Rewards = {
        Text = "Récompense : Choisissez-en une",
        { id = 9623 }, --Civinad Robes Chest, Cloth
        { id = 9624 }, --Triprunner Dungarees Legs, Leather
        { id = 9625 }, --Dual Reinforced Leggings Legs, Mail
    }
}
kQuestInstanceData.Gnomeregan.Alliance[9] = {
    Title = "Anneau sali",
    Id = 2945,
    Level = 34,
    Attain = 28,
    Aim = "Trouver un moyen de nettoyer l'Anneau sali.",
    Location = "Anneau encrassé (obtention aléatoire à Gnomeregan)",
    Note = "L'anneau peut être nettoyé dans le Sparklematic 5200 dans la Salle de nettoyage à " ..
        yellow .. "[2]" .. white .. ".",
    Folgequest = "Retour de l'anneau",
}
kQuestInstanceData.Gnomeregan.Alliance[10] = {
    Title = "Le retour de l'anneau",
    Id = 2947,
    Level = 34,
    Attain = 28,
    Aim =
    "Vous pouvez soit garder l'anneau, soit retrouver la personne désignée par les lettres qui sont gravées à l'intérieur.",
    Location = "Anneau d'or brillant (obtenu grâce à la quête de l'Anneau encrassé)",
    Note = "Se remet à Talvash del Kissel (Forgefer - Quartier mystique " ..
        yellow .. "36,3" .. white .. "). La suite pour améliorer l'anneau est optionnelle.",
    Prequest = "Anneau encrassé",
    Folgequest = "Amélioration de gnome",
    Rewards = {
        Text = "Récompense :",
        { id = 9362 }, --Brilliant Gold Ring Ring
    }
}
kQuestInstanceData.Gnomeregan.Alliance[11] = {
    Servers = { AtlasCFM.Server.TURTLE1 },
    Title = "Un cerveau qui batt à tout rompre",
    Id = 80398,
    Level = 30,
    Attain = 30,
    Aim = "Trouvez quelqu'un capable de savoir quoi faire avec le Système principal.",
    Location = "Système principal intact du Marteleur",
    Note = "Le Système principal intact du Marteleur qui déclenche la quête peut tomber du Frappe-foule 9-60 " ..
        yellow .. "[6]" .. white .. " (faible chance).\n" .. red .. "Disponible pour les INGÉNIEURS avec une compétence de 125+",
    Folgequest = "Pour construire un Pounder",
}
kQuestInstanceData.Gnomeregan.Alliance[12] = {
    Servers = { AtlasCFM.Server.TURTLE1 },
    Title = "Régulateur haute énergie",
    Id = 40861,
    Level = 33,
    Attain = 25,
    Aim =
    "Trouvez le Schéma : Régulateur haute énergie à l'intérieur de Gnomeregan et apportez-le à Weezan Petite-roue à l'Installation de récupération de Gnomeregan à Dun Morogh.",
    Location = "Weezan Petite-roue (Dun Morogh - Installation de récupération de Gnomeregan " ..
        yellow .. "[25.2,31.6]" .. white .. ")",
    Note = "Le Schéma : Régulateur haute énergie est sur la table à " ..
        yellow .. "[3]" .. white .. " coin sud-est de la chambre inférieure sud " .. yellow .. "[a]" .. white .. ".",
    Rewards = {
        Text = "Récompense :",
        { id = 61393 }, --Low Energy Regulator Trinket
    }
}
kQuestInstanceData.Gnomeregan.Alliance[13] = {
    Servers = { AtlasCFM.Server.TURTLE1 },
    Title = "Activation du système de sauvegarde",
    Id = 40856,
    Level = 33,
    Attain = 25,
    Aim = "Activez la valve du canal Alpha " ..
        yellow ..
        "[6]" ..
        white ..
        " et le levier du canal de la pompe de réserve " ..
        yellow .. "[b]" .. white .. " profondément dans Gnomeregan pour le maître technicien Wirespanner à Dun Morogh.",
    Location = "Maître technicien Wirespanner (Dun Morogh - Installation de récupération de Gnomeregan " ..
        yellow .. "[26.8,31.1]" .. white .. ")",
    Note = "La valve du canal Alpha se trouve à " ..
        yellow ..
        "[6]" ..
        white ..
        ", utilisez l'ascenseur pour descendre. côté sud du mécanisme central.\nLe levier du canal de la pompe de réserve se trouve à " ..
        yellow .. "[b]" .. white .. " sur le sol.",
    Rewards = {
        Text = "Récompense : Choisissez-en une",
        { id = 61383 }, --Intricate Gnomish Blunderbuss Gun
        { id = 61384 }, --Ionized Metal Grips Hands, Mail
        { id = 61385 }, --Magnetic Band Ring
    }
}
kQuestInstanceData.Gnomeregan.Horde[1] = {
    Title = "Gnomer-paaarti !",
    Id = 2843,
    Level = 35,
    Attain = 20,
    Aim = "Attendre que Scooty calibre le Transpondeur gobelin.",
    Location = "Scooty (Vallée de Strangleronce - Baie-du-Butin " .. yellow .. "27,77" .. white .. ")",
    Note = "Vous obtenez la préquête de Sovik (Orgrimmar - Vallée de l'Honneur " ..
        yellow .. "75,25" .. white .. ").\nLorsque vous terminez cette quête, vous pouvez utiliser le transpondeur à Baie-du-Butin.",
    Prequest = "Ingénieur en chef Scooty",
}
kQuestInstanceData.Gnomeregan.Horde[2] = {
    Title = "Une jolie pagaille",
    Id = 2904,
    Level = 30,
    Attain = 24,
    Aim = "Escorter Kernobee jusqu'à la sortie de la Fuite du temps, puis faire un rapport à Scooty, à Baie-du-Butin.",
    Location = "Kernobee (Gnomeregan " .. yellow .. "[3]" .. white .. ")",
    Note = "Quête d'escorte ! Vous trouvez Scooty dans la vallée de Strangleronce - Baie-du-Butin (" .. yellow .. "27,77" .. white .. ").",
    Rewards = {
        Text = "Récompense : Choisissez-en une",
        { id = 9535 }, --Fire-welded Bracers Wrist, Mail
        { id = 9536 }, --Fairywing Mantle Shoulder, Cloth
    }
}
kQuestInstanceData.Gnomeregan.Horde[3] = {
    Title = "Guerre des plates-formes",
    Id = 2841,
    Level = 35,
    Attain = 25,
    Aim =
    "Obtenez la Combinaison du coffre de Thermojoncteur, prenez les Plans de la plateforme à Gnomeregan et apportez-les à Nogg, à Orgrimmar.",
    Location = "Nogg (Orgrimmar - Vallée de l'Honneur " .. yellow .. "75,25" .. white .. ")",
    Note = "Vous trouvez Thermaplugg à " ..
        yellow ..
        "[8]" ..
        white ..
        ". Il est le dernier boss de Gnomeregan.\nPendant le combat, vous devez désactiver les colonnes en appuyant sur le bouton sur le côté.",
    Rewards = {
        Text = "Récompense : Choisissez-en une",
        { id = 9623 }, --Civinad Robes Chest, Cloth
        { id = 9624 }, --Triprunner Dungarees Legs, Leather
        { id = 9625 }, --Dual Reinforced Leggings Legs, Mail
    }
}
kQuestInstanceData.Gnomeregan.Horde[4] = {
    Title = "Anneau sali",
    Id = 2945,
    Level = 34,
    Attain = 28,
    Aim = "Trouver un moyen de nettoyer l'Anneau sali.",
    Location = "Anneau encrassé (obtention aléatoire à Gnomeregan)",
    Note = "L'anneau peut être nettoyé dans le Sparklematic 5200 dans la Salle de nettoyage à " ..
        yellow .. "[2]" .. white .. ".",
    Folgequest = "Retour de l'anneau",
}
kQuestInstanceData.Gnomeregan.Horde[5] = {
    Title = "Le retour de l'anneau",
    Id = 2949,
    Level = 34,
    Attain = 28,
    Aim =
    "Vous pouvez soit garder l'anneau, soit retrouver la personne désignée par les lettres qui sont gravées à l'intérieur.",
    Location = "Anneau d'or brillant (obtenu grâce à la quête de l'Anneau encrassé)",
    Note = "Remet à Nogg (Orgrimmar - Vallée de l'Honneur " ..
        yellow .. "75,25" .. white .. "). La suite pour améliorer l'anneau est optionnelle.",
    Prequest = "Anneau encrassé",
    Folgequest = "Refonte de l'anneau de Nogg",
    Rewards = {
        Text = "Récompense :",
        { id = 9362 }, --Brilliant Gold Ring Ring
    }
}
kQuestInstanceData.Gnomeregan.Horde[6] = {
    Servers = { AtlasCFM.Server.TURTLE1 },
    Title = "Un cerveau qui batt à tout rompre",
    Id = 80398,
    Level = 30,
    Attain = 30,
    Aim = "Trouvez quelqu'un capable de savoir quoi faire avec le Système principal.",
    Location = "Système principal intact du Marteleur",
    Note = "Le Système principal intact du Marteleur qui déclenche la quête peut tomber du Frappe-foule 9-60 " ..
        yellow .. "[6]" .. white .. " (faible chance).\n" .. red .. "Disponible pour les INGÉNIEURS avec une compétence de 125+",
    Folgequest = "Pour construire un Pounder",
}
kQuestInstanceData.Gnomeregan.Horde[7] = {
    Servers = { AtlasCFM.Server.TURTLE1 },
    Title = "Condensateur de secours",
    Id = 55006,
    Level = 34,
    Attain = 29,
    Aim = "Apportez le condensateur mégaflux au technicien Grimzlow.",
    Location = "Technicien Grimzlow (Durotar - Port de Sparkwater " .. yellow .. "57.4,25.7" .. white .. ").",
    Note = "La préquête 'Une nouvelle source d'énergie' commence auprès du technicien Spuzzle (Durotar - Port de Sparkwater " ..
        yellow ..
        "57.4,25.8" ..
        white ..
        ") au niveau 7.\nLe condensateur mégaflux tombe de Mécanicien Thermaplugg. Vous trouvez Mécanicien Thermaplugg à " ..
        yellow ..
        "[8]" ..
        white ..
        ". Il est le dernier boss de Gnomeregan.\nPendant le combat, vous devez désactiver les colonnes en appuyant sur le bouton sur le côté.",
    Prequest = "Une nouvelle source d'énergie",
    Rewards = {
        Text = "Récompense : Choisissez-en une",
        { id = 81319 }, --Razorblade Buckler Shield
        { id = 81320 }, --Crackling Zapper Wand
    }
}

--------------- Dragons of Nightmare ---------------
kQuestInstanceData.FourDragons = {
    Story = {
        ["Page1"] =
        "Il y a une perturbation aux Grands Arbres. Une nouvelle menace pèse sur ces zones isolées situées dans Orneval, Bois de la Pénombre, Féralas et les Hinterlands. Quatre grands gardiens du Vol des Dragons verts sont arrivés du Rêve, mais ces protecteurs autrefois fiers ne cherchent maintenant que la destruction et la mort. Prenez les armes avec vos compagnons et marchez vers ces bosquets cachés -- vous seul pouvez défendre Azeroth contre la corruption qu'ils apportent.",
        ["Page2"] =
        "Ysera, le grand Aspect dragon du Rêve, règne sur l'énigmatique vol de dragons verts. Son domaine est le royaume fantastique et mystique du Rêve d’Émeraude - et l'on dit que de là, elle guide le chemin évolutif du monde lui-même. Elle est la protectrice de la nature et de l'imagination, et il incombe à son vol de garder tous les Grands Arbres à travers le monde, que seuls les druides utilisent pour entrer dans le Rêve lui-même. Ces derniers temps, les lieutenants les plus fidèles de Ysera ont été corrompus par une nouvelle puissance obscure dans le Rêve d’Émeraude. Maintenant, ces sentinelles égarées ont franchi les Grands Arbres pour entrer en Azeroth, avec l'intention de semer folie et terreur parmi les royaumes mortels. Même les aventuriers les plus puissants feraient bien de donner un large passage aux dragons, ou de subir les conséquences de leur colère mal dirigée.",
        ["Page3"] =
        "L'exposition de Lethon à l'aberration du Rêve d’Émeraude a non seulement assombri la couleur des écailles du puissant dragon, mais lui a également donné le pouvoir d'extraire des ombres maléfiques de ses ennemis. Une fois rattachées à leur maître, ces ombres imprègnent le dragon d’énergies curatives. Il n’est donc pas surprenant que Lethon soit considéré comme l’un des lieutenants égarés les plus redoutables de Ysera.",
        ["Page4"] =
        "Une mystérieuse puissance obscure dans le Rêve d’Émeraude a transformé le jadis majestueux Emeriss en une monstruosité pourrissante et malade. Les rapports des rares qui ont survécu à des rencontres avec le dragon racontent des histoires horrifiantes de champignons putrides surgissant des cadavres de leurs compagnons morts. Emeriss est véritablement le plus horrible et répugnant des dragons verts éloignés de Ysera.",
        ["Page5"] =
        "Taerar fut peut-être le plus affecté des lieutenants renégats de Ysera. Son interaction avec la force obscure du Rêve d’Émeraude a brisé à la fois sa raison et sa forme corporelle. Le dragon existe désormais comme un spectre capable de se diviser en plusieurs entités, chacune possédant des pouvoirs magiques destructeurs. Taerar est un ennemi rusé et implacable, déterminé à transformer la folie de son existence en réalité pour les habitants d’Azeroth.",
        ["Page6"] =
        "Autrefois l’une des lieutenantes les plus fidèles de Ysera, Ysondre est désormais devenue renégate, semant terreur et chaos à travers le pays d’Azeroth. Ses pouvoirs de guérison autrefois bienveillants ont laissé place à des magies sombres, lui permettant de lancer des vagues de foudre incandescentes et d’invoquer l’aide de druides démoniaques. Ysondre et sa famille possèdent également la capacité d’endormir, envoyant ses malheureuses victimes mortelles dans le royaume de leurs cauchemars les plus terrifiants.",
        ["MaxPages"] = "6",
    },
    Caption = {
        "Dragons du Cauchemar",
        "Ysera et le Vol de Dragons verts",
        "Léthon",
        "Émeriss",
        "Taërar",
        "Ysondre",
    },
    Alliance = {},
    Horde = {}
}
kQuestInstanceData.FourDragons.Alliance[1] = {
    Title = "Voilé par le cauchemar",
    Id = 8446,
    Level = 60,
    Attain = 60,
    Aim =
    "Trouver quelqu'un capable de comprendre la signification de l'Objet noyé dans les cauchemars.\n\nPeut-être qu'un druide de grande puissance pourra vous aider.",
    Location = "Objet englouti par le Cauchemar (obtenu sur Emeriss, Taerar, Lethon ou Ysondre)",
    Note = "La quête se rend auprès de Gardien Remulos à (Reflet-de-Lune - Sanctuaire de Remulos " ..
        yellow .. "36,41" .. white .. "). La récompense indiquée est pour la suite.",
    Folgequest = "Légendes Éveillées",
    Rewards = {
        Text = "Récompense :",
        { id = 20600 }, --Malfurion's Signet Ring Ring
    }
}
kQuestInstanceData.FourDragons.Alliance[2] = {
    Servers = { AtlasCFM.Server.TURTLE },
    Title = "Pierre des Rêves, Orneval",
    Id = 41923,
    Level = 60,
    Attain = 60,
    Location = "Pierre des Rêves, Orneval ( " .. yellow .. "94, 38" .. white .. ")",
    Note = "'Le Cri d'Ysera' tombe de 'Faveur d'Erennius' Solnius mode difficile (Sanctum d'Émeraude " ..
        yellow .. "[2]" .. white .. ").",
}
kQuestInstanceData.FourDragons.Alliance[3] = {
    Servers = { AtlasCFM.Server.TURTLE },
    Title = "Pierre des Rêves, Féralas",
    Id = 41924,
    Level = 60,
    Attain = 60,
    Location = "Pierre des Rêves, Féralas ( " .. yellow .. "51, 12" .. white .. ")",
    Note = "'Le Cri d'Ysera' tombe de 'Faveur d'Erennius' Solnius mode difficile (Sanctum d'Émeraude " ..
        yellow .. "[2]" .. white .. ").",
}
kQuestInstanceData.FourDragons.Alliance[4] = {
    Servers = { AtlasCFM.Server.TURTLE },
    Title = "Pierre des Rêves, Bois de la Pénombre",
    Id = 41925,
    Level = 60,
    Attain = 60,
    Location = "Pierre des Rêves, Bois de la Pénombre ( " .. yellow .. "46, 39" .. white .. ")",
    Note = "'Le Cri d'Ysera' tombe de 'Faveur d'Erennius' Solnius mode difficile (Sanctum d'Émeraude " ..
        yellow .. "[2]" .. white .. ").",
}
kQuestInstanceData.FourDragons.Alliance[5] = {
    Servers = { AtlasCFM.Server.TURTLE },
    Title = "Pierre des Rêves, Hinterlands",
    Id = 41926,
    Level = 60,
    Attain = 60,
    Location = "Pierre des Rêves, Hinterlands ( " .. yellow .. "64, 28" .. white .. ")",
    Note = "'Le Cri d'Ysera' tombe de 'Faveur d'Erennius' Solnius mode difficile (Sanctum d'Émeraude " ..
        yellow .. "[2]" .. white .. ").",
}
kQuestInstanceData.FourDragons.Alliance[6] = {
    Servers = { AtlasCFM.Server.TURTLE1 },
    Title = "Imprégné de Pouvoir",
    Id = 42004,
    Level = 60,
    Attain = 60,
    Location = "Autel des Profondeurs (Azshara " .. yellow .. "89, 56" .. white .. ")",
    Note = red .. "Seulement pour Démonistes !" .. white .. " 'Coeur de Dragon touché par le Cauchemar' tombe de Quatre Dragons.",
    Prequest = "La Lame d'Argent",
    Folgequest = "L'Appel de la Faille",
}
for i = 1, 6 do
    kQuestInstanceData.FourDragons.Horde[i] = kQuestInstanceData.FourDragons.Alliance[i]
end

--------------- Dark Reaver of Karazhan ---------------
kQuestInstanceData.Reaver = {
    Story =
    "Le Sombre Ravageur hante les brumes de la Passe de Deuillevent, un collecteur spectral de reliques payées de sang. Il fut transformé d'un simple voleur en un fantôme immortel, destiné à moissonner âmes et trésors pour un maître parti depuis longtemps.",
    Caption = "Sombre saccageur de Karazhan",
    Alliance = {},
    Horde = {}
}
kQuestInstanceData.Reaver.Alliance[1] = {
    Servers = { AtlasCFM.Server.TURTLE },
    Title = "Sifflet de monture de Seigneur Blackwald II",
    Id = 41927,
    Level = 60,
    Attain = 60,
    Aim =
    "Trouvez un usage pour le Rituel de Résurrection. Les êtres sans âge mentionnés pourraient très bien être les puissants dragons parcourant Azeroth.",
    Location = "Le sifflet de monture de Seigneur Blackwald II tombe de (Salles inférieures de Karazhan - Seigneur Blackwald II " ..
        yellow .. "[5] " .. white .. ")",
    Note = "Remettez la quête à 'Hanvar le Juste' dans la Passe de Deuillevent " .. yellow .. "[41, 79]" .. white .. ".",
}
kQuestInstanceData.Reaver.Horde[1] = kQuestInstanceData.Reaver.Alliance[1]

--------------- Cla'ckora ---------------
kQuestInstanceData.Clackora = {
    Story =
    "Cla'ckora est un ancien crustacé terrifiant qui a hanté les marées changeantes de la Grande Mer depuis la jeunesse du monde. Éveillé d'un sommeil de plusieurs siècles par l'avancée des Naga, ce colosse garde maintenant les ruines submergées avec des pinces écrasantes et une carapace aussi dure que de l'adamant enchanté. Ceux qui s'aventurent trop profondément trouvent non seulement une bête, mais une relique vivante de la fureur primordiale de l'océan.",
    Caption = "Cla'ckora",
    Alliance = {},
    Horde = {}
}
kQuestInstanceData.Clackora.Alliance[1] = {
    Title = "Un Mystère Mousseux",
    Id = 41346,
    Level = 58,
    Attain = 58,
    Location = "Coffre couvert de mousse (Tel'Abim " .. yellow .. "53, 56" .. white .. ")",
    Note = "Besoin d'une 'Clé couverte de bernacles' en pêchant.",
    Rewards = {
        Text = "Récompense :",
        { id = 56085 }, --Bottom Piece of an Ancient Idol
    }
}
kQuestInstanceData.Clackora.Alliance[2] = {
    Title = "Autel d'un mal ancien",
    Id = 41345,
    Level = 58,
    Attain = 58,
    Location = "Autel de Cla'ckora (Azshara " .. yellow .. "66, 9" .. white .. ")",
    Note =
        "Pour invoquer Cla'ckora, vous avez besoin de 3 parties de 'Idole ancienne de Cla'ckora', 10x 'Eau élémentaire' et 5x 'Anguille de foudre'.\n'Pièce supérieure d'une idole ancienne' se trouve à l'intérieur du 'Omble arctique lumineux' obtenu en pêchant.\n'Pièce du milieu d'une idole ancienne' tombe de Zul'Gurub - Gahz'ranka " ..
        yellow .. "[7]" .. white ..
        ",\n'Pièce inférieure d'une idole ancienne' est une récompense de la quête 'Un mystère mousseux'.",
}
for i = 1, 2 do
    kQuestInstanceData.Clackora.Horde[i] = kQuestInstanceData.Clackora.Alliance[i]
end

--------------- Concavius ---------------
kQuestInstanceData.Concavius = {
    Story =
    "Concavius, autrefois un esprit élémentaire mineur dérivant à travers les courants chaotiques du Néant distordu, a été arraché de son plan éthéré et lié de force au paysage désolé d'Azeroth par des cultistes imprudents de Lame de braise. Transformé en un immense marcheur du vide cristallin alimenté par l'énergie arcanique volée, il hante désormais les salines de Désolace, guidé par une conscience fracturée et une faim insatiable pour récupérer le mana qui empêche sa forme physique de se briser.",
    Caption = "Concavius",
    Alliance = {},
    Horde = {}
}
kQuestInstanceData.Concavius.Alliance[1] = {
    Servers = { AtlasCFM.Server.TURTLE },
    Title = "Éclat de mana éclatant",
    Id = 41929,
    Level = 60,
    Attain = 60,
    Aim =
    "Trouvez l'endroit vers lequel l'éclat vous attire. Votre esprit vous dit de chercher les énergies sombres des zones profanes.",
    Location = "'Éclat de mana éclatant' tombe de (Ruines d'Ahn'Qiraj - Moam " .. yellow .. "[3] " .. white .. ")",
    Note = "Remettez la quête au livre 'Almanach du Néant' à Désolace " .. yellow .. "[82.4, 81]" .. white .. ".",
}
kQuestInstanceData.Concavius.Horde[1] = kQuestInstanceData.Concavius.Alliance[1]

--------------- Nerubian Overseer ---------------
kQuestInstanceData.Nerubian = {
    Story =
    "Le Surveillant nérubien est un sinistre sentinelle d'un empire déchu, un architecte de haut rang du royaume des araignées dont l’intellect ancien a été corrompu par l'étreinte froide de la non-vie. Dans sa forme chitineuse réside une malice calculatrice, chargée de tisser une toile de terreur à travers le monde pour piéger les vivants au nom de ses maîtres sombres. Maître à la fois de la prouesse martiale et de la ruse nécromantique, il garde les profondeurs ombragées de la terre, attendant en silence pour abattre quiconque ose pénétrer dans son domaine sacré couvert de soie.",
    Caption = "Surveillant nérubien",
    Alliance = {},
    Horde = {}
}
kQuestInstanceData.Nerubian.Alliance[1] = {
    Servers = { AtlasCFM.Server.TURTLE },
    Title = "Appel du seigneur des cryptes",
    Id = 41928,
    Level = 60,
    Attain = 60,
    Aim = "Remettez l'Appel du seigneur des cryptes à un puissant détenteur de la Lumière.",
    Location = "'L'Appel du seigneur des cryptes' tombe de 'Anub'Rekhan' dans (Naxxramas - Aile des araignées " ..
        yellow .. "[1]" .. white .. ".",
    Note = "Remettez la quête à 'Tirion Fordring' dans les Maleterres de l'Est " ..
        yellow ..
        "[6, 44]" .. white .. ". 'Croix sacrée' tombe des élites écarlates dans les Maleterres de l'Ouest et de l'Est.",
}
kQuestInstanceData.Nerubian.Horde[1] = kQuestInstanceData.Nerubian.Alliance[1]

--------------- Azuregos ---------------
kQuestInstanceData.Azuregos = {
    Story =
    "Avant la Grande Séparation, la cité elfe de la nuit d’Eldarath prospérait dans la terre aujourd’hui connue sous le nom d’Azshara. On croit que de nombreux artefacts anciens et puissants des Hauts Élevés peuvent être trouvés parmi les ruines de cette forteresse autrefois puissante. Depuis d’innombrables générations, le Vol du Dragon Bleu a protégé de puissants artefacts et des savoirs magiques, veillant à ce qu’ils ne tombent pas entre les mains des mortels. La présence d’Azuregos, le dragon bleu, semble suggérer que des objets d’une importance extrême, peut-être les légendaires Fioles de l’Éternité eux-mêmes, peuvent être trouvés dans la sauvagerie d’Azshara. Quoi qu’Azégos cherche, une chose est certaine : il se battra jusqu’à la mort pour défendre les trésors magiques d’Azshara.",
    Caption = "Azuregos",
    Alliance = {},
    Horde = {}
}
kQuestInstanceData.Azuregos.Alliance[1] = {
    Title = "Feuille d'Ancien cousue de tendons",
    Id = 7634,
    Level = 60,
    Attain = 60,
    Aim =
    "L'Ancien Hasat vous demande de lui rapporter un Tendon de dragon bleu adulte. Si vous en trouvez un, rapportez-le-lui à Gangrebois.",
    Location = "Hastat l’Ancien (Felwood - Bois d’Irontree " .. yellow .. "48,24" .. white .. ")",
    Note = red ..
        "Chasseur uniquement" ..
        white ..
        ": Tuez Azuregos pour obtenir le Tendon du Dragon Bleu Mature. Il se promène au milieu de la péninsule sud à Azshara, près de " ..
        yellow .. "[1]" .. white .. ".",
    Prequest = "La Feuille Ancienne (" .. yellow .. "Cœur du Magma" .. white .. ")", -- 7632",
    Rewards = {
        Text = "Récompense :",
        { id = 18714 }, --Ancient Sinew Wrapped Lamina Quiver
    }
}
kQuestInstanceData.Azuregos.Alliance[2] = {
    Title = "Le grand livre magique d'Azuregos",
    Id = 8575,
    Level = 60,
    Attain = 60,
    Aim = "Apporter le Grand livre magique d'Azuregos à Narain Divinambolesque, en Tanaris.",
    Location = "Esprit d’Azuregos (Azshara " .. yellow .. "56, 83" .. white .. ")",
    Note = "Vous pouvez trouver Narain Soothfancy à Tanaris à l’adresse suivante " .. yellow .. "65, 17" .. white .. ".",
    Prequest = "La Charge des Vols de Dragons",
    Folgequest = "Traduction du registre",
}
kQuestInstanceData.Azuregos.Alliance[3] = {
    Servers = { AtlasCFM.Server.TURTLE },
    Title = "Rite de la Résurrection",
    Id = 41935,
    Level = 60,
    Attain = 60,
    Aim =
    "Trouvez un usage pour le Rituel de Résurrection. Les êtres sans âge mentionnés pourraient très bien être les puissants dragons parcourant Azeroth.",
    Location = "butin du Rite de la Résurrection (Noyau Fondu - Majordome Exécutus " .. yellow .. "[9]" .. white .. ")",
    Note = "Rendez-vous dans la quête de « l’Esprit d’Azshara » " ..
        yellow ..
        "[56, 83]" ..
        white ..
        ". « Essence de Dragon Bleu » est lâchée par des dragons bleus d’élite et des dragonceaux d’Azshara, Winterspring et la Côte du Murmure de Lune.",
}
for i = 1, 3 do
    kQuestInstanceData.Azuregos.Horde[i] = kQuestInstanceData.Azuregos.Alliance[i]
end

--------------- Lord Kazzak ---------------
kQuestInstanceData.LordKazzak = {
    Story =
    "Après la défaite de la Légion Ardente à la fin de la Troisième Guerre, les forces ennemies restantes, menées par le colossal démon Seigneur Kazzak, se sont repliées vers les Terres Dévastées. Elles y vivent encore aujourd’hui dans une zone appelée la Cicatrice Corrompue, en attendant la réouverture du Portail Sombre. On raconte qu’une fois le Portail rouvert, Kazzak voyagera avec ses forces restantes vers Outland. Autrefois le monde natal orc de Draenor, Outland a été déchiré par l’activation simultanée de plusieurs portails créés par le chaman orc Ner’zhul, et existe désormais comme un monde brisé occupé par des légions d’agents démoniaques sous le commandement du traître elfe de la nuit, Illidan.",
    Caption = "Seigneur Kazzak",
    Alliance = {},
    Horde = {}
}
kQuestInstanceData.LordKazzak.Alliance[1] = {
    Servers = { AtlasCFM.Server.TURTLE },
    Title = "Cristal de Faille Torsadeur",
    Id = 41936,
    Level = 60,
    Attain = 60,
    Aim = "Livrez le cristal à un puissant sorcier.",
    Location = "Le Cristal de Faille Torsionnel tombe de (Noyau Fondu - Majordome Exécutus " .. yellow .. "[9]" .. white .. ")",
    Note = "Remettez la quête à 'Daio le Décrépit' dans les Terres foudroyées " ..
        yellow ..
        "[34, 50]" ..
        white .. "Le 'Sang démoniaque de Netherrich' tombe des démons d'élite dans les Terres foudroyées, le Berceau-de-l'Hiver et le Hyjal.",
}
kQuestInstanceData.LordKazzak.Horde[1] = kQuestInstanceData.LordKazzak.Alliance[1]

--------------- Alterac Valley ---------------
kQuestInstanceData.BGAlteracValleyNorth = {
    Story =
    "Il y a longtemps, avant la Première Guerre, le démoniste Gul'dan exila un clan d'orcs appelé les Loups-de-givre dans une vallée cachée, au cœur des montagnes d'Alterac. C'est ici, dans le sud de la vallée, que les Loups-de-givre subsistèrent jusqu'à l'arrivée de Thrall.\nAprès l'unification triomphante des clans par Thrall, les Loups-de-givre, désormais dirigés par le chaman orc Drek'Thar, choisirent de rester dans la vallée qu'ils avaient longtemps appelée leur maison. Cependant, ces derniers temps, la paix relative des Loups-de-givre a été mise à l'épreuve par l'arrivée de l'expédition naine Éperlane.\nLes Éperlanes se sont installés dans la vallée pour rechercher des ressources naturelles et des reliques anciennes. Malgré leurs intentions, la présence naine a déclenché des conflits ardents avec les orcs Loups-de-givre au sud, qui ont juré de chasser les intrus de leurs terres. ",
    Caption = "Vallée d'Alterac",
    Alliance = {},
    Horde = {}
}
kQuestInstanceData.BGAlteracValleyNorth.Alliance[1] = {
    Title = "L'impératif souverain",
    Id = 7261,
    Level = 60,
    Attain = 51,
    Aim =
    "Voyagez jusqu'à la vallée d'Alterac, dans les contreforts de Hautebrande. Présentez-vous au lieutenant Haggerdin à l'extérieur du tunnel d'entrée.\n\nPour la gloire de Barbe-de-bronze !",
    Location = "Lieutenant Rotimer (Forgefer - La Communauté " .. yellow .. "30,62" .. white .. ")",
    Note = "Le lieutenant Haggerdin se trouve à (Montagnes d'Alterac " .. yellow .. "39,81" .. white .. ").",
    Folgequest = "Terrains d'entraînement",
}
kQuestInstanceData.BGAlteracValleyNorth.Alliance[2] = {
    Title = "Montrer sa valeur",
    Id = 7162,
    Level = 60,
    Attain = 51,
    Aim =
    "Rendez-vous dans les cavernes de l'Aile de glace, au sud-ouest de Dun Baldar dans la vallée d'Alterac, et récupérez la Bannière Foudrepique. Rapportez-la au lieutenant Haggerdin dans les montagnes d'Alterac.",
    Location = "Lieutenant Haggerdin (Montagnes d'Alterac " .. yellow .. "39,81" .. white .. ")",
    Note = "La Bannière Éperlane se trouve dans la Caverne Aiglégivre à " ..
        yellow ..
        "[11]" ..
        white ..
        " sur la carte Vallée d'Alterac - Nord. Parlez au même PNJ chaque fois que vous gagnez un nouveau niveau de Réputation pour obtenir un Insigne amélioré.\nLa préquête n'est pas nécessaire pour obtenir cette quête, mais elle rapporte environ 9550 points d'expérience.",
    Prequest = "L'Impératif Souverain",
    Folgequest = "Levez-vous et Soyez Reconnu -> L'Œil du Commandement",
    Rewards = {
        Text = "Récompenses :",
        { id = 17691 }, --Stormpike Insignia Rank 1 Trinket
        { id = 19484 }, --The Frostwolf Artichoke Book
    }
}
kQuestInstanceData.BGAlteracValleyNorth.Alliance[3] = {
    Title = "La bataille d'Alterac",
    Id = 7141,
    Level = 60,
    Attain = 51,
    Aim =
    "Entrez dans la vallée d'Alterac, tuez Drek'Thar, le général de la Horde, puis retournez voir la Prospectrice Taillepierre dans les montagnes d'Alterac.",
    Location = "Prospecteur Pierrehewer (Montagnes d'Alterac " ..
        yellow .. "41,80" .. white .. ") et\n(Vallée d'Alterac - Nord " .. yellow .. "[B]" .. white .. ")",
    Note = "Drek'thar se trouve à (Vallée d'Alterac - Sud " ..
        yellow ..
        "[B]" ..
        white ..
        "). Il n'est pas nécessaire de le tuer pour terminer la quête. Le champ de bataille doit simplement être remporté par votre camp d'une manière ou d'une autre.\nAprès avoir remis cette quête, parlez de nouveau au PNJ pour recevoir la récompense.",
    Folgequest = "Héros de la Foudrepique",
    Rewards = {
        Text = "Récompense : Choisissez-en une",
        { id = 19107 }, --Bloodseeker Crossbow
        { id = 19106 }, --Ice Barbed Spear Polearm
        { id = 19108 }, --Wand of Biting Cold Wand
        { id = 20648 }, --Cold Forged Hammer Main Hand, Mace
    }
}
kQuestInstanceData.BGAlteracValleyNorth.Alliance[4] = {
    Title = "L'intendant",
    Id = 7121,
    Level = 60,
    Attain = 51,
    Aim = "Parlez à l'Intendant Foudrepique.",
    Location = "Mountaineer Boombellow (vallée d’Alterac - Nord " .. yellow .. "Près de [3] Avant le pont" .. white .. ")",
    Note = "Le quartier-maître de Foudrepique se trouve à (Vallée d'Alterac - Nord " ..
        yellow .. "[7]" .. white .. ") et fournit plus de quêtes.",
}
kQuestInstanceData.BGAlteracValleyNorth.Alliance[5] = {
    Title = "Fournitures de Froide-dent",
    Id = 6982,
    Level = 60,
    Attain = 51,
    Aim = "Apporter 10 Fournitures de Froide-dent à l'intendant de l'Alliance, à Dun Baldar.",
    Location = "Quartier-maître de Foudrepique (Vallée d’Alterac - Nord " .. yellow .. "[7]" .. white .. ")",
    Note = "Les fournitures se trouvent à la mine Coldtooth à (vallée d’Alterac - Sud " ..
        yellow .. "[6]" .. white .. ").",
}
kQuestInstanceData.BGAlteracValleyNorth.Alliance[6] = {
    Title = "Fournitures de Gouffrefer",
    Id = 5892,
    Level = 60,
    Attain = 51,
    Aim = "Apporter 10 Fournitures de Gouffrefer à l'Intendant de l'Alliance de Dun Baldar.",
    Location = "Quartier-maître de Foudrepique (Vallée d’Alterac - Nord " .. yellow .. "[7]" .. white .. ")",
    Note = "Les fournitures se trouvent dans la mine Irondeep à (vallée d’Alterac - Nord " ..
        yellow .. "[1]" .. white .. ").",
}
kQuestInstanceData.BGAlteracValleyNorth.Alliance[7] = {
    Title = "Morceaux d'armures",
    Id = 7223,
    Level = 60,
    Attain = 51,
    Aim = "Apportez 20 Morceaux d'armure à Murgot Forge-profonde à Dun Baldar.",
    Location = "Murgot Deepforge (vallée d’Alterac - Nord " .. yellow .. "[4]" .. white .. ")",
    Note = "Pillez les cadavres des joueurs ennemis pour récupérer des miettes. La suite est la même quête, mais répétable.",
    Folgequest = "Plus de bribes d’armure",
}
kQuestInstanceData.BGAlteracValleyNorth.Alliance[8] = {
    Title = "Prendre une mine",
    Id = 7122,
    Level = 60,
    Attain = 51,
    Aim =
    "Prenez une mine que les Foudrepiques ne contrôlent pas, puis présentez-vous au sergent Durgen Foudrepique dans les montagnes d'Alterac.",
    Location = "Sergent Durgen Foudrepique (Montagnes Alterac " .. yellow .. "37,77" .. white .. ")",
    Note = "Pour accomplir la quête, vous devez tuer l’un ou l’autre Morloch dans la mine Irondeep à (vallée d’Alterac - Nord " ..
        yellow ..
        "[1]" ..
        white ..
        ") ou Taskmaster Snivvle dans la mine Coldtooth à (vallée d’Alterac - Sud " ..
        yellow .. "[6]" .. white .. ") tandis que la Horde la contrôle.",
}
kQuestInstanceData.BGAlteracValleyNorth.Alliance[9] = {
    Title = "Tours et fortins",
    Id = 7102,
    Level = 60,
    Attain = 51,
    Aim =
    "Détruisez la bannière d'une tour ou d'un fortin ennemi, puis présentez-vous au sergent Durgen Foudrepique à Dun Baldar.",
    Location = "Sergent Durgen Foudrepique (Montagnes Alterac " .. yellow .. "37,77" .. white .. ")",
    Note = "Il paraît que la Tour ou le Bunker n’ont pas besoin d’être détruits pour accomplir la quête, ils sont juste attaqués.",
}
kQuestInstanceData.BGAlteracValleyNorth.Alliance[10] = {
    Title = "Les cimetières de la vallée d'Alterac",
    Id = 7081,
    Level = 60,
    Attain = 51,
    Aim = "Attaquez un cimetière, puis présentez-vous au sergent Durgen Foudrepique dans les montagnes d'Alterac.",
    Location = "Sergent Durgen Foudrepique (Montagnes Alterac " .. yellow .. "37,77" .. white .. ")",
    Note =
    "Il paraît que vous n’avez rien à faire d’autre que d’être près d’un cimetière lorsque l’Alliance l’attaque. Il n’est pas nécessaire d’être capturé, juste assailli.",
}
kQuestInstanceData.BGAlteracValleyNorth.Alliance[11] = {
    Title = "Ecuries vides",
    Id = 7027,
    Level = 60,
    Attain = 51,
    Aim =
    "Trouvez un Bélier d'Alterac dans la vallée d'Alterac. Lorsque vous serez à proximité, servez-vous du Collier d'entraînement Foudrepique pour le « dompter ». Une fois dompté, le Bélier d'Alterac vous suivra jusqu'au Maître des écuries. Parlez au Maître des écuries pour être crédité de cette capture.",
    Location = "Maître des Écuries de Foudrepique (Vallée d’Alterac - Nord " .. yellow .. "[6]" .. white .. ")",
    Note =
    "Vous pouvez trouver un Bélier à l'extérieur de la base. Le processus de dressage est identique à celui d'un Chasseur qui dresse un familier. La quête peut être répétée jusqu'à 25 fois au total par le même joueur ou par plusieurs joueurs par champ de bataille. Après que 25 Béliers ont été dressés, la Cavalerie Foudrepique arrivera pour assister au combat.",
}
kQuestInstanceData.BGAlteracValleyNorth.Alliance[12] = {
    Title = "Harnais pour béliers",
    Id = 7026,
    Level = 60,
    Attain = 51,
    Aim =
    "Vous devez attaquer la base de notre ennemi, tuer les loups-givres qu'ils utilisent comme montures et prendre leurs peaux. Rapportez-moi leurs peaux afin que des harnais puissent être fabriqués pour la cavalerie. Partez !",
    Location = "Commandant Cavalier de Bélier Foudrepique (Vallée d’Alterac - Nord " .. yellow .. "[6]" .. white .. ")",
    Note = "Les loups-givres se trouvent dans la région sud de la Vallée d’Alterac.",
}
kQuestInstanceData.BGAlteracValleyNorth.Alliance[13] = {
    Title = "Grappes de cristaux",
    Id = 7386,
    Level = 60,
    Attain = 51,
    Aim =
    "Il arrive que vous soyez en bataille pendant des jours ou des semaines d'affilée. Lors de ces périodes d'activité prolongées, vous pouvez finir par collecter de grandes grappes de cristaux de tempête des loups-givres.\n\nLe Cercle accepte de telles offrandes.",
    Location = "Archidruide Renferal (Vallée d’Alterac - Nord " .. yellow .. "[2]" .. white .. ")",
    Note = "Après avoir remis environ 200 cristaux, l'Archidruide Renferal commencera à marcher vers (Vallée d’Alterac - Nord " ..
        yellow ..
        "[19]" ..
        white ..
        "). Une fois sur place, elle commencera un rituel d’invocation qui nécessitera l’aide de 10 personnes. Si le rituel réussit, Ivus, le Seigneur des Forêts, sera invoqué pour aider au combat.",
}
kQuestInstanceData.BGAlteracValleyNorth.Alliance[14] = {
    Title = "Ivus le Seigneur de la forêt",
    Id = 6881,
    Level = 60,
    Attain = 51,
    Aim =
    "Le Clan Loup-de-givre est protégé par une souillure d’énergie élémentaire. Leurs chamans manipulent des pouvoirs qui nous détruiront tous s’ils ne sont pas contrôlés.\n\nLes soldats Loup-de-givre portent des charms élémentaires appelés cristaux de tempête. Nous pouvons utiliser ces charms pour invoquer Ivus. Aventurez-vous et récupérez les cristaux.",
    Location = "Archidruide Renferal (Vallée d’Alterac - Nord " .. yellow .. "[2]" .. white .. ")",
    Note = "Après avoir remis environ 200 cristaux, l'Archidruide Renferal commencera à marcher vers (Vallée d’Alterac - Nord " ..
        yellow ..
        "[19]" ..
        white ..
        "). Une fois sur place, elle commencera un rituel d’invocation qui nécessitera l’aide de 10 personnes. Si le rituel réussit, Ivus, le Seigneur des Forêts, sera invoqué pour aider au combat.",
}
kQuestInstanceData.BGAlteracValleyNorth.Alliance[15] = {
    Title = "L'appel des airs - l'escadrille de Slidore",
    Id = 6942,
    Level = 60,
    Attain = 51,
    Aim =
    "Mes gryphons sont prêts à frapper les lignes de front mais ne peuvent attaquer tant que les lignes ne sont pas suffisamment réduites.\n\nLes guerriers Loup-de-givre chargés de tenir les lignes de front portent avec fierté des médailles de service sur leur poitrine. Arrachez ces médailles de leurs cadavres pourris et ramenez-les ici.\n\nUne fois que la ligne de front est suffisamment amincie, je donnerai l’ordre de l’attaque aérienne ! La mort venue du ciel !",
    Location = "Commandant de l’Air Slidore (Vallée d’Alterac - Nord " .. yellow .. "[8]" .. white .. ")",
    Note = "Tuez les PNJ de la Horde pour obtenir la Médaille du Soldat Loup-de-givre.",
}
kQuestInstanceData.BGAlteracValleyNorth.Alliance[16] = {
    Title = "L'appel des airs - l'escadrille de Vipore",
    Id = 6941,
    Level = 60,
    Attain = 51,
    Aim =
    "Les unités d'élite Loup-de-givre qui gardent les lignes doivent être éliminées, soldat ! Je te confie la mission d'affaiblir ce troupeau de sauvages. Reviens-moi avec des médailles de leurs lieutenants et légionnaires. Quand je sentirai qu'assez de racailles ont été éliminées, je lancerai l'attaque aérienne.",
    Location = "Commandant de l'aile Vipore (Vallée d'Alterac - Nord " .. yellow .. "[8]" .. white .. ")",
    Note = "Tuez des PNJ de la Horde pour obtenir la Médaille du Lieutenant Loup-de-givre.",
}
kQuestInstanceData.BGAlteracValleyNorth.Alliance[17] = {
    Title = "L'appel des airs - l'escadrille d'Ichman",
    Id = 6943,
    Level = 60,
    Attain = 51,
    Aim =
    "Retournez sur le champ de bataille et frappez au cœur du commandement Loup-de-givre. Abattez leurs commandants et gardiens. Reviens-moi avec autant de leurs médailles que tu peux en mettre dans ton sac ! Je te le promets, quand mes gryphons verront le butin et sentiront le sang de nos ennemis, ils voleront de nouveau ! Pars maintenant !",
    Location = "Commandant de l'aile Ichman (Vallée d'Alterac - Nord " .. yellow .. "[8]" .. white .. ")",
    Note =
    "Tuez des PNJ de la Horde pour obtenir les Médailles du Commandant Loup-de-givre. Après avoir rendu 50 médailles, le Commandant de l'aile Ichman enverra soit un gryphon attaquer la base de la Horde, soit vous donnera un balise à placer dans le cimetière de Snowfall. Si la balise est protégée assez longtemps, un gryphon viendra la défendre.",
}
kQuestInstanceData.BGAlteracValleyNorth.Horde[1] = {
    Title = "La défense des Loups-de-givre",
    Id = 7241,
    Level = 60,
    Attain = 51,
    Aim =
    "Rendez-vous dans la vallée d'Alterac, à l'intérieur des montagnes d'Alterac. Trouvez le maître de guerre Laggrond à l'extérieur du tunnel d'entrée, parlez-lui et commencez votre carrière comme soldat Loup-de-givre. Vous trouverez la vallée d'Alterac au nord de Moulin-de-Tarren à la base des montagnes d'Alterac.",
    Location = "Ambassadeur Loup-de-givre Rokhstrom (Orgrimmar - Vallée de la Force " .. yellow .. "50,71" .. white .. ")",
    Note = "Le Maître de guerre Laggrond est à (Montagnes d'Alterac " .. yellow .. "62,59" .. white .. ").",
    Folgequest = "Terrains d'entraînement",
}
kQuestInstanceData.BGAlteracValleyNorth.Horde[2] = {
    Title = "Montrer sa valeur",
    Id = 7161,
    Level = 60,
    Attain = 51,
    Aim =
    "Rendez-vous dans les Cavernes des Follepattes, au sud-est de la base principale, et récupérez la Bannière Loup-de-givre qui s'y trouve. Rapportez-la au Maître de guerre Laggrond.",
    Location = "Maître de guerre Laggrond (Montagnes d'Alterac " .. yellow .. "62,59" .. white .. ")",
    Note = "La Bannière Loup-de-givre est dans la Caverne des Wildpaw à (Vallée d'Alterac - Sud " ..
        yellow ..
        "[9]" ..
        white ..
        "). Parlez au même PNJ chaque fois que vous atteignez un nouveau niveau de Réputation pour obtenir un Insigne amélioré.\nLa quête préalable n'est pas nécessaire pour obtenir cette quête, mais elle rapporte environ 9550 points d'expérience.",
    Prequest = "En défense de Loup-de-givre",
    Folgequest = "Levez-vous et Soyez Reconnu -> L'Œil du Commandement",
    Rewards = {
        Text = "Récompenses :",
        { id = 17690 }, --Frostwolf Insignia Rank 1 Trinket
        { id = 19483 }, --Peeling the Onion Book
    }
}
kQuestInstanceData.BGAlteracValleyNorth.Horde[3] = {
    Title = "La bataille pour Alterac",
    Id = 7142,
    Level = 60,
    Attain = 51,
    Aim =
    "Entrez dans la vallée d'Alterac, tuez Vanndar Foudrepique, le général nain, puis retournez voir Voggah Mortepoigne dans les montagnes d'Alterac.",
    Location = "Voggah Deathgrip (Montagnes d'Alterac " .. yellow .. "64,60" .. white .. ")",
    Note = "Vanndar Foudrepique est à (Vallée d'Alterac - Nord " ..
        yellow ..
        "[B]" ..
        white ..
        "). Il n'est pas nécessaire de le tuer pour terminer la quête. Le champ de bataille doit simplement être remporté par votre camp d'une manière ou d'une autre.\nAprès avoir remis cette quête, parlez de nouveau au PNJ pour recevoir la récompense.",
    Folgequest = "Héros de Loup-de-givre",
    Rewards = kQuestInstanceData.BGAlteracValleyNorth.Alliance[3].Rewards
}
kQuestInstanceData.BGAlteracValleyNorth.Horde[4] = {
    Title = "Parlez à notre Intendant",
    Id = 7123,
    Level = 60,
    Attain = 51,
    Aim = "Parlez à l'Intendant Loup-de-givre.",
    Location = "Jotek (Vallée d’Alterac - Sud " .. yellow .. "[8]" .. white .. ")",
    Note = "Le quartier-maître Loup-de-givre est à " .. yellow .. "[10]" .. white .. " et offre plus de quêtes.",
}
kQuestInstanceData.BGAlteracValleyNorth.Horde[5] = {
    Title = "Fournitures de Froide-dent",
    Id = 5893,
    Level = 60,
    Attain = 51,
    Aim = "Apportez 10 Fournitures de Froide-dent à l'intendant de la Horde, au Donjon Loup-de-givre.",
    Location = "Quartier-maître de Loup-de-givre (Vallée d’Alterac - Sud " .. yellow .. "[10]" .. white .. ")",
    Note = "Les fournitures se trouvent à la mine Coldtooth à (vallée d’Alterac - Sud " ..
        yellow .. "[6]" .. white .. ").",
}
kQuestInstanceData.BGAlteracValleyNorth.Horde[6] = {
    Title = "Fournitures de Gouffrefer",
    Id = 6985,
    Level = 60,
    Attain = 51,
    Aim = "Apporter 10 Fournitures de Gouffrefer à l'Intendant de la Horde, au donjon Loup-de-givre.",
    Location = "Quartier-maître de Loup-de-givre (Vallée d’Alterac - Sud " .. yellow .. "[10]" .. white .. ")",
    Note = "Les fournitures se trouvent dans la mine Irondeep à (vallée d’Alterac - Nord " ..
        yellow .. "[1]" .. white .. ").",
}
kQuestInstanceData.BGAlteracValleyNorth.Horde[7] = {
    Title = "Pris à l'ennemi",
    Id = 7224,
    Level = 60,
    Attain = 51,
    Aim = "Apportez 20 Morceaux d'armure au forgeron Regzar au village Loup-de-givre.",
    Location = "Smith Regzar (Vallée d’Alterac - Sud " .. yellow .. "[8]" .. white .. ")",
    Note = "Pillez les cadavres des joueurs ennemis pour récupérer des miettes. La suite est la même quête, mais répétable.",
    Folgequest = "Plus de fesses !",
}
kQuestInstanceData.BGAlteracValleyNorth.Horde[8] = {
    Title = "Prendre une mine",
    Id = 7124,
    Level = 60,
    Attain = 51,
    Aim = "Prenez une mine, puis présentez-vous au caporal Teeka Gronde-sang dans les montagnes d'Alterac.",
    Location = "Caporal Teeka Bloodsnarl (Monts Alterac " .. yellow .. "66,55" .. white .. ")",
    Note = "Pour accomplir la quête, vous devez tuer l’un ou l’autre Morloch dans la mine Irondeep à (vallée d’Alterac - Nord " ..
        yellow ..
        "[1]" ..
        white ..
        ") ou Taskmaster Snivvle dans la mine Coldtooth à (vallée d’Alterac - Sud " ..
        yellow .. "[6]" .. white .. ") tandis que l’Alliance la contrôle.",
}
kQuestInstanceData.BGAlteracValleyNorth.Horde[9] = {
    Title = "Tours et fortins",
    Id = 7101,
    Level = 60,
    Attain = 51,
    Aim = "Prenez une tour ennemie, puis présentez-vous au caporal Teeka Gronde-sang dans les montagnes d'Alterac.",
    Location = "Caporal Teeka Bloodsnarl (Monts Alterac " .. yellow .. "66,55" .. white .. ")",
    Note = "Il paraît que la Tour ou le Bunker n’ont pas besoin d’être détruits pour accomplir la quête, ils sont juste attaqués.",
}
kQuestInstanceData.BGAlteracValleyNorth.Horde[10] = {
    Title = "Les cimetières d'Alterac",
    Id = 7082,
    Level = 60,
    Attain = 51,
    Aim = "Attaquez un cimetière, puis présentez-vous au caporal Teeka Gronde-sang dans les montagnes d'Alterac.",
    Location = "Caporal Teeka Bloodsnarl (Monts Alterac " .. yellow .. "66,55" .. white .. ")",
    Note =
    "Il paraît que vous n’avez rien à faire d’autre que d’être près d’un cimetière lorsque la Horde l’attaque. Il n’est pas nécessaire d’être capturé, juste assailli.",
}
kQuestInstanceData.BGAlteracValleyNorth.Horde[11] = {
    Title = "Ecuries vides",
    Id = 7001,
    Level = 60,
    Attain = 51,
    Aim =
    "Trouvez un Loup des glaces dans la vallée d'Alterac. Servez-vous de la Muselière de loup des glaces pour « dompter » la bête. Lorsque ce sera fait, le loup des glaces vous suivra jusqu'au Maître des écuries Loup-de-givre. Parlez au Maître des écuries Loup-de-givre pour être crédité de cette capture.",
    Location = "Maître des écuries Loup-de-givre (Vallée d’Alterac - Sud " .. yellow .. "[9]" .. white .. ")",
    Note =
    "Vous pouvez trouver un Loup de Givre à l’extérieur de la base. Le processus d’apprivoisement ressemble à celui d’un Chasseur apprivoisant un animal de compagnie. La quête peut être répétée jusqu’à un total de 25 fois par champ de bataille par le même joueur ou les mêmes joueurs. Après que 25 béliers ont été apprivoisés, la cavalerie du Loup de Givre arrive pour aider au combat.",
}
kQuestInstanceData.BGAlteracValleyNorth.Horde[12] = {
    Title = "Harnais en cuir de bélier",
    Id = 7002,
    Level = 60,
    Attain = 51,
    Aim =
    "Vous devez frapper les béliers indigènes de la région. Les mêmes béliers que la cavalerie des Foudrepiques utilise comme montures ! \n\nTuez-les et revenez vers moi avec leurs peaux. Une fois que nous aurons rassemblé assez de peaux, nous fabriquerons des harnais pour les cavaliers. Les Cavaliers Loups de Givre chevaucheront à nouveau !",
    Location = "Commandant des Cavaliers de Loups Givres (Vallée d’Alterac - Sud " .. yellow .. "[9]" .. white .. ")",
    Note = "Les béliers se trouvent dans la partie nord de la vallée d’Alterac.",
}
kQuestInstanceData.BGAlteracValleyNorth.Horde[13] = {
    Title = "Quelques litres de sang",
    Id = 7385,
    Level = 60,
    Attain = 51,
    Aim =
    "Vous avez la possibilité d’offrir de plus grandes quantités du sang prélevé à nos ennemis. Je serai heureux d’accepter des offrandes de la taille d’un gallon.",
    Location = "Thurloga primaliste (vallée d’Alterac - Sud " .. yellow .. "[8]" .. white .. ")",
    Note = "Après avoir rendu environ 150 sangs, le Thurloga primaliste commencera à marcher vers (Vallée d'Alterac - Sud " ..
        yellow ..
        "[14]" ..
        white ..
        "). Une fois sur place, elle commencera un rituel d’invocation nécessitant 10 personnes pour l’aider. Si elle réussit, Lokholar le Seigneur des Glaces sera invoquée pour tuer les joueurs de l’Alliance.",
}
kQuestInstanceData.BGAlteracValleyNorth.Horde[14] = {
    Title = "Lokholar le Seigneur de glace",
    Id = 6801,
    Level = 60,
    Attain = 51,
    Aim =
    "Vous devez abattre nos ennemis et m’apporter leur sang. Une fois assez de sang récolté, le rituel d’invocation pourra commencer. \n\nLa victoire sera assurée lorsque le seigneur élémentaire sera lâché sur l’armée des Foudrepiques.",
    Location = "Thurloga primaliste (vallée d’Alterac - Sud " .. yellow .. "[8]" .. white .. ")",
    Note = "Après avoir rendu environ 150 sangs, le Thurloga primaliste commencera à marcher vers (Vallée d'Alterac - Sud " ..
        yellow ..
        "[14]" ..
        white ..
        "). Une fois sur place, elle commencera un rituel d’invocation nécessitant 10 personnes pour l’aider. Si elle réussit, Lokholar le Seigneur des Glaces sera invoquée pour tuer les joueurs de l’Alliance.",
}
kQuestInstanceData.BGAlteracValleyNorth.Horde[15] = {
    Title = "L'appel des airs - l'escadrille de Guse",
    Id = 6825,
    Level = 60,
    Attain = 51,
    Aim =
    "Mes cavaliers sont prêts à frapper le champ de bataille central ; mais d’abord, je dois leur assouvir – les préparer à l’assaut. \n\nJ’ai besoin de assez de chair de soldat Foudrepique pour nourrir une flotte ! Des centaines de livres ! Tu peux sûrement gérer ça, non ? Allez-y !",
    Location = "Commandant d’escadre Guse (vallée d’Alterac - Sud " .. yellow .. "[13]" .. white .. ")",
    Note =
    "Tuez les PNJ de la Horde pour obtenir la chair du soldat Foudrepique. Il faudrait 90 chair pour que le Chef d'escadrille fasse ce qu’elle fait.",
}
kQuestInstanceData.BGAlteracValleyNorth.Horde[16] = {
    Title = "L'appel des airs - l'escadrille de Jeztor",
    Id = 6826,
    Level = 60,
    Attain = 51,
    Aim =
    "Mes Cavaliers de Guerre doivent goûter à la chair de leurs cibles. Cela garantira une frappe chirurgicale contre nos ennemis ! \n\nMa flotte est la deuxième plus puissante de notre commandement aérien. Ainsi, ils frapperont les adversaires les plus puissants. Pour cela, ils ont donc besoin de la chair des lieutenants Foudrepique.",
    Location = "Commandant d’escadre Jeztor (Vallée d’Alterac - Sud " .. yellow .. "[13]" .. white .. ")",
    Note = "Tuez les PNJ de l’Alliance pour la chair du lieutenant Foudrepique.",
}
kQuestInstanceData.BGAlteracValleyNorth.Horde[17] = {
    Title = "L'appel des airs - l'escadrille de Mulverick",
    Id = 6827,
    Level = 60,
    Attain = 51,
    Aim =
    "D’abord, mes cavaliers de guerre ont besoin de cibles à viser – des cibles prioritaires. Je vais devoir leur donner la chair des commandants Foudrepique. Malheureusement, ces petits sont retranchés profondément derrière les lignes ennemies ! Vous avez clairement du pain sur la planche.",
    Location = "Chef d'escadrille Mulverick (Vallée d'Alterac - Sud " .. yellow .. "[13]" .. white .. ")",
    Note = "Tuez les PNJ de l’Alliance pour la chair du commandant Foudrepique.",
}

--------------- Arathi Basin ---------------
kQuestInstanceData.BGArathiBasin = {
    Story =
    "Le bassin d’Arathi, situé dans les hautes terres d’Arathi, est un champ de bataille rapide et excitant. Le bassin lui-même est riche en ressources et convoité à la fois par la Horde et l’Alliance. Les Profanateurs Abandonnés et la Ligue d’Arathor sont arrivés dans le bassin d’Arathi pour faire la guerre à ces ressources naturelles et les revendiquer au nom de leurs camps respectifs.",
    Caption = "Bassin d'Arathi",
    Alliance = {},
    Horde = {}
}
kQuestInstanceData.BGArathiBasin.Alliance[1] = {
    Title = "La bataille pour le bassin Arathi !",
    Id = 8105,
    Level = 55,
    Attain = 50,
    Aim =
    "Attaquez la mine, la scierie, la forge et la ferme, puis revenez voir le grand maréchal Oslight au Refuge de l'Ornière.",
    Location = "Maréchal de camp Oslight (Hautes-terres d'Arathi - Refuge Pointe " .. yellow .. "46,45" .. white .. ")",
    Note = "Les lieux à assaillir sont indiqués sur la carte par les chiffres 2 à 5.",
}
kQuestInstanceData.BGArathiBasin.Alliance[2] = {
    Title = "Contrôler quatre bases",
    Id = 8114,
    Level = 60,
    Attain = 60,
    Aim =
    "Entrez dans le Bassin Arathi, capturez et contrôlez quatre bases simultanément, puis revenez voir le grand maréchal Oslight au Refuge de l'Ornière.",
    Location = "Maréchal de camp Oslight (Hautes-terres d'Arathi - Refuge Pointe " .. yellow .. "46,45" .. white .. ")",
    Note = "Vous devez être Amical avec la Ligue d'Arathor pour obtenir cette quête.",
}
kQuestInstanceData.BGArathiBasin.Alliance[3] = {
    Title = "Prendre cinq bases",
    Id = 8115,
    Level = 60,
    Attain = 60,
    Aim = "Contrôlez 5 bases du Bassin Arathi simultanément, puis revenez voir le grand maréchal Oslight au Refuge de l'Ornière.",
    Location = "Maréchal de camp Oslight (Hautes-terres d'Arathi - Refuge Pointe " .. yellow .. "46,45" .. white .. ")",
    Note = "Vous devez être Exalté avec la Ligue d'Arathor pour obtenir cette quête.",
    Rewards = {
        Text = "Récompense :",
        { id = 20132 }, --Arathor Battle Tabard Tabard
    }
}
kQuestInstanceData.BGArathiBasin.Horde[1] = {
    Title = "La bataille pour le bassin Arathi !",
    Id = 8120,
    Level = 25,
    Attain = 25,
    Aim =
    "Attaquez la mine, la scierie, la forge et l'écurie du bassin Arathi, puis revenez voir le Maître de la mort Dwire, au Trépas-d'Orgrim.",
    Location = "Maître de la Mort Dwire (Hautes-terres d'Arathi - Halte de Marteau " .. yellow .. "74,35" .. white .. ")",
    Note = "Les lieux à assaillir sont indiqués sur la carte par les chiffres 1 à 4.",
}
kQuestInstanceData.BGArathiBasin.Horde[2] = {
    Title = "Prendre quatre bases",
    Id = 8121,
    Level = 60,
    Attain = 60,
    Aim = "Contrôlez quatre bases du Bassin Arathi simultanément, puis revenez voir le Maître de la mort Dwire, au Trépas-d'Orgrim.",
    Location = "Maître de la Mort Dwire (Hautes-terres d'Arathi - Halte de Marteau " .. yellow .. "74,35" .. white .. ")",
    Note = "Vous devez être Amical avec les Profanateurs pour obtenir cette quête.",
}
kQuestInstanceData.BGArathiBasin.Horde[3] = {
    Title = "Prendre cinq bases",
    Id = 8122,
    Level = 60,
    Attain = 60,
    Aim = "Contrôlez 5 bases du Bassin Arathi simultanément, puis revenez voir le Maître de la mort Dwire, au Trépas-d'Orgrim.",
    Location = "Maître de la Mort Dwire (Hautes-terres d'Arathi - Halte de Marteau " .. yellow .. "74,35" .. white .. ")",
    Note = "Vous devez être Exalté avec les Profanateurs pour obtenir cette quête.",
    Rewards = {
        Text = "Récompense :",
        { id = 20131 }, --Battle Tabard of the Defilers Tabard
    }
}

--------------- Warsong Gulch ---------------
kQuestInstanceData.BGWarsongGulch = {
    Story =
    "Niché dans la région sud de la forêt d'Orneval, la Gorge Warsong se trouve près de la zone où Grom Hurlenfer et ses orcs ont abattu d'immenses portions de forêt lors des événements de la Troisième Guerre. Certains orcs sont restés dans les environs, poursuivant leur déforestation pour alimenter l'expansion de la Horde. Ils se font appeler les Cavaliers Warsong. \nLes Elfes de la Nuit, qui ont commencé une offensive massive pour reprendre les forêts d'Orneval, concentrent maintenant leur attention sur l'expulsion définitive des Cavaliers de leurs terres. Ainsi, les Sentinelles Aile-Argent ont répondu à l'appel et ont juré qu'elles ne se reposeront pas avant que chaque dernier Orc soit vaincu et chassé de la Gorge Warsong. ",
    Caption = "Goulet des Warsong",
    Alliance = {},
    Horde = {}
}

--------------- The Crescent Grove ---------------
kQuestInstanceData.TheCrescentGrove = {
    Story =
    "Un bosquet caché dans le sud d'Orneval surplombant le lac Mystral qui servait autrefois de retraite aux druides pendant plusieurs années, une présence maléfique a pris racine dans la région. \nÀ l'origine un bosquet caché qui servait de retraite calme pour les druides, ces derniers temps la tribu Groveweald s'y est installée en fuyant la folie de la tribu Foulweald, expulsant plusieurs des habitants originels dans le processus. Cependant, malgré leurs tentatives d’échapper à la folie, ils y ont succombé avec le temps. \nKalanar Brightshine y vivait autrefois, avant d'être expulsé du bosquet par les furbolgs de la Groveweald et que sa maison ne soit incendiée. \nLes forces démoniaques de la Légion ardente, dirigées par le gardien de malheur Maître Raxxieth, se sont établies dans le bosquet, commençant à corrompre la clairière. La Légion a déjà laissé sa marque sous la forme de la Cicatrice Vilepointe, perturbant l'équilibre et dérangeant les esprits.",
    Caption = "Bosquet du Croissant",
    Alliance = {},
    Horde = {}
}
kQuestInstanceData.TheCrescentGrove.Alliance[1] = {
    Title = "Le Groveweald Déchaîné",
    Id = 40089,
    Level = 33,
    Attain = 26,
    Aim = "Aventurez-vous dans le Bosquet Croissant et récupérez 8 Insignes de Groveweald auprès des furbolgs à l'intérieur pour Grol l'Exilé.",
    Location = "Grol l'Exilé (Orneval " .. yellow .. "56,59" .. white .. ")",
    Note = "Butin des furbolgs.",
}
kQuestInstanceData.TheCrescentGrove.Alliance[2] = {
    Title = "Les Anciens Peu Avisés",
    Id = 40090,
    Level = 34,
    Attain = 26,
    Aim = "Apportez les pattes du Vieil 'Œil Unique' et du Vieil Gueule-Noire de l'intérieur du Bosquet Croissant à Grol l'Exilé.",
    Location = "Grol l'Exilé (Orneval " .. yellow .. "56,59" .. white .. ")",
    Note = "Butin des furbolgs près du premier boss.",
    Rewards = {
        Text = "Récompense :",
        { id = 60179 }, --Grol's Band Ring
    }
}
kQuestInstanceData.TheCrescentGrove.Alliance[3] = {
    Title = "Bosquet du Croissant",
    Id = 40091,
    Level = 37,
    Attain = 28,
    Aim = "Détruisez la source de corruption à l'intérieur du Bosquet Croissant.",
    Location = "Denatharion <Maître des Druides> (Teldrassil - Darnassus " .. yellow .. "24,48" .. white .. ")",
    Note = "Vous devez tuer le dernier boss.",
    Rewards = {
        Text = "Récompense : Choisissez-en une",
        { id = 60180 }, --Sentinel Chain Chest, Mail
        { id = 60181 }, --Groveweave Cloak Back
        { id = 60182 }, --Epaulets of Forest Wisdom Shoulder, Cloth
        { id = 60183 }, --Bushstalker Mask Head, Leather
    }
}
kQuestInstanceData.TheCrescentGrove.Alliance[4] = {
    Title = "Maillet de Kalanar",
    Id = 40326,
    Level = 33,
    Attain = 25,
    Aim =
    "Rendez-vous au Bosquet Croissant et trouvez la maison incendiée de Kalanar Brightshine. Ensuite, récupérez le Maillet de Kalanar et rapportez-le-lui à Astranaar.",
    Location = "Kalanar Brightshine (Orneval " .. yellow .. "36,52" .. white .. ")",
    Note = "Contenu dans 'Coffre Fort de Kalanar'" .. yellow .. " [a]",
}
kQuestInstanceData.TheCrescentGrove.Horde[1] = kQuestInstanceData.TheCrescentGrove.Alliance[1]
kQuestInstanceData.TheCrescentGrove.Horde[2] = kQuestInstanceData.TheCrescentGrove.Alliance[2]
kQuestInstanceData.TheCrescentGrove.Horde[3] = {
    Title = "Éradiquer le Mal",
    Id = 40147,
    Level = 37,
    Attain = 26,
    Aim = "Aventurez-vous dans le Bosquet Croissant et éradiquez le mal à l'intérieur.",
    Location = "Loruk Marcheforêt (Orneval - Poste de Tranchebois " .. yellow .. "73,59" .. white .. ")",
    Note = "La chaîne de quêtes commence également auprès de Loruk Marcheforêt. Vous devez tuer le dernier boss.",
    Prequest = "Mystères du Bosquet -> Rapport de Feran",
    Rewards = {
        Text = "Récompense : Choisissez-en une",
        { id = 60213 }, --Outrider Chain Chest, Mail
        { id = 60214 }, --Strongwind Cloak Back
        { id = 60215 }, --Foreststrider Spaulders Shoulder, Leather
        { id = 60216 }, --Hat of Forest Medicine Head, Cloth
    }
}

--------------- Karazhan Crypt ---------------
kQuestInstanceData.KarazhanCrypt = {
    Story =
    "La Crypte de Karazhan est un donjon instance situé dans le Défilé de l’Estaine. Quelque chose ranime les morts dans les catacombes abandonnées, trouvez la source afin que les morts puissent reposer en paix.",
    Caption = "Crypte de Karazhan",
    Alliance = {},
    Horde = {}
}
kQuestInstanceData.KarazhanCrypt.Alliance[1] = {
    Title = "Le Mystère de Karazhan VII",
    Id = 40317,
    Level = 60,
    Attain = 58,
    Aim =
    "Aventurez-vous dans les Cryptes de Karazhan, une fois à l'intérieur, tuez Alarus, le gardien des Cryptes pour le Magus Ariden Dusktower dans le Passage de la Mort.",
    Location = "Magus Ariden Dusktower (Passage de la Mort " .. yellow .. "52,34" .. white .. ")",
    Note = "Clé de la Crypte de Karazhan provenant de la quête (Le Mystère de Karazhan VI). Vous pouvez trouver Alarus à [5].",
    Prequest = "Le Mystère de Karazhan I >> Le Mystère de Karazhan VI",
    Rewards = {
        Text = "Récompense : Choisissez-en une",
        { id = 60463 }, --Arcane Charged Pendant Neck
        { id = 60464 }, --Orb of Kaladoon Trinket
        { id = 60465 }, --Arcane Strengthened Band Ring
    }
}
kQuestInstanceData.KarazhanCrypt.Alliance[2] = {
    Title = "Aucun Honneur Parmi les Chefs",
    Id = 41374,
    Level = 61,
    Attain = 60,
    Aim = "Tuez le Strigoi Vorace dans les Cryptes de Karazhan et retournez voir Le Cuisinier dans les Salles Inférieures de Karazhan.",
    Location = "Le Cuisinier près de (" .. yellow .. "[Salles Inférieures de Karazhan- e]" .. white .. ")",
    Note = "butin de [Strigoi Vorace]. La ligne de quêtes commence par [Recettes de Kezan] obtenues dans " ..
        yellow .. "[Tour de Karazhan]" .. white .. ".",
    Prequest = "La Majesté d'un Chef",
    Rewards = {
        Text = "Récompense :",
        { id = 92045 }, --Recipe: Empowering Herbal Salad Pattern
    }
}
kQuestInstanceData.KarazhanCrypt.Horde[1] = {
    Title = "Les Profondeurs de Karazhan VII",
    Id = 40310,
    Level = 60,
    Attain = 58,
    Aim =
    "Aventurez-vous dans les Cryptes de Karazhan, une fois à l'intérieur, tuez Alarus, le gardien des Cryptes pour Kor'gan à Stonard.",
    Location = "Kor'gan (Marais des Chagrins " .. yellow .. "44,55" .. white .. ")",
    Note = "Clé de la Crypte de Karazhan provenant de la quête (Les Profondeurs de Karazhan VI). Vous pouvez trouver Alarus à [5].",
    Prequest = "Les Profondeurs de Karazhan I >> Les Profondeurs de Karazhan VI",
    Rewards = {
        Text = "Récompense : Choisissez-en une",
        { id = 60459 }, --Charged Arcane Ring Ring
        { id = 60460 }, --Tusk of Gardon Neck
        { id = 60461 }, --Blackfire Orb Trinket
    }
}
kQuestInstanceData.KarazhanCrypt.Horde[2] = kQuestInstanceData.KarazhanCrypt.Alliance[2]

--------------- Caverns Of Time: The Black Morass ---------------
kQuestInstanceData.CavernsOfTimeBlackMorass = {
    Story =
    "Dans les Cavernes du Temps, à Tanaris, le Portail Noir rejoue l'histoire de sa première ouverture. Les Dragons de Bronze, gardiens du temps, ont besoin de votre aide pour maintenir la stabilité de la ligne temporelle et écraser la conspiration des déchus.",
    Caption = "Cavernes du Temps : Le Marais Noir",
    Alliance = {},
    Horde = {}
}
kQuestInstanceData.CavernsOfTimeBlackMorass.Alliance[1] = {
    Title = "La Première Ouverture du Portail Noir",
    Id = 80605,
    Level = 60,
    Attain = 60,
    Aim = "Entrez dans les Voies du Temps pour retourner dans le passé du Marais Noir et tuez Antnormi. Apportez sa tête à Kheyna.",
    Location = "Chromie (Tanaris - Cavernes du Temps " .. yellow .. "57,59" .. white .. ")",
    Note = "La ligne de quêtes commence avec Lizzarik <Marchand d'Armes> (Les Tarides - patrouille de la Croisée à Cabestan " ..
        yellow .. "57,37" .. white .. "). butin de [4].",
    Prequest = "Une Occasion Étincelante > Une Bonne Action Sanglante > Une Lettre d'un Ami >> Un Voyage dans les Cavernes",
    Rewards = {
        Text = "Récompense : Choisissez-en une",
        { id = 82950 }, --X-51 Arcane Ocular Implants Head, Cloth
        { id = 82951 }, --X-52 Stealth Ocular Implants Head, Leather
        { id = 82952 }, --X-53 Ranger Ocular Implants Head, Mail
        { id = 82953 }, --X-54 Guardian Ocular Implants Head, Plate
    }
}
kQuestInstanceData.CavernsOfTimeBlackMorass.Alliance[2] = {
    Title = "La Trahison de Bronze",
    Id = 40342,
    Level = 60,
    Attain = 58,
    Aim = "Tuez Chronar et apportez sa tête à Tyvadrius dans les Cavernes du Temps.",
    Location = "Tyvadrius (Tanaris - Cavernes du Temps " .. yellow .. "59,60" .. white .. ")",
    Note = "Vous devez tuer le premier boss.",
    Rewards = {
        Text = "Récompense : Choisissez-en une",
        { id = 60497 }, --Pendant of Tyvadrius Neck
        { id = 60498 }, --Halberd of the Bronze Defender Polearm
        { id = 60499 }, --Ring of Tyvadrius Ring
    }
}
kQuestInstanceData.CavernsOfTimeBlackMorass.Alliance[3] = {
    Title = "Sable Corrompu",
    Id = 40340,
    Level = 60,
    Attain = 58,
    Aim = "Recueillez un Sable Corrompu pour Dronormu dans les Cavernes du Temps.",
    Location = "Dronormu (Tanaris - Cavernes du Temps " .. yellow .. "63,58" .. white .. ")",
    Note = "butin de monstres et de boss.",
}
kQuestInstanceData.CavernsOfTimeBlackMorass.Alliance[4] = {
    Title = "Sable en vrac",
    Id = 40341,
    Level = 60,
    Attain = 58,
    Aim = "Collectez 10 Sables Corrompus pour Dronormu dans les Cavernes du Temps.",
    Location = "Dronormu (Tanaris - Cavernes du Temps " .. yellow .. "63,58" .. white .. ")",
    Note = "butin de monstres et de boss.",
}
for i = 1, 4 do
    kQuestInstanceData.CavernsOfTimeBlackMorass.Horde[i] = kQuestInstanceData.CavernsOfTimeBlackMorass.Alliance[i]
end

--------------- Hateforge Quarry ---------------
kQuestInstanceData.HateforgeQuarry = {
    Story =
    "La Carrière Forge-Haine est un donjon instancié situé dans les Steppes Ardentes. Cachée le long des murs sud-est des Steppes Ardentes, la Carrière Forge-Haine est le dernier effort des nains Sombrefer pour trouver une nouvelle arme à utiliser contre leurs adversaires. La carrière, apparemment innocente, cache une caverne insidieuse où les nains Ombreforge complotent de nouveaux stratagèmes contre tous ceux qui s'opposent à eux.",
    Caption = "Carrière de Forge-Haine",
    Alliance = {},
    Horde = {}
}
kQuestInstanceData.HateforgeQuarry.Alliance[1] = {
    Title = "Présence rivale",
    Id = 40458,
    Level = 54,
    Attain = 47,
    Aim = "Découvrez ce qui est en train d'être creusé dans la Carrière Forge-Haine.",
    Location = "Surveillant Poignéepétrole <La Confrérie du Thorium> (Gorge des Vents Brûlants - Point de Thorium " ..
        yellow .. "38.1,27.0" .. white .. ").",
    Note = "Les monstres Chimiste Forge-Haine laissent tomber des Flacons de Brassin Forge-Haine remplis pour la quête.",
}
kQuestInstanceData.HateforgeQuarry.Alliance[2] = {
    Title = "Mutinerie de l'Union des Mineurs II",
    Id = 40468,
    Level = 50,
    Attain = 45,
    Aim =
    "Tuez 20 Mineurs Forge-Haine à la Carrière Forge-Haine et retournez voir Morgrim Poigne-de-Feu au Goulot de Blackrock dans les Steppes Ardentes.",
    Location = "Morgrim Poigne-de-Feu (Steppes Ardentes - Goulot de Blackrock " .. yellow .. "75.6,68.3" .. white .. ").",
    Note = "La chaîne de quêtes commence auprès de Radgan Brûleflamme avec la quête \"Gagner la confiance d’Orvak\" (Steppes Ardentes - Goulot de Blackrock " ..
        yellow .. "76.1,67.6" .. white .. ").",
    Prequest = "Gagner la confiance d’Orvak -> Entendre l’histoire d’Orvak -> La cache de Sternrock -> Mutinerie de l'Union des Mineurs",
    Rewards = {
        Text = "Récompense :",
        { id = 60673 }, --Cuffs of Justice Wrist, Plate
    }
}
kQuestInstanceData.HateforgeQuarry.Alliance[3] = {
    Title = "Le véritable contremaître",
    Id = 40463,
    Level = 51,
    Attain = 45,
    Aim = "Tuez Bargul Marteau-noir " ..
        yellow ..
        "[1]" ..
        white .. " et récupérez les Ordres du Sénat pour Orvak Sternrock au Goulot de Blackrock dans les Steppes Ardentes.",
    Location = "Orvak Sternrock (Steppes Ardentes - Goulot de Blackrock " .. yellow .. "75.9,68.2" .. white .. ").",
    Note = "La chaîne de quêtes commence auprès de Radgan Brûleflamme avec la quête \"Gagner la confiance d’Orvak\" (Steppes Ardentes - Goulot de Blackrock " ..
        yellow ..
        "76.1,67.6" .. white .. ".\nTuez Bargul Marteau-noir et prenez les Ordres du Sénat sur la table à côté du boss.)",
    Prequest = "Gagner la confiance d’Orvak -> Entendre son histoire -> La réserve de Sternrock",
    Rewards = {
        Text = "Récompense : Choisissez-en une",
        { id = 60665 }, --Deepblaze Signet Ring
        { id = 60666 }, --Sternrock Trudgers Feet, Leather
        { id = 60667 }, --Firepike's Lucky Trousers Legs, Cloth
    }
}
kQuestInstanceData.HateforgeQuarry.Alliance[4] = {
    Title = "Sang Étincelant",
    Id = 41361,
    Level = 50,
    Attain = 50,
    Aim = "Trouvez quelqu’un pour vous apprendre à propos de la gemme brûlante",
    Location = "Éclat Scintillant (Carrière Forge-Haine" .. yellow .. "[74, 73]" .. white .. ").",
    Note = red ..
        "(Métiers de Joaillerie UNIQUEMENT)" ..
        white ..
        " Trouvez 'Éclat Scintillant' et recevez la quête. Vous recevrez la récompense en terminant la dernière quête de la chaîne de quêtes.",
    Folgequest = "Maîtrise Forgefoudres",
    Rewards = {
        Text = "Récompense : Tous",
        { id = 61818 }, --Gorgeous Mountain Gemstone Enchant
        { id = 70209 }, --Plans: Gorgeous Mountain Gemstone Pattern
    }
}
kQuestInstanceData.HateforgeQuarry.Alliance[5] = {
    Title = "Rumeurs sur le Brassin Forge-Haine",
    Id = 40490,
    Level = 54,
    Attain = 45,
    Aim =
    "Explorez la Carrière Forge-Haine et récupérez un Flacon de Fer Sombre et les documents de chimie Forge-Haine, puis retournez voir Varlag Barbe-du-Crépuscule à la Vigie de Morgan dans les Steppes Ardentes.",
    Location = "Varlag Barbe-du-Crépuscule (Steppes Ardentes - Vigie de Morgan " .. yellow .. "85.1,67.6" .. white .. ").",
    Note = "Les monstres Chimiste Forge-Haine laissent tomber le Flacon de Fer Sombre pour la quête, les documents de chimie Forge-Haine se trouvent dans la boîte." ..
        yellow .. "[a]" .. white .. ".",
    Rewards = {
        Text = "Récompenses :",
        { id = 2686 },  --Thunder Ale Drinkable
        { id = 60699 }, --Varlag's Clutches Hands, Leather
    }
}
kQuestInstanceData.HateforgeQuarry.Alliance[6] = {
    Title = "Assaut sur Forge-Haine",
    Id = 40489,
    Level = 57,
    Attain = 45,
    Aim =
    "Aventurez-vous dans la Carrière des Fournaises de la Haine et éliminez la présence du Marteau du Crépuscule profondément à l'intérieur, une fois terminé, retournez voir le roi Magni Barbe-de-Bronze à Forgefer.",
    Location = "Sénateur Granitécuir (Steppes ardentes - Veille de Morgan " .. yellow .. "85.2,67.9" .. white .. ").",
    Note = "Tuez le dernier boss Har'gesh Porte-malheur " ..
        yellow .. "[5]" .. white .. ".\nLa suite de quêtes commence avec la quête 'Enquête sur la Fournaise de la Haine' chez le même donneur de quêtes.",
    Prequest = "Enquête sur la Fournaise de la Haine -> Rapport de la Fournaise de la Haine -> La Réponse du Roi",
    Rewards = {
        Text = "Récompense : Choisissez-en une",
        { id = 60694 }, --Crown of Grobi Head, Mail
        { id = 60695 }, --Sigil of Heritage Ring
        { id = 60696 }, --Rubyheart Mallet One-Hand, Mace
    }
}
kQuestInstanceData.HateforgeQuarry.Alliance[7] = {
    Title = "Pourquoi pas les deux ?",
    Id = 41142,
    Level = 50,
    Attain = 40,
    Aim =
    "Obtenez le Cœur de Landslide dans les profondeurs de Maraudon, et l'Essence de Corrosion à la Carrière de Fureur de Haine pour Frig Forgefoudres à Pic de l'Aerie",
    Location = "Frig Forgefoudres (Terres Ingrates - Pic de l'Aerie " .. yellow .. "[10.0, 49.3]" .. white .. ").",
    Note = "Corrosis se trouve à " .. yellow .. "[3]" .. white .. ".",
    Prequest = "Prouver un point -> Je l'ai lu dans un livre une fois",
    Folgequest = "Maîtrise Forgefoudres",
    Rewards = {
        Text = "Récompense :",
        { id = 40080 }, --Thunderforge Lance Polearm
    }
}
for i = 1, 4 do
    kQuestInstanceData.HateforgeQuarry.Horde[i] = kQuestInstanceData.HateforgeQuarry.Alliance[i]
end
kQuestInstanceData.HateforgeQuarry.Horde[5] = {
    Title = "Chasse à l'ingénieur Figgles",
    Id = 40539,
    Level = 55,
    Attain = 48,
    Location = "Maîtresse Katalla (Steppes ardentes - Forteresse Karfang " ..
        yellow .. "89.4,24.5" .. white .. " coin nord-est des Steppes ardentes).",
    Note = "Tuez l'Ingénieur Figgles " .. yellow .. "[2]" .. white .. " dans la Carrière des Fournaises de la Haine pour la Maîtresse des Worgs Katalla.",
    Prequest = "Particulier Ne Suffira Même Pas",
    Rewards = {
        Text = "Récompense : Choisissez-en une",
        { id = 60771 }, --Pyrehand Gloves Hands, Cloth
        { id = 60772 }, --Fur of Navakesh Back
        { id = 60773 }, --Blackrock Authority One-Hand, Mace
        { id = 60774 }, --Girdle of Galron Waist, Mail
    }
}
kQuestInstanceData.HateforgeQuarry.Horde[6] = {
    Title = "Du Nouveau et de l'Ancien IV",
    Id = 40504,
    Level = 57,
    Attain = 45,
    Aim =
    "Aventurez-vous dans la Carrière des Fournaises de la Haine, et éliminez la présence du Marteau du Crépuscule à l'intérieur pour Karfang dans la Forteresse Karfang.",
    Location = "Karfang (Steppes Ardentes - Fort Karfang " ..
        yellow .. "90.1,22.5" .. white .. " coin nord-est des Steppes ardentes).",
    Note = "Tuez le dernier boss Har'gesh Porte-malheur " ..
        yellow ..
        "[5]" ..
        white ..
        ".\nLa suite de quêtes commence auprès du Conseiller Vargek (Steppes ardentes - Forteresse Karfang " ..
        yellow .. "90.0,22.7" .. white .. " coin nord-est des Steppes ardentes) avec la quête 'Du Nouveau et de l'Ancien'.",
    Prequest = "Du Nouveau et de l'Ancien -> Du Nouveau et de l'Ancien II -> Du Nouveau et de l'Ancien III",
    Rewards = {
        Text = "Récompense : Choisissez-en une",
        { id = 60734 }, --Blade of the Warleader Main Hand, Sword
        { id = 60735 }, --Obsidian Gem Choker Neck
        { id = 60736 }, --Battlemaster Helm Head, Plate
    }
}

--------------- Stormwind Vault ---------------
kQuestInstanceData.StormwindVault = {
    Story =
    "La Salle des coffres de Hurlevent est un donjon situé à Hurlevent. Les runes de protection du Coffre faiblissent alors que les horreurs à l'intérieur menacent à nouveau Azeroth, vous devez descendre et arrêter ces démons une bonne fois pour toutes.",
    Caption = "Caveau de Hurlevent",
    Alliance = {},
    Horde = {}
}
kQuestInstanceData.StormwindVault.Alliance[1] = {
    Title = "Récupération des Chaînes du Coffre",
    Id = 40426,
    Level = 63,
    Attain = 55,
    Aim = "Dans la Salle des coffres de Hurlevent, tuez les Constructs Runique pour 2 Chaînes Runique, rapportez-les à Koli Cœur-de-vapeur.",
    Location = "Koli Cœur-de-vapeur (Hurlevent " .. yellow .. "54,47" .. white .. ")",
    Note = "Vous devez tuer les monstres Construct Runique.",
}
kQuestInstanceData.StormwindVault.Alliance[2] = {
    Title = "Fin d'Arc'Tiras",
    Id = 40427,
    Level = 63,
    Attain = 55,
    Aim =
    "Aventurez-vous profondément dans la Salle des coffres de Hurlevent, trouvez Arc'tiras, et tuez-le pour le bien de Hurlevent. Une fois terminé, retournez voir Pepin Ainsworth.",
    Location = "Pepin Ainsworth (Hurlevent " .. yellow .. "54,47" .. white .. ")",
    Note = "Vous devez tuer le dernier boss.",
    Rewards = {
        Text = "Récompense : Choisissez-en une",
        { id = 60624 }, --Goldplated Royal Crossbow Crossbow
        { id = 60625 }, --Golden Gauntlets of Stormwind Hands, Plate
        { id = 60626 }, --Regal Goldthreaded Sash Waist, Cloth
    }
}
kQuestInstanceData.StormwindVault.Alliance[3] = {
    Title = "L'Ennemi Dépose",
    Id = 41357,
    Level = 62,
    Attain = 60,
    Aim = "Ramenez le Cœur d'Arc'Tiras à Al'Dorel.",
    Location = "Al'Dorel (Eterrefeu " .. yellow .. "56,45" .. white .. ")",
    Note = "Vous devez tuer le dernier boss.\nLa chaîne de quêtes commence par la Chute d'Améthyste Enchantée dans " ..
        yellow .. "Tour de Karazhan [2]" .. white .. " boss.\nRécompense de la dernière quête de la chaîne.",
    Prequest = "Endormi Sous la Neige",
    Folgequest = "Réveillé au lever du soleil",
    Rewards = {
        Text = "Récompense : Choisissez-en une",
        { id = 55133 }, --Claw of the Mageweaver Off Hand, Fist Weapon
        { id = 55134 }, --Rod of Permafrost Wand
        { id = 55135 }, --Shard of Leyflow Trinket
    }
}
kQuestInstanceData.StormwindVault.Alliance[4] = {
    Title = "Le Tome des Intrications Arcaniques et des Phénomènes Magiques IX",
    Id = 40425,
    Level = 63,
    Attain = 58,
    Aim = "Récupérez le Tome des Intrications Arcaniques et des Phénomènes Magiques IX pour Mazen Mac'Nadir à Hurlevent.",
    Location = "Mazen Mac'Nadir (Hurlevent " .. yellow .. "42,64" .. white .. ")",
    Note = "Près de " .. yellow .. "[3]" .. white .. " boss.",
    Rewards = {
        Text = "Récompense :",
        { id = 60622 }, --Ring of the Academy Ring
    }
}
for i = 1, 3 do
    kQuestInstanceData.StormwindVault.Horde[i] = kQuestInstanceData.StormwindVault.Alliance[i]
end

--------------- Ostarius ---------------
kQuestInstanceData.Ostarius = {
    Story =
    "Ostarius se dresse comme un colossal gardien titanesque, un sentinelle silencieux forgé à partir de pierre céleste et imprégné de l'essence brute des étoiles. Chargé de garder les voûtes les plus sacrées d'Uldum, il est immobile depuis des éons, sa conscience cosmique liée aux machines façonnant le monde du Panthéon. Contrairement à ceux corrompus par les Anciens Dieux, Ostarius reste un exécutant implacable de la logique des Titans, prêt à incinérer toute 'anomalie organique' menaçant la sainteté de son ancien devoir.",
    Caption = "Ostaire",
    Alliance = {},
    Horde = {}
}
kQuestInstanceData.Ostarius.Alliance[1] = {
    Title = "Gardien de la Porte",
    Id = 40107,
    Level = 60,
    Attain = 58,
    Aim =
    "Vainquez Ostarius. Retournez à la Salle des Explorateurs et informez le Grand Explorateur Magellas des événements survenus à la porte.",
    Location = "Socle d'Uldum (Tanaris " .. yellow .. "37,81" .. white .. ")",
    Note = "Prérequis du Grand Explorateur Magellas (Forgefer - Salle des Explorateurs " ..
        yellow .. "69.9,18.5" .. white .. "). Vous devez tuer Ostarius.",
    Prequest = "Partenariat Inhabituel -> Propriétaire Initial -> Portes d'Uldum",
}
kQuestInstanceData.Ostarius.Horde[1] = {
    Title = "Gardien de la Porte",
    Id = 40115,
    Level = 60,
    Attain = 58,
    Aim =
    "Vainquez Ostarius. Retournez à Hautebrande et informez le Sage Chercheur de Vérité des événements survenus à la porte.",
    Location = "Socle d'Uldum (Tanaris " .. yellow .. "37,81" .. white .. ")",
    Note = "Prérequis du Sage Chercheur de Vérité (Hautebrande " ..
        yellow .. "34,47" .. white .. "). Vous devez tuer Ostarius.",
    Prequest = "Le Loup Solitaire -> Cicatrices du Passé -> Uldum Attend",
}

--------------- Gilneas City ---------------
kQuestInstanceData.GilneasCity = {
    Story =
    "La ville de Gilneas est un donjon d'instance situé à Gilneas. Située au cœur de cette terre autrefois isolée, la ville de Gilneas fut autrefois un bastion d'espoir pour son peuple. Établie après s'être libérée du règne des seigneurs arathoriens, elle représentait un symbole de résilience et de prospérité. Cependant, elle n'est aujourd'hui qu'une simple coquille de sa beauté passée, avec une présence sombre jetant une ombre oppressante sur Gilneas et rappelant sa gloire passée. Des hurlements lointains résonnent à travers la ville, souvenirs hantants de ses nouveaux occupants. Pourtant, il est possible que tout le monde ne soit pas parti et que leur roi maudit soit encore vivant.",
    Caption = "Cité de Gilnéas",
    Alliance = {},
    Horde = {}
}
kQuestInstanceData.GilneasCity.Alliance[1] = {
    Title = "Le Juge et le Fantôme",
    Id = 40975,
    Level = 46,
    Attain = 35,
    Aim = "Tuez le Juge Sutherland " ..
        yellow .. "[3]" .. white .. " à l'intérieur de la ville de Gilneas pour le Fantôme Furieux à la Ferme Glaymore à Gilneas.",
    Location = "Fantôme Furieux (Gilneas - Ferme Glaymore " .. yellow .. "52.9,27.9" .. white .. ")",
    Note =
    "Vous pouvez trouver le Fantôme Enragé à l'intérieur du bâtiment sur la montagne. En entrant par les portes de Gilneas, suivez la montagne sur votre gauche (est), en passant par un champ avec des moulins à vent, vous trouverez un chemin menant à la mer, presque au bord, tournez vers le nord et suivez le chemin (à peine visible).",
    Rewards = {
        Text = "Récompense : Choisissez-en une",
        { id = 61620 }, --Glaymore Family Breastplate Chest, Mail
        { id = 61621 }, --Ceremonial Gilnean Pike Polearm
        { id = 61622 }, --Glaymore Shawl Back
    }
}
kQuestInstanceData.GilneasCity.Alliance[2] = {
    Title = "Derrière le Mur",
    Id = 40841,
    Level = 41,
    Attain = 36,
    Aim = "Pénétrez dans la ville de Gilneas et récupérez les Plans de Pierre de l'Aube pour Therum Soudforge à Hurlevent.",
    Location = "Therum Soudforge <Forgeron Expert> (Hurlevent - Quartier Nain" ..
        yellow .. "63.3,37" .. white .. ", peut être trouvé en se promenant dans la zone)",
    Note = "les Plans de Pierre de l'Aube dans le bâtiment " .. yellow .. "[a]" .. white .. " sur la boîte.",
    Rewards = {
        Text = "Récompense : Choisissez-en une",
        { id = 61348 }, --Inlaid Plate Boots Feet, Plate
        { id = 61349 }, --Dwarven Battle Bludgeon Main Hand, Mace
    }
}
kQuestInstanceData.GilneasCity.Alliance[3] = {
    Title = "L'Acte de Ravenshire",
    Id = 40966,
    Level = 45,
    Attain = 38,
    Aim = "Trouvez l'Acte de Ravenshire dans la ville de Gilneas et rapportez-le à Caliban Silverlaine.",
    Location = "Baron Caliban Silverlaine (Gilneas - Ravenshire (bâtiment principal) " ..
        yellow .. "58.4,67.8" .. white .. ")",
    Note =
        "l'Acte de Ravenshire sur la table derrière la Régente Celia Harlow et le Régent Mortimer Harlow, à côté du Coffre de la famille Harlow" ..
        yellow .. "[7]" .. white .. ".",
    Rewards = {
        Text = "Récompense : Choisissez-en une",
        { id = 61601 }, --Ebonmere Axe One-Hand, Axe
        { id = 61602 }, --Gilneas Brigade Helmet Head, Plate
        { id = 61603 }, --Robes of Ravenshire Chest, Cloth
        { id = 61604 }, --Greyshire Pauldrons Shoulder, Leather
    }
}
kQuestInstanceData.GilneasCity.Alliance[4] = {
    Title = "L'Ambition de Ravencroft",
    Id = 41112,
    Level = 45,
    Attain = 40,
    Aim = "Récupérez le Livre d'Ur : Volume Deux dans la bibliothèque de la ville de Gilneas et retournez auprès d'Ethan Ravencroft.",
    Location =
        "Ethan Ravencroft (Gilneas - Cimetière Hollow Web - Crypte (coin sud-ouest de Gilneas, à l'est de la rivière)" ..
        yellow .. "33,76" .. white .. ")",
    Note = "le Livre d'Ur dans le bâtiment " .. yellow .. "[b]" .. white .. ", allez à droite, sur la table (côté sud).",
}
kQuestInstanceData.GilneasCity.Alliance[5] = {
    Title = "Annuler la Présence Draconique",
    Id = 40943,
    Level = 47,
    Attain = 35,
    Aim = "Mettez fin à l'Influence Draconique sur Gilneas en tuant la Régente Celia Harlow et le Régent Mortimer Harlow " ..
        yellow .. "[7]" .. white .. " pour Magus Orelius à Ravenshire dans Gilneas.",
    Location = "Magus Orelius <Kirin Tor> (Gilneas - Ravenshire (bâtiment principal) " ..
        yellow .. "57.7,68.5" .. white .. ")",
    Note =
    "Apportez 1 Grand Morceau Lumineux, vous en aurez besoin d'1 pour une pré-quête. Les enchanteresses/enchanteurs les ont ou la maison des ventes peut aider. Cela devrait être pas cher.",
    Prequest = "Fontaine d'Arcana -> Présence Magique -> Présence Draconique ?",
    Rewards = {
        Text = "Récompense : Choisissez-en une",
        { id = 61486 }, --Violet Sash Waist, Cloth
        { id = 61487 }, --Gauntlets of Insight Hands, Mail
    }
}
kQuestInstanceData.GilneasCity.Alliance[6] = {
    Title = "La Chute et la Réascension de Greymane",
    Id = 40956,
    Level = 42,
    Attain = 35,
    Aim = "récupérez la Couronne de Greymane pour Seigneur Darius Ravenwood à Ravenshire dans Gilneas.",
    Location = "Seigneur Darius Ravenwood (Gilneas - Ravenshire (bâtiment principal) " .. yellow .. "58.4,67.6" .. white .. ")",
    Note =
        "La ligne de quêtes commence avec la quête 'Loup Parmi les Moutons' auprès de Baron Caliban Silverlaine (Gilneas - Ravenshire (bâtiment principal) " ..
        yellow ..
        "58.4,67.8" ..
        white ..
        ")\nLa Couronne de Greymane tombe de Genn Greymane " ..
        yellow .. "[8]" .. white .. ", dernier boss au sommet de la tour.",
    Prequest =
    "Loup parmi les moutons -> Une chaîne à la fois -> Sur la piste de la légende -> Retour à Ravenshire -> Lumière faible dans l'obscurité -> Les hommes les plus vils -> Une affaire au carrefour -> Assaut sur le fort de Freyshear ",
    Rewards = {
        Text = "Récompense : 1 ou 2 ou 3 et 4",
        { id = 61497 }, --Ravenwood Belt Waist, Mail
        { id = 61498 }, --Signet of Gilneas Ring
        { id = 61499 }, --Ravenshire Gloves Hands, Leather
        { id = 61369 }, --Ravenshire Tabard Tabard
    }
}
kQuestInstanceData.GilneasCity.Alliance[7] = {
    Title = "Manuscrit sur l'Hydromancie II",
    Id = 41114,
    Level = 45,
    Attain = 38,
    Aim = "Récupérez le Manuscrit sur l'Hydromancie II pour le Magus Hallister à l'île de Theramore dans le marais de Chagrin.",
    Location = "Magus Hallister (Marais de Chagrin - Theramore, tour centrale)",
    Note = red ..
        "(Mage UNIQUEMENT)" ..
        white ..
        " Quête de téléportation du Mage de Theramore.\nle Manuscrit sur l'Hydromancie II dans le bâtiment " ..
        yellow .. "[b]" .. white .. ", allez à droite, sur la commode (côté sud).",
    Prequest = "Sceau démoniaque de Mannoroc",
    Rewards = {
        Text = "Récompense :",
        { id = 92001 }, --Tome of Teleportation: Theramore Spell
    }
}
kQuestInstanceData.GilneasCity.Alliance[8] = {
    Title = "Laissé de mauvaise foi",
    Id = 41285,
    Level = 44,
    Attain = 40,
    Aim = "Retournez avec le collier de l'aventurier à Talvash del Kissel à Forgefer.",
    Location = "Talvash del Kissel (Forgefer - La Section Mystique " .. yellow .. "36,3" .. white .. ").",
    Note = red ..
        "(Bijoutier : Orfèvre UNIQUEMENT)" ..
        white ..
        " Préquête de Mayva Togview (Forgefer - Hall des Explorateurs " ..
        yellow ..
        "60,24" ..
        white .. ").\nDustivan Blackcowl " .. yellow .. "[4]" .. white .. " laisse le collier de citrine ternie",
    Prequest = "Maîtriser l'orfèvrerie",
    Rewards = {
        Text = "Récompense :",
        { id = 70134 }, --Plans: Alluring Citrine Choker Pattern
    }
}
kQuestInstanceData.GilneasCity.Alliance[9] = {
    Title = "Sang de Vorgendor",
    Id = 41378,
    Level = 60,
    Attain = 60,
    Aim =
    "Rassemblez du sang de worgen pour Fandral Staghelm. Il nécessite des échantillons de sang de Karazhan, de la ville de Gilneas et du Donjon d’Ombrecroc.",
    Location = "Archidruide Fandral Staghelm (Darnassus - Enclave de Cénarius " .. yellow .. "35,9" .. white .. ").",
    Note = "[Sang de Darkpelt] obtenu sur les Worgens." ..
        white ..
        "\n[La Faux de la Déesse] préquête commence avec La Faux d’Elune tombée de Seigneur Blackwood II " ..
        yellow .. "(Salles Inférieures de Karazhan [5]).",
    Prequest = "Faux de la Déesse",
    Folgequest = "Sang de Loup",
}
kQuestInstanceData.GilneasCity.Alliance[10] = {
    Title = "Pricolich de Gilneas",
    Id = 41385,
    Level = 60,
    Attain = 60,
    Aim = "Rendez-vous à la ville de Gilneas et recherchez le deuxième Pricolich.",
    Location = "Archidruide Dreamwind (Hyjal - Nordanaar " .. yellow .. "85, 30" .. white .. ")", --61512",
    Note = "[Journal de Celia] placé près " ..
        yellow ..
        "[7]" ..
        white ..
        ".\n[La Faux de la Déesse] préquête commence avec La Faux d'Elune larguée par Seigneur Blackwood II " ..
        yellow .. "(Salles Inférieures de Karazhan [5]).",
    Prequest = "Pricolich Gnarlmoon",
    Folgequest = "Pricolich Lycan",
}
kQuestInstanceData.GilneasCity.Horde[1] = kQuestInstanceData.GilneasCity.Alliance[1]
kQuestInstanceData.GilneasCity.Horde[2] = {
    Title = "Affaires d'Ebonmere",
    Id = 40979,
    Level = 45,
    Attain = 35,
    Aim = "Tuez Dustivan Blackcowl " ..
        yellow .. "[4]" .. white .. " n et récupérez l'Acte d'Ebonmere pour Joshua Ebonmere à la ferme Ebonmere à Gilneas",
    Location = "Joshua Ebonmere (Gilneas - Ferme Ebonmere " ..
        yellow ..
        "[49.5,31.1]" ..
        white ..
        "). En entrant dans les portes de Gilneas, suivez la montagne sur votre gauche (est), dans le champ avec des moulins à vent, vous trouverez Joshua Ebonmere.",
    Note = "Préquête 'Infestation de chauves-souris d'Ebonmere' et 'Infestation de Worgen d'Ebonmere'.\nDustivan Blackcowl " ..
        yellow .. "[4]" .. white .. " laisse l'Acte d'Ebonmere",
    Prequest = "Infestation de chauves-souris d'Ebonmere -> Infestation de Worgen d'Ebonmere",
    Rewards = {
        Text = "Récompense : Choisissez-en une",
        { id = 61627 }, --Ebonmere Reaver One-Hand, Axe
        { id = 61628 }, --Clutch of Joshua Waist, Cloth
        { id = 61629 }, --Farmer's Musket Gun
        { id = 61630 }, --Ebonmere Vambracers Wrist, Plate
    }
}
kQuestInstanceData.GilneasCity.Horde[3] = {
    Title = "Un vol royal",
    Id = 41113,
    Level = 45,
    Attain = 40,
    Aim =
    " Volez le tableau dans la bibliothèque de la ville de Gilnéas et retournez voir Luke Agamand au Camp de Blackthorn à Gilnéas.",
    Location = "Luke Agamand (Gilnéas - Camp de Blackthorn " ..
        yellow .. "[14.1,33.7]" .. white .. ", camp au coin nord-ouest de la rive.)",
    Note = "Le portrait de Mia Greymane dans le bâtiment " ..
        yellow .. "[b]" .. white .. ", allez à gauche, sur le mur (coin nord-ouest).",
}
kQuestInstanceData.GilneasCity.Horde[4] = {
    Title = "Le Mal m'a obligé à agir",
    Id = 40881,
    Level = 46,
    Attain = 35,
    Aim =
    "Trouvez 'Sur les pouvoirs du sang' dans la ville de Gilnéas, puis retournez voir Orvan Œil-Sombre aux Ruines de Greyshire à Gilnéas.",
    Location = "Orvan Œil-Sombre (Gilnéas - ruines de Greyshire " .. yellow .. "[31.3,47.0]" .. white .. ")",
    Note = red ..
        "La suite de quêtes commence avec Traqueur de la Mort Alynna (Gilnéas - Église de Stillward " ..
        yellow ..
        "[57.3,39.6]" ..
        white ..
        ", à l'intérieur) avec la quête 'Mort Jusqu'à l'Obscurité'.\nLe livre 'Sur les pouvoirs du sang' est sur la table derrière Régente-Dame Celia Harlow et Régent-Seigneur Mortimer Harlow, à côté du coffre de la famille Harlow." ..
        yellow .. "[7]" .. white .. "Vous recevrez la récompense en finissant la quête suivante.",
    Prequest = "Mort Jusqu'à l'Obscurité -> Tout ce dont nous avons besoin est du sang -> Derniers des morts vivants -> Nous le prenons des vivants",
    Folgequest = "Sang pour sang",
    Rewards = {
        Text = "Récompense :",
        { id = 61422 }, --Pure Bloodvial Pendant Neck
    }
}
kQuestInstanceData.GilneasCity.Horde[5] = {
    Title = "Genn Greymane doit mourir !",
    Id = 40849,
    Level = 49,
    Attain = 40,
    Aim = "Entrez dans la ville de Gilnéas et tuez Genn Greymane " ..
        yellow .. "[8]" .. white .. ", puis apportez sa tête à Blackthorn au Camp de Blackthorn à Gilnéas.",
    Location = "Blackthorn (Gilnéas - Camp de Blackthorn " ..
        yellow .. "[14.1,33.7]" .. white .. ", camp au coin nord-ouest de la rive.)",
    Note =
    "2 suites de quêtes doivent être terminées pour commencer cette quête 'Compte rendu à Luke Agamand' et 'Compte rendu à Livia Bras-Fort' au Camp de Blackthorn.\n",
    Prequest =
    "'Compte rendu à Luke Agamand' -> Casse dans la mine de Dryrock -> Compte rendu à Livia Bras-Fort -> Rencontre avec l'infiltrateur -> Moment de qualité avec Blackthorn",
    Rewards = {
        Text = "Récompense : Choisissez-en une",
        { id = 61353 }, --Blackthorn Gauntlets Hands, Leather
        { id = 61354 }, --Banshee's Tear Ring
        { id = 61355 }, --Dark Footpad Belt Waist, Mail
    }
}
kQuestInstanceData.GilneasCity.Horde[6] = {
    Title = "La Pierre Greymane",
    Id = 40996,
    Level = 47,
    Attain = 38,
    Aim = "Récupérez l'Éclat de Minuit pour l'Évêque Noir Mordren à l'Église de Stillward.",
    Location = "Évêque Noir Mordren (Gilnéas - Église de Stillward " .. yellow .. "57.7,39.6" .. white .. ")",
    Note =
        "La suite de quêtes commence avec la quête 'Par la Grande Magie' auprès de l'Évêque Noir Mordren.\nL'Éclat de Minuit est derrière le dernier boss Genn Greymane " ..
        yellow .. "[8]" .. white .. "\nVous recevrez la récompense en finissant la quête suivante.",
    Prequest = "Par la Grande Magie -> Le Sceptre de Ravenwood -> Les Pouvoirs Au-Delà " ..
        yellow .. "[Les Hautes-terres des Razorfen]" .. white .. ".", -- 40993, 40994, 40995",
    Folgequest = "Le Don de l'Évêque Noir",
    Rewards = {
        Text = "Récompense : Choisissez-en une",
        { id = 61660 }, --Garalon's Might Two-Hand, Sword
        { id = 61661 }, --Varimathras' Cunning Staff
        { id = 61662 }, --Stillward Amulet Neck
    }
}
kQuestInstanceData.GilneasCity.Horde[7] = {
    Title = "Connaissance Étrangère",
    Id = 41289,
    Level = 44,
    Attain = 34,
    Aim = "Cherchez un livre approprié dans la ville de Gilnéas et apportez-le à Jarkal Mossmeld à Kargath dans les Terres ingrates.",
    Location = "Jarkal Mossmeld (Terres Ingrates - Kargath " .. yellow .. "2,46" .. white .. ").",
    Note = red ..
        "(Orfèvre : uniquement bijoutier)" ..
        white ..
        " Pré-quête de Gulmire Fartower (Fossoyeuse - Le Quartier des Voleurs " ..
        yellow .. "77,76" .. white .. ").\n'Bijoux gilnéens : un Compendium' (où ?) contient l'objet.", --TODO: where?
    Prequest = "Maîtriser l'orfèvrerie",
    Rewards = {
        Text = "Récompense :",
        { id = 70134 }, --Plans: Alluring Citrine Choker Pattern
    }
}
kQuestInstanceData.GilneasCity.Horde[8] = {
    Title = "Le Loup, la Sorcière et la Faux",
    Id = 41381,
    Level = 60,
    Attain = 60,
    Aim =
    "Rassemblez le sang de worgen pour Magatha Grimtotem. Elle requiert des échantillons de sang de Karazhan, de la ville de Gilnéas et du Donjon d'Ombrecroc.",
    Location = "Magatha Grimtotem (Hauteur de Tonnerre - L'Âge des Anciens " .. yellow .. "70,31" .. white .. ").",
    Note = "[Sang de Darkpelt] obtenu sur les Worgens." ..
        white ..
        "\n[La Faux de la Déesse] préquête commence avec La Faux d’Elune tombée de Seigneur Blackwood II " ..
        yellow .. "(Salles Inférieures de Karazhan [5]).",
    Prequest = "Faux de la Déesse",
    Folgequest = "Sang de Loup",
}
kQuestInstanceData.GilneasCity.Horde[9] = {
    Title = "Pricolich de Gilneas",
    Id = 41385,
    Level = 60,
    Attain = 60,
    Aim = "Rendez-vous à la ville de Gilneas et recherchez le deuxième Pricolich.",
    Location = "Archidruide Dreamwind (Hyjal - Nordanaar " .. yellow .. "85, 30" .. white .. ")", --61512",
    Note = "[Journal de Celia] placé près " ..
        yellow ..
        "[7]" ..
        white ..
        ".\n[La Faux de la Déesse] préquête commence avec La Faux d'Elune larguée par Seigneur Blackwood II " ..
        yellow .. "(Salles Inférieures de Karazhan [5]).",
    Prequest = "Pricolich Gnarlmoon",
    Folgequest = "Pricolich Lycan",
}

--------------- Lower Karazhan Halls ---------------
kQuestInstanceData.LowerKarazhan = {
    Story =
    "Les Salles Inférieures de Karazhan sont un raid en instance situé dans le Passage de la Mort. Karazhan, autrefois la redoutable forteresse de l'ancien Gardien de Tirisfal, vibre maintenant d'énergie magique perchée au sommet d'une puissante ligne de ley. Ses couloirs oubliés depuis longtemps, couverts de poussière, sont devenus un refuge pour diverses créatures, bien qu'il semble que tous ses habitants ne soient pas partis volontairement. Dans les profondeurs des salles inférieures, le fidèle château de Medivh, Moroes, reste un gardien vigilant. Si vous parvenez à l'impressionner, il pourrait vous accorder l'accès aux étages supérieurs.",
    Caption = "Salles inférieures de Karazhan",
    Alliance = {},
    Horde = {}
}
kQuestInstanceData.LowerKarazhan.Alliance[1] = {
    Title = "Hébergements appropriés",
    Id = 41083,
    Level = 60,
    Attain = 55,
    Aim = "Trouver un oreiller confortable pour le Conseiller Kyleson à Karazhan.",
    Location = "Conseiller Kyleson (" .. yellow .. "[Karazhan - c]" .. white .. ")",
    Note = "Vous pouvez trouver l'Oreiller Confortable à " .. yellow .. "(b)" .. white .. " dans les caisses.",
    Folgequest = "Un verre pour dormir",
}
kQuestInstanceData.LowerKarazhan.Alliance[2] = {
    Title = "Un verre pour dormir",
    Id = 41084,
    Level = 60,
    Attain = 55,
    Aim = "Parlez avec quelqu'un qui pourrait savoir comment obtenir du vin pour le Conseiller Kyleson.",
    Location = "Conseiller Kyleson (" .. yellow .. "[Karazhan - c]" .. white .. ")",
    Note = "Remettez la quête au Cuisinier près de " .. yellow .. "[Karazhan - e]" .. white .. ".",
    Prequest = "Hébergements appropriés",
    Folgequest = "Vin Spectral",
}
kQuestInstanceData.LowerKarazhan.Alliance[3] = {
    Title = "Vin Spectral",
    Id = 41085,
    Level = 60,
    Attain = 55,
    Aim = "Rassemblez 3 Essences de Mort-Vivant, 5 Flacons de Porto et un Champignon Fantôme pour le Cuisinier à Karazhan.",
    Location = "Le Cuisinier près de (" .. yellow .. "[Salles Inférieures de Karazhan- e]" .. white .. ")",
    Note = "Les Flacons de Porto sont vendus par les marchands d'alcool. Tous les objets peuvent être achetés à l'Hôtel des Ventes.",
    Prequest = "Un verre pour dormir",
    Folgequest = "Vin pour Kyleson",
}
kQuestInstanceData.LowerKarazhan.Alliance[4] = {
    Title = "Vin pour Kyleson",
    Id = 41086,
    Level = 60,
    Attain = 55,
    Location = "Le Cuisinier près de (" .. yellow .. "[Salles Inférieures de Karazhan- e]" .. white .. ")",
    Note = "Remettez le Vin Spectral au Conseiller Kyleson " .. yellow .. "[Karazhan - c]" .. white .. " à Karazhan.",
    Prequest = "Vin Spectral",
}
kQuestInstanceData.LowerKarazhan.Alliance[5] = {
    Title = "La Clé de Karazhan I",
    Id = 40817,
    Level = 60,
    Attain = 58,
    Aim = "Écoutez l'histoire de Seigneur Ebonlocke.",
    Location = "Seigneur Ebonlocke (" .. yellow .. "[Karazhan - d]" .. white .. ")",
    Folgequest = "La Clé de Karazhan II",
}
kQuestInstanceData.LowerKarazhan.Alliance[6] = {
    Title = "La Clé de Karazhan II",
    Id = 40818,
    Level = 60,
    Attain = 58,
    Location = "Seigneur Ebonlocke (" .. yellow .. "[Karazhan - d]" .. white .. ")",
    Note = "Tuez Moroes " ..
        yellow ..
        "[6]" ..
        white ..
        " et récupérez la Clé des Salles Supérieures. Moroes réside dans les Salles Inférieures de Karazhan. Ramenez la clé à Seigneur Ebonlocke.",
    Prequest = "La Clé de Karazhan I",
    Folgequest = "La Clé de Karazhan III",
}
kQuestInstanceData.LowerKarazhan.Alliance[7] = {
    Title = "La Clé de Karazhan III",
    Id = 40819,
    Level = 60,
    Attain = 58,
    Aim =
    "Trouvez quelqu'un du Kirin Tor qui pourrait savoir quelque chose sur Vandol. Dalaran pourrait être un bon endroit pour commencer vos recherches.",
    Location = "Le Cuisinier près de (" .. yellow .. "[Salles Inférieures de Karazhan- e]" .. white .. ")",
    Note = "Remettez la quête à l'Archimage Ansirem Runeweaver <Kirin Tor> (Montagnes d'Alterac - Dalaran " ..
        yellow .. "[18.9,78.5]" .. white .. ")",
    Prequest = "La Clé de Karazhan II",
    Folgequest = "La Clé de Karazhan IV",
}
kQuestInstanceData.LowerKarazhan.Alliance[8] = {
    Title = "Notes de Cuisine Griffonnées",
    Id = 40998,
    Level = 60,
    Attain = 55,
    Aim = "Trouvez quelqu'un qui pourrait savoir quelque chose sur les Notes de Cuisine Griffonnées.",
    Location = "Notes de Cuisine Griffonnées",
    Note = "Remettez la quête au Duc Rothlen " ..
        yellow ..
        "[Karazhan - f]" .. white .. " sur le balcon à côté de Griffechef Hurlemort " .. yellow .. "[4]" .. white .. ".",
    Folgequest = "Objets perdus",
}
kQuestInstanceData.LowerKarazhan.Alliance[9] = {
    Title = "Objets perdus",
    Id = 40999,
    Level = 60,
    Attain = 55,
    Aim = "Récupérez le Bracelet Doré Gravé pour le Duc Rothlen à Karazhan.",
    Location = "Duc Rothlen " .. yellow .. "[Karazhan - f]" .. white .. ".",
    Note = "Vous pouvez trouver le 'Bracelet Doré Gravé' dans le coffre à " .. yellow .. "[Karazhan - a]" .. white .. ".",
    Prequest = "Notes de Cuisine Griffonnées",
    Folgequest = "Broche familiale Rothlen",
}
kQuestInstanceData.LowerKarazhan.Alliance[10] = {
    Title = "Broche familiale Rothlen",
    Id = 41000,
    Level = 60,
    Attain = 55,
    Aim =
    "Trouvez quelqu'un du Kirin Tor qui pourrait savoir quelque chose sur Vandol. Dalaran pourrait être un bon endroit pour commencer vos recherches.",
    Location = "Duc Rothlen (Karazhan " .. yellow .. "[Karazhan - f]" .. white .. ")",
    Note = "Broche de la Famille Rothlen à côté de " ..
        yellow .. "[Stratholme]" .. white .. " le boss L’Inflexible " .. yellow .. "[4]" .. white .. " dans le coffre.",
    Prequest = "Objets perdus",
    Folgequest = "La Recette Secrète",
}
kQuestInstanceData.LowerKarazhan.Alliance[11] = {
    Title = "La Recette Secrète",
    Id = 41001,
    Level = 60,
    Attain = 55,
    Location = "Duc Rothlen (Karazhan " .. yellow .. "[Karazhan - f]" .. white .. ")",
    Note = "Parlez avec 'Le Cuisinier' " .. yellow .. "[près de e]" .. white .. " dans les Salles Inférieures de Karazhan.",
    Prequest = "Broche familiale Rothlen",
    Folgequest = "Le Portier de Karazhan",
}
kQuestInstanceData.LowerKarazhan.Alliance[12] = {
    Title = "Le Portier de Karazhan",
    Id = 41002,
    Level = 60,
    Attain = 55,
    Aim = "Parlez avec le Portier Montigue à Karazhan",
    Location = "Le Cuisinier près de (" .. yellow .. "[Salles Inférieures de Karazhan- e]" .. white .. ")",
    Note = "Portier Montigue" .. blue .. " " .. white .. "au début du donjon devant les escaliers.",
    Prequest = "La Recette Secrète",
    Folgequest = "Charge de Karazhan",
}
kQuestInstanceData.LowerKarazhan.Alliance[13] = {
    Title = "Charge de Karazhan",
    Id = 41003,
    Level = 60,
    Attain = 55,
    Aim = "Apportez 10 Essences de Mort-Vivant, 10 Essences Vivantes et 25 Or au Portier Montigue à Karazhan.",
    Location = "Portier Montigue" .. blue .. " " .. white .. "au début du donjon devant les escaliers.",
    Note = "Tous peuvent être achetés à l’Hôtel des Ventes. Essence vivante 10-15 s chacun, mort-vivant - 1-3 g chacun.",
    Prequest = "Le Portier de Karazhan",
    Folgequest = "Le Poisson au Chocolat",
}
kQuestInstanceData.LowerKarazhan.Alliance[14] = {
    Title = "Le Poisson au Chocolat",
    Id = 41004,
    Level = 60,
    Attain = 55,
    Location = "Portier Montigue" .. blue .. " " .. white .. "au début du donjon devant les escaliers.",
    Note = "Apportez la Charge de Karazhan au Cuisinier près de" .. yellow .. "[e]" .. white .. " dans les Salles Inférieures de Karazhan.",
    Prequest = "Charge de Karazhan",
    Rewards = {
        Text = "Récompense :",
        { id = 61666 }, --Recipe: Le Fishe Au Chocolat Pattern
        { id = 84040 }, --Le Fishe Au Chocolat Pattern
    }
}
kQuestInstanceData.LowerKarazhan.Alliance[15] = {
    Title = "Faux de la Déesse",
    Id = 41062,
    Level = 60,
    Attain = 60,
    Aim = "Tuez Griffechef Hurlemort " ..
        yellow .. "[4]" .. white .. " et rapportez à Seigneur Ebonlocke " .. yellow .. "[Karazhan - d]" .. white .. ".",
    Location = "La Faux d’Elune " .. yellow .. "[5]" .. white .. ".",
    Note = red ..
        "Mage, Prêtre, Démoniste, Druide seulement" ..
        white ..
        ":\nLa suite de quêtes commence avec l'objet légendaire 'La Faux d’Elune' qui tombe de Seigneur Blackwald II " ..
        yellow .. "[5]" .. white .. " (faible chance).\nSuite de quêtes pour un bijou légendaire.",
    Folgequest = "Faux de la Déesse",
}
kQuestInstanceData.LowerKarazhan.Alliance[16] = {
    Title = "Contribution à l’Église",
    Id = 41078,
    Level = 60,
    Attain = 55,
    Aim =
    "Rassemblez 15 Essences Arcaniques, 20 Poussières d’Illusion et 10 Grandes Essences Éternelles pour l’Héirophante Nerseus à l’église en dehors de Karazhan.",
    Location = "Héirophante Nerseus (Défilé de Deuillevent, devant l’église à côté de Karazhan " ..
        yellow .. "[40.3,77.2]" .. white .. ").",
    Note =
    "15x Essence Arcanique - butin aléatoire de monstres communs;\n20x Poussière d'Illusion - pour Enchanteurs ou à l'Hôtel des Ventes;\n10x Grande Essence Éternelle - pour Enchanteurs ou à l'Hôtel des Ventes;\nAprès avoir terminé cette quête, vous pourrez obtenir une quête pour des enchantements de tête/jambes. Pour chacun d'eux, vous aurez besoin de :\n 1x Énergie Ley Surchargée - objet rare aléatoire provenant des monstres/boss à Karazhan;\n6x Essence Arcanique - butin aléatoire de monstres communs.",
    Folgequest =
    "Invocation de Fracturation, Invocation de Grande Protection, Invocation de l'Esprit Expansif, Invocation de Grande Fortitude Arcane",
    Rewards = {
        Text = "Récompense : Choisissez-en une",
        { id = 92005 }, --Invocation of Shattering Enchant
        { id = 92006 }, --Invocation of Greater Protection Enchant
        { id = 92007 }, --Invocation of Expansive Mind Enchant
        { id = 92008 }, --Invocation of Greater Arcane Fortitude Enchant
    }
}
kQuestInstanceData.LowerKarazhan.Alliance[17] = {
    Title = "Bougie Comiquement Grande",
    Id = 41344,
    Level = 61,
    Attain = 60,
    Aim = "Récupérez la Bougie Comiquement Grande de Grizikil et retournez-la à Big Whiskers dans la partie supérieure de Karazhan.",
    Location = "Portier Montigue" .. blue .. " " .. white .. "au début du donjon devant les escaliers.",
    Note = red ..
        "Mage seulement" ..
        white ..
        ": Grizikil " ..
        yellow ..
        "[3]" ..
        white ..
        " lâche 'Bougie Comiquement Grande'.\nLa ligne de quête commence avec Big Whiskers à " ..
        yellow .. "[Tour de Karazhan]" .. white .. ".",
    Prequest = "Je Ne Suis Pas un Rat",
    Rewards = {
        Text = "Récompense :",
        { id = 92025 }, --Tome of Polymorph: Rodent Spell
    }
}
kQuestInstanceData.LowerKarazhan.Alliance[18] = {
    Title = "Sang de Vorgendor",
    Id = 41378,
    Level = 60,
    Attain = 60,
    Aim =
    "Rassemblez du sang de worgen pour Fandral Staghelm. Il nécessite des échantillons de sang de Karazhan, de la ville de Gilneas et du Donjon d’Ombrecroc.",
    Location = "Archidruide Fandral Staghelm (Darnassus - Enclave de Cénarius " .. yellow .. "35,9" .. white .. ").",
    Note = "[Sang de Shadowbane] tombe des Worgens." ..
        white ..
        "\n[La Faux de la Déesse] préquête commence avec La Faux d’Elune tombée de Seigneur Blackwood II " ..
        yellow .. "(Salles Inférieures de Karazhan [5]).",
    Prequest = "Faux de la Déesse",
    Folgequest = "Sang de Loup",
}
for i = 1, 17 do
    if i ~= 7 then
        kQuestInstanceData.LowerKarazhan.Horde[i] = kQuestInstanceData.LowerKarazhan.Alliance[i]
    end
end
-- fix for horde quests
kQuestInstanceData.LowerKarazhan.Horde[7] = createInheritedQuest(
    kQuestInstanceData.LowerKarazhan.Alliance[7],
    {
        Aim =
        "Trouvez quelqu'un du Kirin Tor qui pourrait savoir quelque chose sur Vandol. La Fossoye pourrait être un bon endroit pour commencer vos recherches.",
        Note = "Remettez la quête à Bethor Iceshard (Fossoye - Le Quartier Magique" ..
            yellow .. "[84.1,17.5]" .. white .. ", zone des entraîneurs de mages.)"
    }
)
kQuestInstanceData.LowerKarazhan.Horde[18] = createInheritedQuest(
    kQuestInstanceData.LowerKarazhan.Alliance[18],
    {
        Title = "Le Loup, la Sorcière et la Faux",
        Id = 41381,
        Aim =
        "Rassemblez le sang de worgen pour Magatha Grimtotem. Elle requiert des échantillons de sang de Karazhan, de la ville de Gilnéas et du Donjon d'Ombrecroc.",
        Location = "Magatha Grimtotem (Hauteur de Tonnerre - L'Âge des Anciens " .. yellow .. "70,31" .. white .. ")."
    }
)

--------------- Emerald Sanctum ---------------
kQuestInstanceData.EmeraldSanctum = {
    Story =
    "Le Sanctum Émeraude est un raid en instance situé à Hyjal. Un brouillard de corruption est descendu sur le Rêve Émeraude, pervertissant les intentions et la moralité des plus nobles et purs. Le Réveillé corrompu se prépare à envoyer un appel prématuré à l’éveil ; s’il n’est pas arrêté, ses semblables se réveilleront et se lanceront dans une frénésie à travers Azeroth.",
    Caption = "Sanctuaire d'émeraude",
    Alliance = {},
    Horde = {}
}
kQuestInstanceData.EmeraldSanctum.Alliance[1] = {
    Title = "Essence de Rêve Fumante",
    Id = 40905,
    Level = 60,
    Attain = 55,
    Aim = "Apportez l'Essence de Rêve Fumante à l'Archidruide Dreamwind à Nordanaar à Hyjal.",
    Location = "Essence de Rêve Fumante [2]",
    Note = red ..
        "Druide uniquement" ..
        white ..
        ": L'Archidruide Dreamwind se trouve à (Hyjal - Nordanaar " ..
        yellow ..
        "85,30" ..
        white ..
        "). Une seule personne dans le raid peut récupérer cet objet et la quête ne peut être réalisée qu’une seule fois.\nLes récompenses listées sont pour la suite de la quête.",
    Folgequest = "Essence de Rêve Purifiée",
    Rewards = {
        Text = "Récompense :",
        { id = 61445 }, --Purified Emerald Essence Pattern
    }
}
kQuestInstanceData.EmeraldSanctum.Alliance[2] = {
    Title = "Tête de Solnius",
    Id = 40963,
    Level = 60,
    Attain = 58,
    Aim = "Apportez la Tête de Solnius à Ralathius à Nordanaar à Hyjal.",
    Location = "Tête de Solnius [2]",
    Note = "Ralathius se trouve à (Hyjal - Nordanaar " ..
        yellow ..
        "85,30" .. white .. "). Une seule personne dans le raid peut récupérer cet objet et la quête ne peut être réalisée qu’une seule fois.",
    Rewards = {
        Text = "Récompense : Choisissez-en une",
        { id = 61195 }, --Ring of Nordrassil Ring
        { id = 61194 }, --The Heart of Dreams Neck
        { id = 61193 }, --Verdant Eye Necklace Trinket
    }
}
kQuestInstanceData.EmeraldSanctum.Alliance[3] = {
    Title = "La Griffe d'Erennius",
    Id = 41038,
    Level = 60,
    Attain = 55,
    Aim = "Apportez la Griffe d'Erennius à quelqu'un qui pourrait en avoir besoin.",
    Location = "Griffe d'Erennius [1]",
    Note = "Ralathius se trouve à (Hyjal - Nordanaar " ..
        yellow ..
        "85,30" .. white .. "). Une seule personne dans le raid peut récupérer cet objet et la quête ne peut être réalisée qu’une seule fois.",
    Rewards = {
        Text = "Récompense : Choisissez-en une",
        { id = 61650 }, --Jadestone Skewer Polearm
        { id = 61651 }, --Jadestone Mallet Main Hand, Mace
        { id = 61740 }, --Claw of Senthos Main Hand, Fist Weapon
    }
}
kQuestInstanceData.EmeraldSanctum.Alliance[4] = {
    Title = "L'Appel de la Faille",
    Id = 42005,
    Level = 60,
    Attain = 60,
    Aim =
    "Tuez Solnius et réunissez Thil’phoral avec l’éclat qu’il possède à la Vigne d'Aln à l’intérieur du Sanctum Émeraude.",
    Location = "Autel des Profondeurs (Azshara " .. yellow .. "[89, 56]" .. white .. ").",
    Note = red ..
        "Uniquement pour les Démonistes !" ..
        white ..
        "La demande commence avec les chutes de « Masse de tentacules tordus » de (Repaire des Grumegueules " ..
        yellow .. "[10]" .. white .. "). « Solnius » est à " .. yellow .. "[2]" .. white .. ".",
    Prequest = "Yeux Tordus -> La Lame d’Argent -> Trempée de Puissance",
    Rewards = {
        Text = "Récompense :",
        { id = 33332 }, --Thil'phoral, the Omen of Aln
    }
}
for i = 1, 4 do
    kQuestInstanceData.EmeraldSanctum.Horde[i] = kQuestInstanceData.EmeraldSanctum.Alliance[i]
end

--------------- Tower of Karazhan ---------------
kQuestInstanceData.TowerofKarazhan = {
    Story =
    "La Tour de Karazhan est un raid d’instance situé dans le col de Deadwind. Karazhan, autrefois la forteresse imposante de l’ancien Gardien de Tirisfal, bourdonne désormais d’énergie magique alors qu’il se perche au sommet d’une puissante ligne ley. Ses couloirs longtemps oubliés, couverts de poussière, sont devenus un refuge pour diverses créatures, bien qu’il semble que tous ses habitants ne soient pas partis volontairement.",
    Caption = "Tour de Karazhan",
    Alliance = {},
    Horde = {}
}
kQuestInstanceData.TowerofKarazhan.Alliance[1] = {
    Title = "Le Bâton du Sceptre de Medivh",
    Id = 41369,
    Level = 60,
    Attain = 60,
    Aim =
    "Pour restaurer le Bâton du Sceptre de Medivh, Anelace la Clairvoyante au complot de Morgan au col de Deadwind a besoin d’une grande quantité d’énergie arcanique.",
    Location = "Anelace la Clairvoyante (Deadwind Pass - L’intrigue de Morgan " .. yellow .. "41.2,79.2" .. white .. ")",
    Note = "Tige d’obsidienne " ..
        yellow ..
        "Salles du Karazhan inférieur [e]." ..
        white ..
        " Chute de résidus cosmiques de " ..
        yellow ..
        "[3]." ..
        white ..
        "\nLa demande de la Ligue de Xanthar commence au Hanvar le Juste (Col de Vent Mort - Le complot de Morgan " ..
        yellow ..
        "40.9, 79.3" ..
        white .. "), Vin pour Kyleson commence au Cook " .. yellow .. "(Salles inférieures de Karazhan [e])",
    Prequest = "Vin pour Kyleson, La Liaison de Xanthar",
    Folgequest = "Le vestige de Tirisfal",
    Rewards = {
        Text = "Récompense :",
        { id = 41413 }, --Scepter Rod of Medivh Quest Item
    }
}
kQuestInstanceData.TowerofKarazhan.Alliance[2] = {
    Title = "Le vestige de Tirisfal",
    Id = 41370,
    Level = 60,
    Attain = 60,
    Aim =
    "Un produit de Medivh est nécessaire pour imprégner le Sceptre de Medivh de. Apportez-le à Anelace la Clairvoyante au complot de Morgan, près de Karazhan.",
    Location = "Anelace la Clairvoyante (Deadwind Pass - L’intrigue de Morgan " .. yellow .. "41.2,79.2" .. white .. ")",
    Note = "Abandon de " ..
        yellow ..
        "Écho de Médivh [4]." ..
        white ..
        "\nLe Journal de Khadgar [ ?] commence cette chaîne de quêtes.\nRécompense de la dernière quête de la chaîne de quêtes.\nSanv K’la (Marais des Douleurs " ..
        yellow .. "25, 30" .. white .. ") lance la chaîne de quêtes Charme Sanv.",
    Prequest = "Restauration de la pochette de Thanlar - >",
    Folgequest = "Le Charme Sanv -> Une faveur demandée -> Le Sceptre D’Un Autre Monde de Medivh -> Un Chemin Ouvert",
    Rewards = {
        Text = "Récompense :",
        { id = 41415, desc = "Open Portal" }, --The Scepter of Medivh Quest Item
    }
}
kQuestInstanceData.TowerofKarazhan.Alliance[3] = {
    Title = "Je Ne Suis Pas un Rat",
    Id = 41343,
    Level = 61,
    Attain = 60,
    Aim = "Parlez au portier Montigue dans les salles du Karazhan inférieur.",
    Location = "Grandes Moustaches (Tour de Karazhan " .. yellow .. "50, 50" .. white .. ")",
    Note = red ..
        "Mage seulement" ..
        white .. ": Portier Montigue aux Salles inférieures de Karazhan au début du donjon devant les escaliers.",
    Folgequest = "Bougie Comiquement Grande",
}
kQuestInstanceData.TowerofKarazhan.Alliance[4] = {
    Title = "La Majesté d'un Chef",
    Id = 41373,
    Level = 60,
    Attain = 60,
    Aim = "Trouvez le Cuisinier dans les salles du Karazhan inférieur.",
    Location = "Recettes de Kezan (Tour de Karazhan " .. yellow .. "près [1]" .. white .. ")",
    Note = "Le Cuisinier près de (" ..
        yellow .. "[Salles du Karazhan inférieur - e]" .. white .. ".\nUne quête pour obtenir une recette de cuisine.",
    Folgequest = "Aucun Honneur Parmi les Chefs",
}
kQuestInstanceData.TowerofKarazhan.Alliance[5] = {
    Title = "Le froid est la nuit",
    Id = 41353,
    Level = 62,
    Attain = 60,
    Aim = "Enquêtez sur les mystères de l’Améthyste enchantée.",
    Location = "Améthyste enchantée (butin de la Tour de Karazhan " .. yellow .. "[2] " .. white .. "boss)",
    Note = "La suite de la ligne de quête continue à la Voûte de Hurlevent en tant que " .. yellow .. "quête [L'ennemi tisse sa toile]." .. white .. " Embrassé par la Lune",
    Folgequest = "Voyagez à Arenvald et cherchez le Conservateur Lydros.",
}
kQuestInstanceData.TowerofKarazhan.Alliance[6] = {
    Title = "Une étude des arbres magiques",
    Id = 41375,
    Level = 61,
    Attain = 60,
    Aim = "des Anciens et des Treants Tour de Karazhan",
    Location = "(près de [] " .. yellow .. ": Conservateur Lydros Arenvald - Ouest ou Nord " .. white .. ")",
    Note = red ..
        "Druide uniquement" ..
        white ..
        "(\nLigne de quête pour [Glyphe du Treant Arcane] à Arenvald Est. " ..
        yellow .. "[1] Bibliothèque" .. white .. "Récupérez un exemplaire de 'Vorgendor : Mythes de la Dimension du Sang' à la Karazhan Haute.)",
    Folgequest = "Enveloppant le Bois Distordu",
}
kQuestInstanceData.TowerofKarazhan.Alliance[7] = {
    Title = "Faux de la Déesse",
    Id = 41087,
    Level = 60,
    Attain = 60,
    Aim = "Vorgendor : Mythes de la Dimension du Sang (près de l'entrée) contient l'objet de quête.",
    Location = "Archidruide Dreamwind (Hyjal - Nordanaar " .. yellow .. "85, 30" .. white .. ")",
    Note = "[La Faux de la Déesse] commence la pré-quête avec le butin de la Faux d'Elune sur Seigneur Blackwood II\n" ..
        white ..
        "Tuez le Gardien Gnarlmoon. Il se trouve dans les chambres supérieures de Karazhan. " ..
        yellow .. "(Salles Inférieures de Karazhan [5]).",
    Prequest = "Faux de la Déesse",
    Folgequest = "Faux de la Déesse",
}
kQuestInstanceData.TowerofKarazhan.Alliance[8] = {
    Title = "Pricolich Gnarlmoon",
    Id = 41384,
    Level = 60,
    Attain = 60,
    Aim = "Vous devez tuer",
    Location = "Archidruide Dreamwind (Hyjal - Nordanaar " .. yellow .. "85, 30" .. white .. ")",
    Note = "le Gardien Gnarlmoon [1]. " ..
        yellow ..
        "La Faux de la Déesse -> Sagesse d'Ur\n" ..
        white ..
        "Tuez le Gardien Gnarlmoon. Il se trouve dans les chambres supérieures de Karazhan. " ..
        yellow .. "(Salles Inférieures de Karazhan [5]).",
    Prequest = "Apportez 6 éclats de pierre de rêve éternelle, 20 étoffes lunaires et l'âme d'un seigneur de l'effroi à l'Archidruide VentdeRêve.",
    Folgequest = "Pricolich de Gilneas",
}
kQuestInstanceData.TowerofKarazhan.Alliance[9] = {
    Title = "Faux de la Déesse",
    Id = 41394,
    Level = 60,
    Attain = 60,
    Aim = "[L'âme d'un seigneur de l'effroi] tombe de",
    Location = "Archidruide Dreamwind (Hyjal - Nordanaar " .. yellow .. "85, 30" .. white .. ")",
    Note = "Méphistroth [8]. " ..
        yellow ..
        "(Halls inférieures de Karazhan [5]).\n" ..
        white ..
        "Tuez le Gardien Gnarlmoon. Il se trouve dans les chambres supérieures de Karazhan. " ..
        yellow ..
        "Étoffe lunaire de couture, éclat de pierre de rêve éternelle de l'enchantement.\n" .. white .. "La Faux de la Déesse -> Pricolich Lycan",
    Prequest = "Le Pouvoir de la Déesse",
    Folgequest = "Le Repaire du Dragon-Mâchoire est une instance de donjon située dans les Paluns. Fragments d'une civilisation naine plus ancienne mais inconnue, ces cavernes étaient utilisées comme partie des réseaux minières de Grim Batol. Depuis son deuxième abandon, les Dragon-Mâchoires ont transformé ce réseau oublié en base d'opérations. Maintenant en possession d'un éclat de l'Âme du Démon, ils ne reculeront devant rien pour reprendre les Paluns et les Confins Grim avec l'aide de leur armée de dragons rouges envoûtés.",
    Rewards = {
        Text = "Récompense :",
        { id = 55505 }, --The Scythe of Elune Trinket
    }
}
for i = 1, 9 do
    kQuestInstanceData.TowerofKarazhan.Horde[i] = kQuestInstanceData.TowerofKarazhan.Alliance[i]
end

--------------- Dragonmaw Retreat ---------------
kQuestInstanceData.DragonmawRetreat = {
    Story =
    "Le Piédestal de l'Unité reste intact, et exempt de dommages sérieux.",
    Caption = "Retraite des Gueules-de-dragon",
    Alliance = {},
    Horde = {}
}
kQuestInstanceData.DragonmawRetreat.Alliance[1] = {
    Title = "Piédestal de l'unité",
    Id = 41774,
    Level = 30,
    Attain = 25,
    Aim = "Piédestal de l'Unité Repaire du Dragon-Mâchoire",
    Location = "(Piédestal près de " .. yellow .. "35,93" .. white .. ")",
    Note = "'L'Éclat d'Algoron' tombe de " ..
        yellow ..
        "[5]" ..
        white ..
        "\n'L'Éclat de Dathronag' se trouve dans le 'Coffre de Dathronag' " ..
        yellow .. "[3]" .. white .. "\nDéfaite de Gowlfang " .. yellow .. "[a]",
    Rewards = {
        Text = "Récompense :",
        { id = 41876, desc = "Key" }, --Lower Reserve Key
    }
}
kQuestInstanceData.DragonmawRetreat.Alliance[2] = {
    Title = "",
    Id = 41750,
    Level = 28,
    Attain = 20,
    Aim =
    "Vengez les gnolls Mosshide en tuant leur ancien chef Gowlfang dans le Repaire de Dragonmaw. Retournez ensuite voir Grimbit à leur camp dans La Ceinture Verte dans les Paluns.",
    Location = "Grimbit (Paluns - La Ceinture Verte " .. yellow .. "55,35" .. white .. ")",
    Note = "'Gowlfang's Head' tombe de 'Gowlfang' " .. yellow .. "[1]",
    Rewards = {
        Text = "Récompense :",
        { id = 41830 }, --Mosshide Ring
    }
}
kQuestInstanceData.DragonmawRetreat.Alliance[3] = {
    Title = "Récupération de Golem de Pierre",
    Id = 41749,
    Level = 28,
    Attain = 22,
    Aim =
    "Acquérez la rune d’un Golem de Pierre en Ruine à l’intérieur du Repaire de Dragonmaw et apportez-la à Kixxle sur la route principale dans les Paluns.",
    Location = "Kixxle (Paluns - La Ceinture Verte " .. yellow .. "50,38" .. white .. ")",
    Note = "La rune du Golem de Pierre tombe du Golem de Pierre en Ruine près de " .. yellow .. "[6]",
    Rewards = {
        Text = "Récompense :",
        { id = 41826 }, --Mosshide Cinch
        { id = 41827 }, --Fenwater Gloves
        { id = 41828 }, --Mosschain Bracers
    }
}
kQuestInstanceData.DragonmawRetreat.Alliance[4] = {
    Title = "La Progéniture Dragonmaw",
    Id = 41751,
    Level = 34,
    Attain = 24,
    Aim =
    "Nydiszanz aux Portes de Dragonmaw dans les Paluns souhaite libérer son frère Searistrasz de sa capture par les orcs Dragonmaw dans le Repaire de Dragonmaw.",
    Location = "Nydiszanz (Paluns - Portes de Dragonmaw " .. yellow .. "74,48" .. white .. ")",
    Note = "Whelps et Searistrasz " .. yellow .. "[8]",
    Rewards = {
        Text = "Récompense : Choisissez-en une",
        { id = 41831 }, --Runebound Dagger
        { id = 41832 }, --Flameweave Sash
        { id = 41833 }, --Cuffs of Burning Rage
    }
}
kQuestInstanceData.DragonmawRetreat.Alliance[5] = {
    Title = "Joug de la Reine Dragon",
    Id = 41785,
    Level = 30,
    Attain = 24,
    Aim = "Cherchez dans les Paluns un dragon rouge prêt à vous écouter.",
    Location = "Éclat de l'Âme Démoniaque (Repaire de Dragonmaw - " .. yellow .. "[10]" .. white .. ")",
    Note = "Tombe de Zuluhed Le Claqué " .. yellow .. "[10]",
    Rewards = {
        Text = "Récompense : Choisissez-en une",
        { id = 58234 }, --Pendant of Ember Blood
        { id = 58235 }, --"Pendant of Ember Blessing
        { id = 58236 }, --Pendant of Ember Hatred
    }
}
kQuestInstanceData.DragonmawRetreat.Alliance[6] = {
    Title = "Lettre de Korlag Doomsong",
    Id = 41657,
    Level = 35,
    Attain = 30,
    Aim = "Apportez la lettre à quelqu’un de haut rang dans Étendues sinistres.",
    Location = "Lettre de Korlag Doomsong (Repaire de Dragonmaw - Zuluhed le Claqué " ..
        yellow .. "[10]" .. white .. ")",
    Note = "Remettez-la au 'Magistrat Hurdam Mains Solides' à 'Étendues sinistres' " ..
        yellow ..
        "51, 58" ..
        white ..
        "\nVous obtiendrez la récompense en terminant la prochaine quête. Il faut tuer 'Commandant Korlag Doomsong' Étendues sinistres - Forteresse Zarm'Geth " ..
        yellow .. "56, 11",
    Folgequest = "Destruction du Dragonmaw",
    Rewards = {
        Text = "Récompense : Choisissez-en une",
        { id = 41713 }, -- Doomsong Cuffs
        { id = 41714 }, -- Sash of Zarm'geth
        { id = 41715 }, -- Legging's of Geth'kar
    }
}
kQuestInstanceData.DragonmawRetreat.Alliance[7] = {
    Title = "Pour Écraser les Dragonmaw",
    Id = 41756,
    Level = 29,
    Attain = 21,
    Aim = "Tuez les Vétérans Dragonmaw dans le Repaire de Dragonmaw et retournez voir le Capitaine Stoutfist à Port de Menethil.",
    Location = "Capitaine Stoutfist (Paluns - Port de Menethil " .. yellow .. "10, 58" .. white .. ")",
    Note = "'Vétéran Dragonmaw' près de " .. yellow .. "[4, 6 et 8]",
}
kQuestInstanceData.DragonmawRetreat.Alliance[8] = {
    Title = "Chute de Blackheart",
    Id = 41757,
    Level = 31,
    Attain = 23,
    Aim = "Apportez au Capitaine Stoutfist à Port de Menethil la tête du Seigneur Noir Blackheart.",
    Location = "Capitaine Stoutfist (Paluns - Port de Menethil " .. yellow .. "10, 58" .. white .. ")",
    Note = "'Blackheart's Head' tombe de 'Seigneur Noir Blackheart' " .. yellow .. "[7]",
    Prequest = "Vaincre Nek'rosh",
    Rewards = {
        Text = "Récompense : Choisissez-en une",
        { id = 41842 }, --Menethil Greaves
        { id = 41843 }, --Stoutheart Shawl
        { id = 41844 }, --Torwyll's Cuffs
    }
}
kQuestInstanceData.DragonmawRetreat.Alliance[9] = {
    Title = "Le Mensonge des Redbrand",
    Id = 41754,
    Level = 28,
    Attain = 22,
    Aim = "Apportez la Tablette Redbrand à un des historiens à la Bibliothèque de Forgefer.",
    Location = "Tablette Redbrand (Repaire de Dragonmaw " .. yellow .. "34,93" .. white .. ")",
    Note = "Vous recevrez la récompense en terminant la prochaine quête.\nTablette près de " .. yellow .. "[5]",
    Folgequest = "Le Mensonge des Redbrand",
    Rewards = {
        Text = "Récompense : Choisissez-en une",
        { id = 41838 }, --Gravelweave Pantaloons
        { id = 41839 }, --Defender of Dorgal
        { id = 41840 }, --Gemlaced Sash
    }
}
for i = 1, 5 do
    kQuestInstanceData.DragonmawRetreat.Horde[i] = kQuestInstanceData.DragonmawRetreat.Alliance[i]
end
kQuestInstanceData.DragonmawRetreat.Horde[6] = createInheritedQuest(
    kQuestInstanceData.DragonmawRetreat.Alliance[6],
    {
        Note = "Remettre à 'Commandant Aggnash' à Étendues sinistres - Pose de Shatterblade - " ..
            yellow ..
            "60, 30" ..
            white ..
            "\nVous recevrez la récompense en terminant la prochaine quête.\nIl faut tuer 'Commandant Korlag Doomsong' Étendues sinistres - Bastion de Zarm'Geth " ..
            yellow .. "56, 11"
    }
)
kQuestInstanceData.DragonmawRetreat.Horde[7] = {
    Title = "Extrait de Cavernweb",
    Id = 41752,
    Level = 27,
    Attain = 21,
    Aim = "Tuez la Mère de la Nidification Cavernweb dans le Repaire de Dragonmaw et livrez son sac de venin à Okal à Hammerfall.",
    Location = "Okul (Hautes-Terres d'Arathi - Hammerfall " .. yellow .. "74, 34" .. white .. ")",
    Note = "'Le Sac de la Mère de la Nidification' tombe de 'Mère de la Nidification Cavernweb' " .. yellow .. "[2]",
}
kQuestInstanceData.DragonmawRetreat.Horde[8] = {
    Title = "Une Flamme Inextinguible",
    Id = 41753,
    Level = 30,
    Attain = 24,
    Aim = "Récupérez la Flamme Éternelle à l'intérieur du Repaire de Dragonmaw et apportez-la à Shara Blazen à Moulin-de-Tarren.",
    Location = "Shara Blazen (Contreforts d'Hillsbrad - Moulin-de-Tarren " .. yellow .. "64, 21" .. white .. ")",
    Note = "'Flamme Éternelle' contient près de " .. yellow .. "[4]",
    Rewards = {
        Text = "Récompense :",
        { id = 41836 }, --Ancient Flame Pendant
    }
}

--------------- Stormwrought Ruins ---------------
kQuestInstanceData.StormwroughtRuins = {
    Story =
    "Ruines de Forge-Tempête est un donjon situé à Balor, dans les ruines du Château de Forge-Tempête. Forteresse imprenable, autrefois résidence et siège du pouvoir du Duc Balor, le Château de Forge-Tempête est laissé à l'abandon sur les falaises ravagées par les vagues de Balor. Saisi pendant la Première Guerre, tous ses habitants furent massacrés brutalement, et les moins chanceux furent capturés pour être utilisés dans des rituels odieux. Des années plus tard, cette ruine abandonnée est maintenant de nouveau revendiquée par le clan orc Stormreaver et leurs sinistres suzerains du Conseil de l'Ombre. Les salles autrefois immaculées du château abritent une ménagerie d'horreurs et de dépravation, avec des fantômes errants, des démons imposants et des cultistes murmurants se faufilant dans les couloirs obscurs de ce lieu horrifiant.",
    Caption = "Ruines de Forge-Tempête",
    Alliance = {},
    Horde = {}
}
kQuestInstanceData.StormwroughtRuins.Alliance[1] = {
    Title = "Le feu Duc Balor",
    Id = 41814,
    Level = 34,
    Attain = 28,
    Aim = "Ramenez la Couronne de Balor à Olmir Halfhorn.",
    Location = "Olmir Halfhorn (Balor " .. yellow .. "30, 51" .. white .. ")",
    Note = "'Clé du Château de Forge-Tempête' est une récompense de la chaîne de quêtes commençant avec Drak’thul (Balor " ..
        yellow ..
        "55, 19" ..
        white .. ") permet d'accéder au boss 6+. 'Couronne de Balor' tombe de 'Duc Balor le IV' " .. yellow .. "[4]",
    Rewards = {
        Text = "Récompense : Choisissez-en une",
        { id = 58261 }, --Drinking Halfhorn
        { id = 58262 }, --Enchanted Glass Kopis
    }
}
kQuestInstanceData.StormwroughtRuins.Alliance[2] = {
    Title = "Crâne et Os",
    Id = 41760,
    Level = 34,
    Attain = 28,
    Aim =
    "Entrez dans le Château de Forge-Tempête et récupérez la Bague du Sigil de Balor pour Seigneur Olivert Grahan dans son domaine à l'ouest de Balor.",
    Location = "Seigneur Olivert Grahan (Balor " .. yellow .. "36, 66" .. white .. ")",
    Note = "'Bague du Sigil de Balor' tombe de 'Duc Balor le IV' " .. yellow .. "[4]",
    Rewards = {
        Text = "Récompense :",
        { id = 58073 }, --Grahan Family Seal
    }
}
kQuestInstanceData.StormwroughtRuins.Alliance[3] = {
    Title = "Les Morts Ne Peuvent Se Plaindre",
    Id = 41844,
    Level = 34,
    Attain = 28,
    Aim =
    "Rikki Fizmask veut que vous pilliez les Ruines de Forge-Tempête sur Balor et reveniez la voir au Gullwing Wreckage.",
    Location = "Rikki Fizmask (Balor " .. yellow .. "29, 11" .. white .. ")",
    Note = "'Trèsor de Balorian' se trouve sur 'Invités Translucides et Nobles Attachés' près de " .. yellow .. "[4]",
    Rewards = {
        Text = "Récompense :",
        { id = 58281 }, --Trusty Goblin Shiv
    }
}
kQuestInstanceData.StormwroughtRuins.Alliance[4] = {
    Title = "La Volonté de Balor",
    Id = 41845,
    Level = 38,
    Attain = 32,
    Aim =
    "Tuez la succube qui retient l'âme d'Arthur et rendez-la-lui dans la salle du trône du Château de Stormwrough.",
    Location = "Arthur Vandris (Ruines de Forge-Tempête " .. yellow .. "près de [4]" .. white .. ")",
    Note = "'Fragment d'Âme d'Arthur' se trouve sur 'Dame Drazare' " .. yellow .. "[10]",
}
kQuestInstanceData.StormwroughtRuins.Alliance[5] = {
    Title = "Antiquités",
    Id = 41842,
    Level = 35,
    Attain = 29,
    Aim =
    "Récupérez le 'Compendium du Commerce Réussi' dans le Château de Forge-Tempête pour Noppsy Spickerspan à l'Avant-poste SI:7 sur Balor.",
    Location = "Noppsy Spickerspan (Balor - Avant-poste SI:7 " .. yellow .. "70, 77" .. white .. ")",
    Note = "'Compendium du Commerce Réussi' se trouve sur 'Bibliothécaire Theodorus' " .. yellow .. "[3]",
    Rewards = {
        Text = "Récompense : Choisissez-en une",
        { id = 58279 }, --Antiquated Slasher
        { id = 58280 }, --Chainmail of Many Pockets
    }
}
kQuestInstanceData.StormwroughtRuins.Alliance[6] = {
    Title = "Assassin en Formation",
    Id = 41843,
    Level = 35,
    Attain = 29,
    Aim =
    "Réduisez la chaîne de commandement dans les Ruines de Forge-Tempête et retournez voir Nippsy Spickerspan à l'Avant-poste SI:7 sur Balor.",
    Location = "Nippsy Spickerspan (Balor - Avant-poste SI:7 " .. yellow .. "70, 78" .. white .. ")",
    Note = "'Oronok Coeur-Déchiré' " ..
        yellow ..
        "[1]" ..
        white ..
        "\n'Chef Chants-de-Tempête' " ..
        yellow .. "[5]" .. white .. "\n'Maîtres de Guerre Stormreaver' près de " .. yellow .. "[5]",
    Prequest = "Évaluer la Situation -> Noppsy Spickerspan -> Nouvelles Horribles -> Dans le Nid de Frelon",
}
kQuestInstanceData.StormwroughtRuins.Alliance[7] = {
    Title = "Coeur des Ténèbres",
    Id = 41787,
    Level = 38,
    Attain = 21,
    Aim = "Arrêtez le Conseil des Ombres dans les Ruines de Forge-Tempête.",
    Location = "Verona Gillian (Balor - Avant-poste SI:7 " .. yellow .. "70, 77" .. white .. ")",
    Note = "'Ighal'for et Mergothid' " .. yellow .. "[11]",
    Prequest = "Évaluer la Situation -> Noppsy Spickerspan -> Nouvelles Horribles -> Dans le Nid de Frelon",
    Rewards = {
        Text = "Récompense : Choisissez-en une",
        { id = 58080 }, --Rufus' Trusty Tankard
        { id = 58081 }, --Kinrial's Scalpel
        { id = 58082 }, --Noppsy's Compendium
        { id = 58083 }, --Nippsy's Precision Rifle
    }
}
kQuestInstanceData.StormwroughtRuins.Alliance[8] = {
    Title = "Impression Cristalline",
    Id = 41879,
    Level = 38,
    Attain = 34,
    Aim = "Trouvez un Cristal Forge-Tempête pour Grukson Slatebeard à la Forge de Slatebeard.",
    Location = "Grukson Slatebeard (Étendues sinistres - Le Creux sinistre " .. yellow .. "56, 70" .. white .. ")",
    Note = "'Cristal Forge-Tempête' contient près de " .. yellow .. "[9]",
    Rewards = {
        Text = "Récompense :",
        { id = 41980 }, --Slatebeard Amulet
    }
}
kQuestInstanceData.StormwroughtRuins.Alliance[9] = {
    Title = "Tout ce Qui Reste",
    Id = 41840,
    Level = 38,
    Attain = 32,
    Aim =
    "Apportez l'épée jouet en bois à quelqu'un qui connaissait son propriétaire. Vous pourrez avoir de la chance à Northwind, où tout a commencé.",
    Location = "Épée Jouet Gravée (Restes des Innocents - Sanctuaire de Sang " .. yellow .. "[12]" .. white .. ")",
    Note = "Remettez à 'Judith Flenning' à Northwind - Ambershire " .. yellow .. "50, 55",
}
for i = 1, 4 do
    kQuestInstanceData.StormwroughtRuins.Horde[i] = kQuestInstanceData.StormwroughtRuins.Alliance[i]
end
kQuestInstanceData.StormwroughtRuins.Horde[5] = {
    Title = "Innocence Perdue",
    Id = 41821,
    Level = 34,
    Attain = 28,
    Aim = "Tuez les Restes des Innocents et retournez voir O'jin au Point de Stormbreaker.",
    Location = "O'jin (Balor - Point de Stormbreaker " .. yellow .. "71, 46" .. white .. ")",
    Note = "« Restes des innocents » " .. yellow .. "[12]",
}
kQuestInstanceData.StormwroughtRuins.Horde[6] = {
    Title = "Mycellakos",
    Id = 41824,
    Level = 33,
    Attain = 27,
    Aim = "Tuez Mycellakos et ramenez le Noyau de Mycellakos à l’Uda’pe Sungrass à Halte de Brise-Tempête.",
    Location = "Uda’pe Sungrass (Balor - Point Brise-Tempête " .. yellow .. "71, 48" .. white .. ")",
    Note = "Vous recevrez la récompense en terminant la quête suivante. \n« Cœur de Mycellakos » est retiré de « Mycellakos » " ..
        yellow .. "[8]",
    Prequest = "Champignon vivant",
    Folgequest = "La matrone le saura",
    Rewards = {
        Text = "Récompense : Choisissez-en une",
        { id = 58268 }, --Left
        { id = 58269 }, --Right
        { id = 58270 }, --Totem of An'she
    }
}
kQuestInstanceData.StormwroughtRuins.Horde[7] = {
    Title = "Le pouvoir d’Uth’okay",
    Id = 41730,
    Level = 38,
    Attain = 30,
    Aim =
    "Tuez Oronok Cœur-Déchiré et récupérez le Pendentif d’Uth’okay des Ruines de la Tempête pour le Voyant Lointain Mothang au Poste de Lame Éclatée dans les Terres Sinistres.",
    Location = "Voyante lointaine Mothang (Étendues sinistres - Poste de Shatterblade " .. yellow .. "59, 29" .. white .. ")",
    Note = "Vous recevrez la récompense en terminant la quête suivante. \n« Le Pendentif d’Uth’okay » tombe de « Oronok Cœur-Déchiré » " ..
        yellow .. "[1]",
    Prequest = "Magie Envoûtée -> Remèdes Naturels -> Essence Sombre",
    Folgequest = "Le Rituel d’Uth’okay",
    Rewards = {
        Text = "Récompense :",
        { id = 41798 }, --The Pendant of Uth'okk
    }
}
kQuestInstanceData.StormwroughtRuins.Horde[8] = {
    Title = "Il ne peut pas pleuvoir tout le temps",
    Id = 41833,
    Level = 38,
    Attain = 32,
    Aim = "Tuez Dagar le Glouton, Oronok Cœur-Déchiré, Ighal’for et retournez à Kilrogg Deadeye à Halte de Brise-Tempête.",
    Location = "Kilrogg Deadeye (Balor - Point Brise-Tempête " .. yellow .. "71, 47" .. white .. ")",
    Note = "Vous recevrez la récompense en terminant la quête suivante. \n« Oronok Cœur-Déchiré » " ..
        yellow ..
        "[1]" .. white .. "\n« Dagar le Glouton » " .. yellow .. "[2]" .. white .. "\n'Ighal’for' " .. yellow .. "[11]",
    Prequest = "Au cœur des mines -> Simples pensées -> colonie de fourmis",
    Folgequest = "Accalmie",
    Rewards = {
        Text = "Récompense : Choisissez-en une",
        { id = 58272 }, --Kor'kron Crown
        { id = 58273 }, --Voodoo Jerkin
        { id = 58274 }, --Totemic Headdress
    }
}
kQuestInstanceData.StormwroughtRuins.Horde[9] = {
    Title = "Artefact de la Dame Noire",
    Id = 41841,
    Level = 38,
    Attain = 32,
    Aim = "Livrez le pendentif de Pierre de Sang à Dame Sylvanas Windrunner dans la Ville Souterraine.",
    Location = "Pendentif de Pierre de Sang Brisée (Ruines de la Tempête - Ighal’for " .. yellow .. "[11]" .. white .. ")",
    Note = "Commencez à « Magus Wordeen Voidglare » (Hillsbrad Foothills - Moulin Tarren " ..
        yellow .. "62, 21" .. white .. ")",
    Prequest = "Cambriolage en prison",
    Rewards = {
        Text = "Récompense : Choisissez-en une",
        { id = 58277 }, --Lady Winter's Touch",
        { id = 58278 }, --Ring of Judgement
    }
}
--------------- Windhorn Canyon ---------------
kQuestInstanceData.WindhornCanyon = {
    Story =
    "Ce canyon ancien a été le foyer de nombreuses tribus tauren qui, au fil des années, se sont disputées la domination de ses eaux courantes et l’abri contre les dangers de Kalimdor. Les cultures et traditions de nombreux habitants ont vécu dans le canyon du Corne-de-Vent, visible depuis les anciens abris creusés dans la montagne jusqu’aux reliques convoitées par les Taurens. Récemment, les Taurens du Corne-de-Vent ont été expulsés et chassés par le Grimtotem qui l’a conquis et l’a revendiqué pour eux.",
    Caption = "Canyon de Cornevent",
    Alliance = {},
    Horde = {}
}
kQuestInstanceData.WindhornCanyon.Alliance[1] = {
    Title = "À la recherche de reliques tauren",
    Id = 41976,
    Level = 27,
    Attain = 20,
    Aim = "Rassemblez 8 reliques de Corne de Vent pour Tarwegg Dustbrow dans le canyon de Corne de Vent et retournez-lui à Forge de Fer.",
    Location = "Tarwegg Dustbrow (Forgefer - Hall des Explorateurs " .. yellow .. "72, 17" .. white .. ")",
    Note = "Les « Reliques de Corne à Vent » se trouvent dans tout le donjon.",
}
kQuestInstanceData.WindhornCanyon.Horde[1] = {
    Title = "Reliques de la Tribu Windhorn",
    Id = 41977,
    Level = 27,
    Attain = 20,
    Aim = "Voyagez dans le Canyon Windhorn et récupérez 8 Reliques Windhorn pour Sagh au Refuge de Sagh dans Mille Pointes.",
    Location = "Sagh (Mille Pointes " .. yellow .. "31, 45" .. white .. ")",
    Note = "Les « Reliques de Corne à Vent » se trouvent dans tout le donjon.",
    Rewards = {
        Text = "Récompense :",
        { id = 42263 }, -- Sagh's Pendant
    }
}
kQuestInstanceData.WindhornCanyon.Horde[2] = {
    Title = "Détruisez le Deathtotem",
    Id = 41982,
    Level = 28,
    Attain = 24,
    Aim =
    "Tuez le Prophète Stormhoof, le chef des Deathtotem dans le Canyon Windhorn, et retournez voir Cairne Bloodhoof à Hautebrande.",
    Location = "Cairne Bloodhoof (Hautebrande " .. yellow .. "60, 52" .. white .. ")",
    Note = "La quête préalable commence à 'Brave Moonhorn' (Mille Pointes - Le Grand Ascenseur " ..
        yellow .. "32, 22" .. white .. "). 'Prophète Stormhoof' se trouve à " .. yellow .. "[6]" .. white .. ".",
    Prequest =
    "Message au Poste Freewind -> Pacifier le Centaure -> Espionnage des Grimtotem -> Rumeurs des Deathtotem -> Informations pour Cairne",
    Rewards = {
        Text = "Récompense : Choisissez-en une",
        { id = 42268 }, -- Bloodhoof Sash
        { id = 42269 }, -- Stormhoof Shackles
        { id = 42270 }, -- Stonemane Boots
    }
}
kQuestInstanceData.WindhornCanyon.Horde[3] = {
    Title = "Édit de Vortalus",
    Id = 41939,
    Level = 26,
    Attain = 20,
    Aim =
    "Bannissez la figure élémentaire à l'intérieur du Canyon Windhorn et rapportez à Shovu à l'Anneau de la Terre dans les Monts Hoggar.",
    Location = "Shovu (Monts Hoggar - Anneau de la Terre " .. yellow .. "47, 72" .. white .. ")",
    Note = red ..
        "Chaman uniquement! " ..
        white ..
        "La quête préalable commence à 'Pierre de la Crête Déchirée par le Vent', qui tombe de Razorgust dans les Monts Hoggar (" ..
        yellow .. "30, 19" .. white .. "). 'Ambassadeur Vortalus' se trouve à " .. yellow .. "[3]" .. white .. ".",
    Prequest = "Pierre de la Crête Déchirée par le Vent",
    Rewards = {
        Text = "Récompense : Choisissez-en une",
        { id = 58127 }, -- Hammer of Earthfury
        { id = 58128 }, -- Axe of Raging Windsor
        { id = 58129 }, -- Claw of Tempered Fire
    }
}
kQuestInstanceData.WindhornCanyon.Horde[4] = {
    Title = "La Colère de Malgan",
    Id = 41978,
    Level = 27,
    Attain = 20,
    Aim = "Tuez 20 Villagers Blackwind pour le compte de Malgan Windhorn au Refuge de Sagh dans Mille Pointes.",
    Location = "Malgan Windhorn (Mille Pointes - Refuge de Sagh " .. yellow .. "31, 45" .. white .. ")",
    Note = "Les 'Villagers Blackwind' se trouvent dans un donjon.",
    Rewards = {
        Text = "Récompense : Choisissez-en une",
        { id = 42264 }, -- Hauberk of Bloodshed
        { id = 42265 }, -- Cloudtotem Cloak
    }
}

--------------- Frostmane Hollow ---------------
kQuestInstanceData.FrostmaneHollow = {
    Story =
    "Creux des Crins-de-givre est un donjon situé à Dun Morogh, juste au sud des Champs d'aviation de Forgefer. C'est le sanctuaire du clan Crins-de-givre et une capitale de facto pour tous les trolls de Dun Morogh.",
    Caption = "Creux des Crins-de-givre",
    Alliance = {},
    Horde = {}
}
kQuestInstanceData.FrostmaneHollow.Alliance[1] = { --TODO translate
    Title = "Un Malentendu Funeste!",
    Id = 42040,
    Level = 13,
    Attain = 8,
    Aim = "Récupérez la Tablette de Kaz'gan pour Ranix Crackbolt dans Creux des Crins-de-givre.",
    Location = "Ranix Crackbolt (Creux des Crins-de-givre " .. yellow .. "[1']" .. white .. ")",
    Note = "'Tablette de Kaz'gan' se trouve à " .. yellow .. "[3']" .. white .. ".",
}
kQuestInstanceData.FrostmaneHollow.Alliance[2] = { --TODO translate
    Title = "À la Recherche de l’Archéologue Evenpike",
    Id = 42006,
    Level = 14,
    Attain = 10,
    Aim = "Cherchez l’Archéologue Evenpike dans Creux des Crins-de-givre à Dun Morogh.",
    Location = "Brohann Caskbelly (Hurlevent - Le Quartier des Nains " .. yellow .. "70, 40" .. white .. ")",
    Note = "'L’Archéologue Evenpike' se trouve à " .. green .. "[2']" .. white .. ".",
    Folgequest = "Le Disque Brisé"
}
kQuestInstanceData.FrostmaneHollow.Alliance[3] = { --TODO translate
    Title = "Le Disque Brisé",
    Id = 42007,
    Level = 14,
    Attain = 10,
    Aim = "Retournez voir Brohann Caskbelly dans le Quartier des Nains de Hurlevent.",
    Location = "Archéologue Evenpike (Creux des Crins-de-givre " .. yellow .. "29, 62" .. white .. ")",
    Note = "« Brohann Caskbelly » (Cité de Hurlevent - Le Quartier Nain " .. yellow .. "70, 40" .. white .. ")",
    Prequest = "À la Recherche de l’Archéologue Evenpike",
    Rewards = {
        Text = "Récompense :",
        { id = 136 }, -- Archaeologist's Lantern
    }
}
kQuestInstanceData.FrostmaneHollow.Alliance[4] = { --TODO translate
    Title = "La Peau la Plus Fine",
    Id = 42008,
    Level = 16,
    Attain = 10,
    Aim =
    "Entrez dans Creux des Crins-de-givre à Dun Morogh et obtenez une peau de léopard parfaite pour Shandlar Thethis à Alah’thalas dans les Hautes Terres Thalassiennes. Vous pouvez trouver l’entrée de Creux des Crins-de-givre près des aérodromes d’Forgefer.",
    Location = "Shandlar Thethis (Hautes terres thalassiennes - Alah’thalas " .. yellow .. "45, 46" .. white .. ")",
    Note = "'Tan’sha l’Élégante' est à " .. yellow .. "[1]" .. white .. ".",
    Rewards = {
        Text = "Récompense :",
        { id = 158 }, -- Thalassian Silk Cape
    }
}
kQuestInstanceData.FrostmaneHollow.Alliance[5] = { --TODO translate
    Title = "Chef Ubukaz",
    Id = 42039,
    Level = 16,
    Attain = 8,
    Aim =
    "Tuez le Maître de Bataille Ubukaz au cœur de Creux des Crins-de-givre pour le Montagnard Barbe de Granite à l’aérodrome Forgefer à Dun Morogh.",
    Location = "Mountaineer Granitebeard (Dun Morogh - aérodrome d’Forgefer " .. yellow .. "71, 36" .. white .. ")",
    Note = "« Maître de bataille Ubukaz » est à " .. yellow .. "[2]" .. white .. ".",
    Prequest = "La Guerre des Crinières de Givre",
    Rewards = {
        Text = "Récompense : Choisissez-en une",
        { id = 42323 }, -- Heavy Chain Bracers
        { id = 42324 }, -- Sash of Illumination
        { id = 42325 }, -- Deep-Thread Shawl
    }
}
kQuestInstanceData.FrostmaneHollow.Horde[1] = kQuestInstanceData.FrostmaneHollow.Alliance[1]

--------------- Timbermaw Hold ---------------
kQuestInstanceData.TimbermawHold = {
    Story =
    "Aussi ancien que Kalimdor lui-même, ce réseau énigmatique et labyrinthique de tunnels et de grottes sous le mont Hyjal est le foyer des Furbolgs depuis bien avant la Séparation. Ses salles sont sacrées parmi les tribus, un lieu de culte pour leurs ancêtres, les dieux jumeaux Ursoc et Ursol. De nos jours cependant, seules des vagues de vapeurs putrides s’échappent des cavernes pourries et des murmures de vénération d’un dieu abject résonnent dans Repaire des Grumegueules...",
    Caption = "Repaire des Grumegueules",
    Alliance = {},
    Horde = {}
}
kQuestInstanceData.TimbermawHold.Alliance[1] = { --TODO translate
    Title = "Récupération de la draenéthyste",
    Id = 41953,
    Level = 60,
    Attain = 50,
    Aim =
    "Entrez dans Repaire des Grumegueules et récupérez les draenéthystes corrompus. Amenez-les au Maître des Failles Ral’pekta dans le village Moro’gai de la Côte du Murmure de Lune si vous réussissez.",
    Location = "Maître des failles Ral’pekta (Côte du Chuchotement de Lune - Village Moro’gai " .. yellow .. "65, 63" .. white .. ")",
    Note = "La demande commence à '' (" ..
        yellow .. "0, 0" .. white .. "). 'Selenaxx Foulheart' est à " .. yellow .. "[7]" .. white .. ".",
    Prequest = "Ar’lia des Moro’gai - > Loup déguisé en brebis - > un mauvais présage - >> hors de la lumière de la lune",
    Rewards = {
        Text = "Récompense : Choisissez-en une",
        { id = 33361 }, -- Bracelet of the Defender
        { id = 33362 }, -- Bracelet of the Visionary
        { id = 33363 }, -- Bracelet of the Ravager
        { id = 33364 }, -- Bracelet of the Oracle
    }
}
kQuestInstanceData.TimbermawHold.Alliance[2] = { --TODO translate
    Title = "Preuve de condamnation",
    Id = 41930,
    Level = 60,
    Attain = 60,
    Aim =
    "Présentez Narkogg l’Obscur dans la Gueule d’Ursoc à Azshara avec la preuve du meurtre de Karrsh le Sentinelle dans Repaire des Grumegueules.",
    Location = "Narkogg l’Obscur (Azshara - La Gueule d’Ursoc " .. yellow .. "39, 21" .. white .. ")",
    Note = "'Pendentif du Sentinelle' est retiré de 'Karrsh le Sentinelle' (" .. yellow .. "[1]" .. white .. ").",
    Folgequest = "La corruption de Repaire des Grumegueules",
}
kQuestInstanceData.TimbermawHold.Alliance[3] = { --TODO translate
    Title = "La corruption de Repaire des Grumegueules",
    Id = 41931,
    Level = 60,
    Attain = 60,
    Aim =
    "Récupérez les Totems Withermaw auprès du chaman Withermaw à l’intérieur de Repaire des Grumegueules et apportez-les à Narkogg l’Obscur dans la Gueule d’Ursoc à Azshara.",
    Location = "Narkogg l’Obscur (Azshara - La Gueule d’Ursoc " .. yellow .. "39, 21" .. white .. ")",
    Note = "« Withermaw Shaman » se trouve à l’intérieur de Repaire des Grumegueules.",
    Prequest = "Preuve de condamnation",
    Folgequest = "Remèdes anciens contre les furbolgs",
}
kQuestInstanceData.TimbermawHold.Alliance[4] = { --TODO translate
    Title = "Remèdes anciens contre les furbolgs",
    Id = 41932,
    Level = 60,
    Attain = 60,
    Aim =
    "Narkogg l’Obscur dans la Gueule d’Ursoc à Azshara nécessite des matériaux spécifiques pour la pommade de purification. Apportez-les-lui.",
    Location = "Narkogg l’Obscur (Azshara - La Gueule d’Ursoc " .. yellow .. "39, 21" .. white .. ")",
    Note = "Chute « Cœur de Nemasra » depuis « Nemasra » dans le cratère d’Ungoro (" ..
        yellow ..
        "35, 25" ..
        white .. "), 'Langue de Grammon' de 'Grammon l'Intemporel' Féralas (" .. yellow .. "28, 95" .. white ..
        "), 'Fiole de Purification' de 'Seigneur des Marées Rrurgaz' (Marécage de l'Ouest - " .. yellow .. "76, 20" .. white .. ")",
    Prequest = "La corruption de Repaire des Grumegueules",
    Folgequest = "Obscurité Déchaînée",
}
kQuestInstanceData.TimbermawHold.Alliance[5] = { --TODO translate
    Title = "Obscurité Déchaînée",
    Id = 41933,
    Level = 60,
    Attain = 60,
    Aim =
    "Récupérez la Bourse de Médicaments de Narkogg et la Fleur Putride à l'intérieur du Repaire de Grumegueules pour Narkogg le Noir dans la Gueule d'Ursoc en Azshara.",
    Location = "Narkogg l’Obscur (Azshara - La Gueule d’Ursoc " .. yellow .. "39, 21" .. white .. ")",
    Note = "'Bourse de Médicaments de Narkogg' et 'Fleur Putride' se trouvent au Repaire de Grumegueules.",
    Prequest = "Remèdes anciens contre les furbolgs",
    Folgequest = "Ce qui reste, Essence de Purification, Peau d'un Dieu Sauvage",
    Rewards = {
        Text = "Récompense :",
        { id = 42234 }, -- Essence of Purification
    }
}
kQuestInstanceData.TimbermawHold.Alliance[6] = { --TODO translate
    Title = "Essence de Purification",
    Id = 42021,
    Level = 60,
    Attain = 60,
    Location = "Narkogg l’Obscur (Azshara - La Gueule d’Ursoc " .. yellow .. "39, 21" .. white .. ")",
    Note = "Vous devez apporter 1x 'Sève de Grumegueules', 2x 'Essence de Terre' et 2x 'Essence Vivante' à Narkogg le Noir.",
    Prequest = "Obscurité Déchaînée",
    Rewards = {
        Text = "Récompense :",
        { id = 42234 }, -- Essence of Purification
    }
}
kQuestInstanceData.TimbermawHold.Alliance[7] = { --TODO translate
    Title = "Ce qui reste",
    Id = 41934,
    Level = 60,
    Attain = 60,
    Aim = "Tuez Ursol dans le Repaire de Grumegueules. Rendez-vous ensuite auprès de Narkogg le Noir dans la Gueule d'Ursoc en Azshara.",
    Location = "Narkogg l’Obscur (Azshara - La Gueule d’Ursoc " .. yellow .. "39, 21" .. white .. ")",
    Note = "'Ursol' se trouve à " .. yellow .. "[9]" .. white .. ".",
    Prequest = "Obscurité Déchaînée",
    Rewards = {
        Text = "Récompense :",
        { id = 42235 }, -- Eternal Essence of Purification
    }
}
kQuestInstanceData.TimbermawHold.Alliance[8] = { --TODO translate
    Title = "Peau d'un Dieu Sauvage",
    Id = 42022,
    Level = 60,
    Attain = 60,
    Aim = "Apportez la Peau d'Ursol au furbolg de la Gueule d'Ursoc en Azshara.",
    Location = "Peau Corrompue d'Ursol (Repaire de Grumegueules " .. yellow .. "[9]" .. white .. ")",
    Note = "'Kathor le Brave' se trouve à (Azshara - Gueule d'Ursoc " .. yellow .. "[39, 21]" .. white .. ").",
    Prequest = "Obscurité Déchaînée",
    Rewards = {
        Text = "Récompense : Choisissez-en une",
        { id = 33324 }, -- Breastplate of the Wild God
        { id = 33325 }, -- Helmet of Natural Benevolence
        { id = 33326 }, -- Leggings of Untamed Strength
    }
}
kQuestInstanceData.TimbermawHold.Alliance[9] = { --TODO translate
    Title = "Peroth’arn, Héraut du Cauchemar",
    Id = 41966,
    Level = 60,
    Attain = 60,
    Aim =
    "Entrez dans le Repaire de Grumegueules et détruisez Peroth’arn. Retournez auprès de Narkogg le Noir dans la Gueule d'Ursoc en Azshara après avoir purifié la corruption qui ravage Kalimdor !",
    Location = "Gorn Un-Œil (Tunnels Grumegueules " .. yellow .. "30, 64" .. white .. ")",
    Note = "La préquête commence auprès de Nathok (Azshara - Gueule d'Ursoc " ..
        yellow .. "39, 20" .. white .. "). 'Peroth'arn' se trouve à " .. yellow .. "[10]" .. white .. ".",
    Prequest = "Flammes Purificatrices (" .. yellow .. "Cœur du Magma" .. white .. ")", -- 41965
    Rewards = {
        Text = "Récompense :",
        { id = 42242 },                -- Sacred Timbermaw Satchel
        { id = 13468, quantity = 3 },  -- Black Lotus
        { id = 42016, quantity = 20 }, -- Timbermaw Sap
        { id = 42243 },                -- Timbermaw Satchel
        { id = 61197, quantity = 3 },  -- Fading Dream Fragment
    }
}
kQuestInstanceData.TimbermawHold.Alliance[10] = { --TODO translate
    Title = "Fin du Cauchemar",
    Id = 41937,
    Level = 60,
    Attain = 60,
    Aim = "Remettez le Pendentif des Rêves au Grand Esprit de l’Ours dans Reflet-de-Lune.",
    Location = "'Pendentif des Rêves' tombe de 'Ursol' se trouve à " .. yellow .. "[9]" .. white .. ".",
    Note = "Grand Esprit de l’Ours (Reflet-de-Lune " .. yellow .. "39, 27" .. white .. ")",
    Rewards = {
        Text = "Récompense : Choisissez-en une",
        { id = 33327 }, -- Branch of the Emerald Expanse
        { id = 33328 }, -- Wispwoven Loop
        { id = 33329 }, -- Dreambark Amulet
    }
}
for i = 1, 10 do
    kQuestInstanceData.TimbermawHold.Horde[i] = kQuestInstanceData.TimbermawHold.Alliance[i]
end

kQuestInstanceData.TimbermawHold.Horde[11] = { --TODO translate
    Title = "Loktanag le Pur",
    Id = 42009,
    Level = 60,
    Attain = 60,
    Aim =
    "Vainquez Loktanag le Vil à l'intérieur du Repaire de Grumegueules et retournez auprès de Muln Furie-de-Terre à l'Anneau de Pierre dans les Serres-Rocheuses.",
    Location = "Muln Furie-de-Terre (Serres-Rocheuses - L’Anneau de Pierre " .. yellow .. "49, 71" .. white .. ")",
    Note = "'Loktanag le Vil' se trouve à " .. yellow .. "[4]" .. white .. ".",
}
AtlasCFM.Quest.DataBase = kQuestInstanceData
