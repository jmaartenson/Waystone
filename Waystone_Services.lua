-- Each service has a stable key for links. Locations use the full zone grid.
Waystone.Categories = {
    {"B", "Personal bankers", "Town services"},
    {"V", "Guild vaults", "Town services"},
    {"W", "Guild halls", "Town services"},
    {"O", "Guild registrars", "Town services"},
    {"S", "Name registrars", "Town services"},
    {"L", "Mailboxes", "Town services"},
    {"U", "Auctioneers", "Town services"},
    {"H", "Barber surgeons", "Town services"},
    {"C", "Career trainers", "Trainers"},
    {"R", "Renown trainers", "Trainers"},
    {"T", "Craft trainers", "Trainers"},
    {"A", "Craft supplies", "Merchants"},
    {"Z", "Mount vendors", "Merchants"},
    {"Q", "Quartermasters", "Merchants"},
    {"J", "Talisman merchants", "Merchants"},
    {"D", "Siege weapon merchants", "Merchants"},
    {"K", "Upgrade merchants", "Merchants"},
    {"I", "Rally masters", "Travel and events"},
    {"X", "Skaven tunnels", "Travel and events"},
    {"E", "Heralds (Weekly Live Event)", "Travel and events"},
    {"Y", "Seasonal heralds", "Travel and events"},
}
Waystone.Services = {
    ["A"] = { -- Craft supplies
        [1] = {
            [1] = {
                {2744, 22636, 5780, "Drokaki Crushfist", id=4012},
                {11647, 5308, 5712, "Firengun Lackeye", id=5293},
                {55306, 14113, 4744, "Hegan Dourblood", id=4224},
                {55916, 42594, 4800, "Olfbin Furrow", id=4229},
            },
            [2] = {
                {12878, 16775, 5504, "Grufiya Balenose", id=34209},
                {33062, 12348, 5999, "Kagrella Foespear", id=35426},
                {46365, 14956, 8336, "Logkrina Brazenstar", id=36343},
                {10681, 39195, 6120, "Moragron Burnaxe", id=34192},
            },
            [3] = {
                {33888, 19981, 11292, "Athbor Tightbrass", id=40855},
                {36527, 47639, 9928, "Berdok Greyarm", id=6700},
                {51584, 9109, 10072, "Zaskinella Clutchpeak", id=3364},
            },
            [5] = {
                {12201, 24566, 11232, "Hurzina Madgrin", id=8116},
                {4593, 8077, 11696, "Oldatoka Silverbrow", id=1150},
                {55707, 25219, 11304, "Runella Brokenmane", id=398},
            },
            [6] = {
                {34984, 37221, 7000, "Ballan Grungnirson", id=640},
                {44886, 31363, 7434, "Barakor Greenslayer", id=1173},
            },
            [7] = {
                {31360, 50565, 5624, "Falmin Kanbrow", id=13395},
            },
            [8] = {
                {48205, 59432, 6077, "Bergara Coldmoon", id=34220},
            },
            [9] = {
                {15392, 43281, 11504, "Kadrika Redbane", id=1143},
                {13217, 10526, 14648, "Mornina Rocksworn", id=1548},
            },
            [11] = {
                {44492, 17309, 7384, "Dartok Slackgut", id=2145},
                {7687, 24419, 7098, "Gronfin Spurnhammer", id=3619},
            },
            [62] = {
                {23275, 35836, 10958, "Merchant Burgan", id=1003501},
                {23284, 30109, 10957, "Merchant Skorina", id=1003503},
                {39709, 36637, 10699, "Milvi Theregsdottir", id=1003152},
            },
            [100] = {
                {55843, 57755, 5968, "Katarine Meyer", id=125},
            },
            [101] = {
                {6259, 23752, 11607, "Adelle Tolzen", id=99425},
                {17983, 54056, 5843, "Emerlyn Jaeger", id=99424},
            },
            [102] = {
                {5033, 29489, 16737, "Alric Gaertner", id=99769},
                {43520, 56486, 14384, "Gilbrecht the Shifty", id=99763},
                {9223, 58696, 15784, "Voltz Reifsneider", id=99765},
            },
            [103] = {
                {54312, 46184, 13744, "Aesa", id=99775},
                {19467, 62935, 13368, "Jonas Longlegs", id=99447},
                {60316, 3406, 14317, "Kristrun", id=6917},
            },
            [105] = {
                {29326, 24039, 13577, "Casimir Grunenwald", id=99318},
                {16312, 49779, 13432, "Detlef Fleischer", id=99772},
                {13177, 56862, 14568, "Larus Icewolf", id=99773},
            },
            [106] = {
                {33045, 18957, 4736, "Genevieve Labouche", id=3529},
                {19681, 27599, 5318, "Pala Larussdotr", id=1538},
            },
            [107] = {
                {31161, 25552, 4622, "Abbie Baker", id=98916},
                {52415, 1463, 4760, "Letty Schaffer", id=123511},
                {49558, 51352, 5624, "Roz Eisenbauer", id=99761},
            },
            [108] = {
                {44732, 43365, 9136, "Ewald Riese", id=98919},
                {61612, 10896, 7592, "Hugo Boehm", id=99440},
            },
            [109] = {
                {19389, 16895, 21188, "Cedred Kaltenbach", id=99778},
                {10319, 34052, 15958, "Weldon Dagneau", id=99779},
            },
            [110] = {
                {6929, 3792, 16416, "Herman Krausnick", id=6175},
            },
            [162] = {
                {19038, 36262, 12342, "Erich Mehler", id=902},
                {26537, 35369, 12601, "Erwin Kruger", id=920},
                {24052, 32001, 12589, "Herman Krausnick", id=6175},
                {19034, 36646, 12342, "Kirsa Winkel", id=903},
                {26426, 31770, 12575, "Morena von Hoffe", id=799},
            },
            [191] = {
                {59670, 46918, 10266, "Archeologist Bergmann", id=93636},
            },
            [200] = {
                {48105, 13566, 8122, "Bursar Goldfen", id=32592},
                {43525, 27874, 7066, "Torolis Everweb", id=2350},
            },
            [201] = {
                {51645, 41917, 7160, "Fandrerelle Youngstar", id=5772},
                {39120, 14070, 5976, "Genenfir Whitereed", id=3089},
                {58445, 12142, 5904, "Marsonthan Greendale", id=3103},
            },
            [202] = {
                {44115, 34141, 6624, "Astsothan Blackcairn", id=35326},
                {27115, 9074, 8928, "Errellan Bluefeather", id=179},
                {60707, 9352, 11368, "Gethaldrir Gladshore", id=5855},
            },
            [203] = {
                {48804, 51149, 13304, "Mellion Coolwater", id=40359},
                {16445, 51008, 14368, "Vivandrel Strongarrow", id=40372},
            },
            [205] = {
                {2983, 54093, 11448, "Galdarbaen Soaringsun", id=1069},
                {46338, 22077, 6440, "Gwylrion Brightorchard", id=1938},
                {61505, 20299, 5120, "Hasfenlir Brightcrown", id=5485},
                {6683, 47393, 9272, "Telrilbrin Whitetor", id=296},
            },
            [206] = {
                {53045, 32460, 7776, "Aelrillelle Truefriend", id=2851},
                {52471, 1546, 4976, "Krysbaine Ashdale", id=1427},
            },
            [207] = {
                {53048, 10615, 7481, "Argralin Goodwood", id=3941},
                {42810, 42292, 7624, "Geseteal Longleap", id=4150},
            },
            [208] = {
                {52743, 4102, 8360, "Avensir Swifthand", id=36162},
                {55984, 44137, 9328, "Riannethi Strongtower", id=36800},
            },
            [209] = {
                {19561, 19898, 6110, "Banarlin Puresky", id=7998},
                {61216, 12985, 4672, "Iysolir Swiftbow", id=1582},
            },
        },
        [2] = {
            [1] = {
                {20024, 7964, 5792, "Qog the Waaaghless", id=99737},
            },
            [2] = {
                {16141, 5796, 6936, "Gobgut", id=99676},
            },
            [3] = {
                {9235, 14139, 10527, "Stoneneck", id=5803},
                {20551, 36197, 10000, "Suggskull", id=1702},
            },
            [5] = {
                {10732, 41625, 10656, "Crot Headstomper", id=7492},
                {12204, 61450, 9632, "Gurgrok", id=6640},
                {57973, 44333, 11064, "Urug the Mangler", id=722},
            },
            [6] = {
                {58765, 39103, 6904, "Wogghamouth", id=3},
            },
            [7] = {
                {28311, 18540, 4373, "Gaptoof Toecleaver", id=123513},
                {32161, 60545, 5259, "Gritgob Ratripper", id=99671},
                {9161, 30725, 4250, "Gulm", id=99674},
                {56432, 26695, 4400, "Gutpoker", id=99673},
            },
            [8] = {
                {31212, 35619, 5540, "Rorz", id=3689},
                {47702, 26423, 5034, "Sakgulp Elfripper", id=34540},
                {4529, 52258, 5114, "Slimemug", id=99677},
                {31196, 59444, 8262, "Vrugar", id=35521},
            },
            [9] = {
                {41497, 33002, 14552, "Grabsack Onefang", id=7700},
                {52184, 57428, 10013, "Hokulk", id=38801},
                {40464, 38828, 11706, "Morrunt", id=123535},
            },
            [11] = {
                {3286, 25472, 6976, "Bognog", id=99666},
                {30806, 51582, 6234, "Lootboy Skrunk", id=32596},
                {16305, 54023, 6120, "Nuguk", id=99664},
            },
            [61] = {
                {21912, 30162, 10830, "Klepta Pikpoks", id=1004037},
                {38525, 27649, 10297, "Pikit Gudnow", id=1004191},
            },
            [100] = {
                {35573, 31891, 5247, "Abjorn Bladerender", id=333},
            },
            [101] = {
                {58217, 16664, 9000, "Brakk the Eyed", id=4996},
                {13144, 62668, 5526, "Kolr the Pillager", id=2304},
                {40677, 38467, 4272, "Varr Cowardslayer", id=2923},
            },
            [102] = {
                {37099, 32164, 17888, "Bjorok the Silent", id=35046},
                {49663, 20824, 17112, "Dalla Metalrender", id=34377},
            },
            [103] = {
                {3450, 6738, 17168, "Dyrfina Cauldron Keeper", id=1453},
                {12665, 46921, 14392, "Lathaena Bladetwister", id=6245},
            },
            [105] = {
                {5401, 10710, 15124, "Orhalla the Fortunate", id=14483},
                {49606, 7395, 16912, "Pyra Hoardbringer", id=6754},
                {44865, 49338, 15992, "Yrisa the Ghastly", id=420},
            },
            [106] = {
                {41155, 1020, 4792, "Agnar Fleshspoil", id=358},
                {56945, 19930, 7012, "Galinn Darkcry", id=2242},
            },
            [107] = {
                {9961, 26623, 5056, "Mottul Leenvars", id=2250},
                {53605, 12710, 5163, "Odgeirr Bloodrobe", id=573},
            },
            [108] = {
                {16039, 3012, 11360, "Asta the Corrupt", id=34838},
                {42938, 5892, 10992, "Birna Fleshvine", id=35048},
                {2083, 30002, 7030, "Executor Norst", id=99435},
            },
            [109] = {
                {45961, 34812, 17472, "Adakan Redsoul", id=3734},
                {48885, 8172, 16400, "Eony the Unforgiven", id=7919},
                {35036, 52863, 16368, "Porvia the Bender", id=6656},
            },
            [161] = {
                {29485, 35460, 16874, "Alerian the Flayer", id=729},
                {31175, 38565, 16865, "Bratfaz", id=1729},
                {24473, 37679, 17177, "Hallbjorn Ulfirson", id=1189},
            },
            [191] = {
                {56803, 9019, 10304, "Archeologist Sveinn Ravensight", id=93656},
            },
            [200] = {
                {12849, 32619, 7756, "Akulath Xarl", id=2086},
                {15105, 6297, 4623, "Ceria Illsith", id=206},
                {10855, 19953, 7986, "Keeper Vantrek", id=32601},
                {12309, 51806, 9066, "Ortain Direblade", id=2175},
            },
            [201] = {
                {35936, 9406, 5784, "Bradas Coldtouch", id=2656},
                {17203, 37522, 6488, "Ereradi Woundcarver", id=2825},
                {3288, 11140, 5440, "Golamus Emberthief", id=2732},
            },
            [202] = {
                {7019, 45472, 4232, "Kodez Icetracker", id=4273},
                {5591, 9352, 3848, "Rekamar Frostjackal", id=7292},
                {24026, 22321, 6200, "Udlel Scarmaker", id=4819},
            },
            [203] = {
                {46034, 6837, 3776, "Kilikir Fangdagger", id=1516},
                {2730, 23521, 5928, "Sicerom Cursehunter", id=1505},
            },
            [205] = {
                {25900, 16607, 4513, "Malezac Woundmaker", id=38268},
                {541, 12960, 4092, "Otaracus Bloodrain", id=7696},
                {53354, 47766, 10128, "Ralzus Quicklash", id=7911},
            },
            [206] = {
                {20792, 26476, 10072, "Neldammu Grimchant", id=2522},
            },
            [207] = {
                {6830, 8564, 6533, "Irixarir Poisontaker", id=3776},
                {14608, 36279, 6464, "Xilor Cavedance", id=5415},
            },
            [208] = {
                {9870, 5667, 4192, "Daxanas Darkdragon", id=4042},
                {8846, 35363, 3792, "Iturura Grimblade", id=36307},
            },
            [209] = {
                {1710, 55623, 7216, "Dezil Ebonwight", id=5964},
                {19856, 45259, 6224, "Orekar Blacklion", id=1031},
                {42469, 45260, 5376, "Vyfe Whiteye", id=41279},
            },
        },
    },
    ["B"] = { -- Personal bankers
        [1] = {
            [62] = {
                {25483, 31708, 10846, "Banker Galkaraz", id=1003473},
                {25952, 31701, 10846, "Banker Grimsson", id=1003466},
            },
            [110] = {
                {4997, 3286, 16776, "Banker Raulyn", id=9198},
            },
            [162] = {
                {26496, 41765, 13274, "Banker Eckert", id=1426},
                {26384, 41892, 13274, "Banker Gretchen", id=1662},
                {21803, 37871, 12375, "Banker Raulyn", id=9198},
                {21972, 38193, 12375, "Banker Sela", id=3167},
            },
        },
        [2] = {
            [61] = {
                {40642, 28247, 10176, "Banker Horwut", id=1004181},
                {40611, 28745, 10176, "Banker Skargit", id=1004180},
            },
            [104] = {
                {6655, 49773, 19080, "Keeper Bloodborn", id=6989},
            },
            [161] = {
                {27834, 43203, 17017, "Keeper Bloodborn", id=6989},
                {19505, 37828, 17177, "Keeper Runebender", id=2396},
                {33352, 35048, 16937, "Keeper Soulblight", id=3376},
            },
        },
    },
    ["C"] = { -- Career trainers
        [1] = {
            [1] = {
                {32873, 32087, 3796, "Oathbearer Veteran", id=9000108, role="Fangbreaka Swamp", title="Career Trainer", keep=2},
            },
            [2] = {
                {20441, 41230, 5188, "Oathbearer Veteran", id=9000108, role="Thickmuck Pit", title="Career Trainer", keep=4},
            },
            [3] = {
                {46329, 53670, 7042, "Oathbearer Veteran", id=9000108, role="Badmoon Hole", title="Career Trainer", keep=10},
                {27489, 20385, 8777, "Oathbearer Veteran", id=9000108, role="Ironskin Skar", title="Career Trainer", keep=9},
            },
            [4] = {
                {33941, 7185, 8228, "Oathbearer Siege Trainer", id=9000011, role="Fortress", title="Career Trainer"},
            },
            [5] = {
                {37794, 35374, 13072, "Oathbearer Veteran", id=9000108, role="Bloodfist Rock", title="Career Trainer", keep=7},
                {2357, 35128, 13024, "Oathbearer Veteran", id=9000108, role="Karak Karag", title="Career Trainer", keep=8},
            },
            [6] = {
                {20240, 43760, 8746, "Morradok Rugnisson", id=50},
                {35813, 37330, 7012, "Thoragrim Blackpick", id=597},
                {45248, 31477, 7344, "Zarnir Daemoncrusher", id=596},
            },
            [7] = {
                {31574, 35922, 7200, "Oathbearer Veteran", id=9000108, role="Dok Karaz", title="Career Trainer", keep=1},
            },
            [8] = {
                {2652, 16204, 10784, "Oathbearer Veteran", id=9000108, role="Gnol Baraz", title="Career Trainer", keep=3},
            },
            [9] = {
                {45698, 18688, 11070, "Oathbearer Veteran", id=9000108, role="Karaz Drengi", title="Career Trainer", keep=5},
                {34450, 46692, 10415, "Oathbearer Veteran", id=9000108, role="Kazad Dammaz", title="Career Trainer", keep=6},
            },
            [10] = {
                {30210, 54461, 13718, "Oathbearer Siege Trainer", id=9000011, role="Fortress", title="Career Trainer"},
            },
            [11] = {
                {44261, 16665, 7424, "Ali the Wise", id=2155},
                {7527, 24859, 6976, "Grogana Morinsdotr", id=2142},
            },
            [62] = {
                {26006, 37086, 10969, "Rokk Delvurinaz", id=1003491},
                {31165, 38664, 10951, "Vanya Halkraz", id=1003493},
                {6498, 20676, 29472, "Zengi Slendergrip", id=1003160},
            },
            [100] = {
                {54997, 59069, 5832, "Esmarelda Fleischer", id=9192},
            },
            [101] = {
                {2305, 56495, 7998, "Griffon Veteran", id=9000107, role="Stonetroll Keep", title="Career Trainer", keep=12},
            },
            [102] = {
                {4547, 56330, 16001, "Griffon Veteran", id=9000107, role="Stoneclaw Castle", title="Career Trainer", keep=14},
            },
            [103] = {
                {38613, 42788, 15124, "Griffon Veteran", id=9000107, role="Charon's Citadel", title="Career Trainer", keep=20},
                {31645, 9172, 14363, "Griffon Veteran", id=9000107, role="Zimmeron's Hold", title="Career Trainer", keep=19},
            },
            [104] = {
                {19617, 64760, 13128, "Griffon Siege Trainer", id=9000012, role="Fortress", title="Career Trainer"},
            },
            [105] = {
                {35373, 11610, 15438, "Griffon Veteran", id=9000107, role="Garrison of Skulls", title="Career Trainer", keep=18},
                {36891, 63171, 16758, "Griffon Veteran", id=9000107, role="Southern Garrison", title="Career Trainer", keep=17},
            },
            [106] = {
                {32774, 18982, 4736, "Beth Thalberg", id=672},
                {25276, 54380, 7776, "Elsa Schmidt", id=132},
                {21608, 26481, 5176, "Hildebrande Lang", id=682},
            },
            [107] = {
                {39479, 3660, 5775, "Griffon Veteran", id=9000107, role="Mandred's Hold", title="Career Trainer", keep=11},
            },
            [108] = {
                {38123, 7166, 13235, "Griffon Veteran", id=9000107, role="Passwatch Castle", title="Career Trainer", keep=13},
            },
            [109] = {
                {22961, 59640, 17260, "Griffon Veteran", id=9000107, role="Morr's Repose", title="Career Trainer", keep=16},
                {30849, 26889, 19787, "Griffon Veteran", id=9000107, role="Wilhelm's Fist", title="Career Trainer", keep=15},
            },
            [110] = {
                {5194, 3084, 16774, "Trainer Arno", id=900},
                {4934, 3408, 16776, "Trainer Eduardt", id=99797},
                {21799, 16571, 17478, "Griffon Siege Trainer", id=9000012, role="Fortress", title="Career Trainer"},
            },
            [162] = {
                {15219, 38058, 12572, "Trainer Arno", id=900},
                {15653, 38493, 12572, "Trainer Eduardt", id=99797},
                {19740, 48756, 13734, "Trainer Eduardt", id=99797},
            },
            [191] = {
                {60584, 44388, 10248, "Thoral Breezedancer", id=93570},
            },
            [200] = {
                {47942, 14265, 8122, "Aedolaen", id=188},
                {43371, 8627, 7772, "Eliryel Sorrowblade", id=2330},
                {47851, 13661, 8114, "Eloisie Machholt", id=193},
                {44035, 26332, 7066, "Hadhil Birchwater", id=1389},
                {40259, 3866, 8328, "Lyndriel Flameleaf", id=62},
            },
            [201] = {
                {33297, 48569, 7086, "Shining Veteran", id=9000106, role="Spite's Reach", title="Career Trainer", keep=22},
            },
            [202] = {
                {29381, 54285, 5212, "Shining Veteran", id=9000106, role="Ghrond's Sacristy", title="Career Trainer", keep=24},
            },
            [203] = {
                {2237, 31590, 7321, "Shining Veteran", id=9000106, role="Hatred's Way", title="Career Trainer", keep=29},
                {45019, 31903, 9498, "Shining Veteran", id=9000106, role="Wrath's Resolve", title="Career Trainer", keep=30},
            },
            [204] = {
                {62430, 32206, 6201, "Shining Siege Trainer", id=9000015, role="Fortress", title="Career Trainer"},
            },
            [205] = {
                {37755, 30482, 12661, "Shining Veteran", id=9000106, role="Covenant of Flame", title="Career Trainer", keep=27},
                {18730, 31447, 9249, "Shining Veteran", id=9000106, role="Drakebreaker's Scourge", title="Career Trainer", keep=28},
            },
            [206] = {
                {52231, 958, 4976, "Narnael Fallenlore", id=2409},
                {52901, 32705, 7776, "Sunael Shadowhelm", id=2804},
            },
            [207] = {
                {34235, 34078, 6859, "Shining Veteran", id=9000106, role="Cascades of Thunder", title="Career Trainer", keep=21},
            },
            [208] = {
                {17150, 15659, 5584, "Shining Veteran", id=9000106, role="The Well of Qhaysh", title="Career Trainer", keep=23},
            },
            [209] = {
                {54595, 34442, 6766, "Shining Veteran", id=9000106, role="Arbor of Light", title="Career Trainer", keep=25},
                {17002, 38219, 8332, "Shining Veteran", id=9000106, role="Pillars of Remembrance", title="Career Trainer", keep=26},
            },
            [210] = {
                {14352, 32636, 8976, "Shining Siege Trainer", id=9000015, role="Fortress", title="Career Trainer"},
            },
            [413] = {
                {46435, 21536, 8674, "Theobald Klemm", id=2005011},
            },
        },
        [2] = {
            [1] = {
                {32873, 32087, 3796, "Bloody Sun Veteran", id=9000105, role="Fangbreaka Swamp", title="Career Trainer", keep=2},
            },
            [2] = {
                {20441, 41230, 5188, "Bloody Sun Veteran", id=9000105, role="Thickmuck Pit", title="Career Trainer", keep=4},
            },
            [3] = {
                {46329, 53670, 7042, "Bloody Sun Veteran", id=9000105, role="Badmoon Hole", title="Career Trainer", keep=10},
                {27489, 20385, 8777, "Bloody Sun Veteran", id=9000105, role="Ironskin Skar", title="Career Trainer", keep=9},
            },
            [4] = {
                {30913, 16479, 10498, "Bloody Sun Siege Trainer", id=9000010, role="Fortress", title="Career Trainer"},
            },
            [5] = {
                {37794, 35374, 13072, "Bloody Sun Veteran", id=9000105, role="Bloodfist Rock", title="Career Trainer", keep=7},
                {2357, 35128, 13024, "Bloody Sun Veteran", id=9000105, role="Karak Karag", title="Career Trainer", keep=8},
            },
            [6] = {
                {58548, 38321, 6934, "Rotbog", id=7},
            },
            [7] = {
                {31574, 35922, 7200, "Bloody Sun Veteran", id=9000105, role="Dok Karaz", title="Career Trainer", keep=1},
            },
            [8] = {
                {2652, 16204, 10784, "Bloody Sun Veteran", id=9000105, role="Gnol Baraz", title="Career Trainer", keep=3},
            },
            [9] = {
                {45698, 18688, 11070, "Bloody Sun Veteran", id=9000105, role="Karaz Drengi", title="Career Trainer", keep=5},
                {34450, 46692, 10415, "Bloody Sun Veteran", id=9000105, role="Kazad Dammaz", title="Career Trainer", keep=6},
            },
            [10] = {
                {24741, 63437, 11808, "Bloody Sun Siege Trainer", id=9000010, role="Fortress", title="Career Trainer"},
            },
            [11] = {
                {32400, 53900, 6400, "Badgut", id=92},
                {16429, 54663, 6128, "Narstub da Mangla", id=311},
                {40036, 52451, 6866, "Sogsnag Grubsnout", id=74},
                {3726, 26824, 7105, "Uggrot Bonebreaka", id=255},
            },
            [61] = {
                {23616, 32026, 14036, "Kriskros", id=1004039},
                {20906, 24980, 11650, "Lupnig Onetoof", id=1004055},
                {34134, 16095, 10031, "Olbad Bloodnails", id=1004229},
            },
            [100] = {
                {33429, 13190, 6528, "Egill Wolfmaw", id=20},
                {36663, 32962, 5224, "Hinrik the Scarred", id=1629},
                {37548, 8703, 7696, "Oskar Hredricson", id=201},
            },
            [101] = {
                {2305, 56495, 7998, "Raven Host Veteran", id=9000104, role="Stonetroll Keep", title="Career Trainer", keep=12},
            },
            [102] = {
                {4547, 56330, 16001, "Raven Host Veteran", id=9000104, role="Stoneclaw Castle", title="Career Trainer", keep=14},
            },
            [103] = {
                {38613, 42788, 15124, "Raven Host Veteran", id=9000104, role="Charon's Citadel", title="Career Trainer", keep=20},
                {31645, 9172, 14363, "Raven Host Veteran", id=9000104, role="Zimmeron's Hold", title="Career Trainer", keep=19},
            },
            [104] = {
                {6987, 49213, 19103, "Finno Shimmafoot", id=1727},
                {6372, 49506, 19083, "Seer Uresha", id=1351},
                {20731, 52346, 16057, "Raven Host Siege Trainer", id=9000013, role="Fortress", title="Career Trainer"},
            },
            [105] = {
                {35373, 11610, 15438, "Raven Host Veteran", id=9000104, role="Garrison of Skulls", title="Career Trainer", keep=18},
                {36891, 63171, 16758, "Raven Host Veteran", id=9000104, role="Southern Garrison", title="Career Trainer", keep=17},
            },
            [106] = {
                {40883, 856, 4784, "Fridrik Porson", id=359},
                {58153, 20630, 6984, "Lilja Winterbrow", id=2189},
            },
            [107] = {
                {39479, 3660, 5775, "Raven Host Veteran", id=9000104, role="Mandred's Hold", title="Career Trainer", keep=11},
            },
            [108] = {
                {38123, 7166, 13235, "Raven Host Veteran", id=9000104, role="Passwatch Castle", title="Career Trainer", keep=13},
            },
            [109] = {
                {22961, 59640, 17260, "Raven Host Veteran", id=9000104, role="Morr's Repose", title="Career Trainer", keep=16},
                {30849, 26889, 19787, "Raven Host Veteran", id=9000104, role="Wilhelm's Fist", title="Career Trainer", keep=15},
            },
            [110] = {
                {22198, 2199, 17095, "Raven Host Siege Trainer", id=9000013, role="Fortress", title="Career Trainer"},
            },
            [161] = {
                {21855, 36324, 17192, "Finno Shimmafoot", id=1727},
                {23348, 37808, 17191, "Seer Uresha", id=1351},
                {29095, 53535, 17363, "Seer Uresha", id=1351},
                {42002, 35387, 15321, "Seer Uresha", id=1351},
            },
            [191] = {
                {58308, 8527, 10328, "Morkurl Wristbreaker", id=93661},
            },
            [200] = {
                {5404, 11362, 8442, "Avathel Hrathek", id=242},
                {12134, 20763, 7970, "Aviruxer Vilewing", id=2065},
                {12229, 32322, 7756, "Kaelryn Firstkin", id=1415},
                {14777, 6614, 4613, "Kovus Drakeblade", id=211},
                {13450, 51639, 9058, "Verys Widowmaker", id=2183},
            },
            [201] = {
                {33297, 48569, 7086, "Uthorin Veteran", id=9000103, role="Spite's Reach", title="Career Trainer", keep=22},
            },
            [202] = {
                {29381, 54285, 5212, "Uthorin Veteran", id=9000103, role="Ghrond's Sacristy", title="Career Trainer", keep=24},
            },
            [203] = {
                {2237, 31590, 7321, "Uthorin Veteran", id=9000103, role="Hatred's Way", title="Career Trainer", keep=29},
                {45019, 31903, 9498, "Uthorin Veteran", id=9000103, role="Wrath's Resolve", title="Career Trainer", keep=30},
            },
            [204] = {
                {48954, 29798, 10511, "Uthorin Siege Trainer", id=9000014, role="Fortress", title="Career Trainer"},
            },
            [205] = {
                {37755, 30482, 12661, "Uthorin Veteran", id=9000103, role="Covenant of Flame", title="Career Trainer", keep=27},
                {18730, 31447, 9249, "Uthorin Veteran", id=9000103, role="Drakebreaker's Scourge", title="Career Trainer", keep=28},
            },
            [206] = {
                {18863, 24975, 10056, "Byrelia Palefire", id=2498},
            },
            [207] = {
                {34235, 34078, 6859, "Uthorin Veteran", id=9000103, role="Cascades of Thunder", title="Career Trainer", keep=21},
            },
            [208] = {
                {17150, 15659, 5584, "Uthorin Veteran", id=9000103, role="The Well of Qhaysh", title="Career Trainer", keep=23},
            },
            [209] = {
                {54595, 34442, 6766, "Uthorin Veteran", id=9000103, role="Arbor of Light", title="Career Trainer", keep=25},
                {17002, 38219, 8332, "Uthorin Veteran", id=9000103, role="Pillars of Remembrance", title="Career Trainer", keep=26},
            },
            [210] = {
                {3848, 34579, 6110, "Uthorin Siege Trainer", id=9000014, role="Fortress", title="Career Trainer"},
            },
            [413] = {
                {40176, 22645, 8673, "Dazygvel Flameforce", id=2005008},
            },
        },
    },
    ["D"] = { -- Siege weapon merchants
        [1] = {
            [1] = {
                {32919, 32373, 3795, "Oathbearer Siege-Master", id=1000138, role="Fangbreaka Swamp", title="Siege Weapon Merchant", keep=2},
                {38204, 42304, 4600, "Oathbearer Siege-Master", id=1000138, role="Warcamp", title="Siege Weapon Merchant"},
            },
            [2] = {
                {20363, 43795, 4488, "Oathbearer Siege-Master", id=1000138, role="Thickmuck Pit", title="Siege Weapon Merchant", keep=4},
                {20689, 41417, 5187, "Oathbearer Siege-Master", id=1000138, role="Thickmuck Pit", title="Siege Weapon Merchant", keep=4},
                {14235, 34834, 5360, "Oathbearer Siege-Master", id=1000138, role="Warcamp", title="Siege Weapon Merchant"},
            },
            [3] = {
                {42924, 53481, 6038, "Oathbearer Siege-Master", id=1000138, role="Badmoon Hole", title="Siege Weapon Merchant", keep=10},
                {46185, 53883, 7041, "Oathbearer Siege-Master", id=1000138, role="Badmoon Hole", title="Siege Weapon Merchant", keep=10},
                {25704, 18812, 8282, "Oathbearer Siege-Master", id=1000138, role="Ironskin Skar", title="Siege Weapon Merchant", keep=9},
                {27217, 20439, 8777, "Oathbearer Siege-Master", id=1000138, role="Ironskin Skar", title="Siege Weapon Merchant", keep=9},
                {44628, 7697, 9938, "Oathbearer Siege-Master", id=1000138, role="Warcamp", title="Siege Weapon Merchant"},
            },
            [5] = {
                {33264, 35281, 11947, "Oathbearer Siege-Master", id=1000138, role="Bloodfist Rock", title="Siege Weapon Merchant", keep=7},
                {37617, 35592, 13071, "Oathbearer Siege-Master", id=1000138, role="Bloodfist Rock", title="Siege Weapon Merchant", keep=7},
                {2535, 34919, 13024, "Oathbearer Siege-Master", id=1000138, role="Karak Karag", title="Siege Weapon Merchant", keep=8},
                {6025, 34732, 12535, "Oathbearer Siege-Master", id=1000138, role="Karak Karag", title="Siege Weapon Merchant", keep=8},
                {36458, 7084, 9760, "Oathbearer Siege-Master", id=1000138, role="Warcamp", title="Siege Weapon Merchant"},
            },
            [7] = {
                {31620, 36158, 7200, "Oathbearer Siege-Master", id=1000138, role="Dok Karaz", title="Siege Weapon Merchant", keep=1},
                {22569, 42948, 5191, "Oathbearer Siege-Master", id=1000138, role="Warcamp", title="Siege Weapon Merchant"},
            },
            [8] = {
                {2875, 16044, 10784, "Oathbearer Siege-Master", id=1000138, role="Gnol Baraz", title="Siege Weapon Merchant", keep=3},
                {9059, 15490, 8965, "Oathbearer Siege-Master", id=1000138, role="Gnol Baraz", title="Siege Weapon Merchant", keep=3},
                {34358, 22922, 7400, "Oathbearer Siege-Master", id=1000138, role="Warcamp", title="Siege Weapon Merchant"},
            },
            [9] = {
                {42400, 18680, 10417, "Oathbearer Siege-Master", id=1000138, role="Karaz Drengi", title="Siege Weapon Merchant", keep=5},
                {45516, 18869, 11070, "Oathbearer Siege-Master", id=1000138, role="Karaz Drengi", title="Siege Weapon Merchant", keep=5},
                {31517, 48305, 9777, "Oathbearer Siege-Master", id=1000138, role="Kazad Dammaz", title="Siege Weapon Merchant", keep=6},
                {34350, 46926, 10415, "Oathbearer Siege-Master", id=1000138, role="Kazad Dammaz", title="Siege Weapon Merchant", keep=6},
                {28384, 5931, 11606, "Oathbearer Siege-Master", id=1000138, role="Warcamp", title="Siege Weapon Merchant"},
            },
            [101] = {
                {2480, 56322, 7998, "Griffon Siege-Master", id=1000140, role="Stonetroll Keep", title="Siege Weapon Merchant", keep=12},
                {40479, 60970, 4136, "Griffon Siege-Master", id=1000140, role="Warcamp", title="Siege Weapon Merchant"},
            },
            [102] = {
                {4568, 58872, 15456, "Griffon Siege-Master", id=1000140, role="Stoneclaw Castle", title="Siege Weapon Merchant", keep=14},
                {4659, 56542, 16001, "Griffon Siege-Master", id=1000140, role="Stoneclaw Castle", title="Siege Weapon Merchant", keep=14},
                {34318, 56562, 14182, "Griffon Siege-Master", id=1000140, role="Warcamp", title="Siege Weapon Merchant"},
            },
            [103] = {
                {37516, 46620, 14140, "Griffon Siege-Master", id=1000140, role="Charon's Citadel", title="Siege Weapon Merchant", keep=20},
                {38784, 42978, 15124, "Griffon Siege-Master", id=1000140, role="Charon's Citadel", title="Siege Weapon Merchant", keep=20},
                {45825, 36991, 14832, "Griffon Siege-Master", id=1000140, role="Warcamp", title="Siege Weapon Merchant"},
                {31812, 9256, 14363, "Griffon Siege-Master", id=1000140, role="Zimmeron's Hold", title="Siege Weapon Merchant", keep=19},
                {32056, 13597, 13332, "Griffon Siege-Master", id=1000140, role="Zimmeron's Hold", title="Siege Weapon Merchant", keep=19},
            },
            [105] = {
                {35151, 13842, 14999, "Griffon Siege-Master", id=1000140, role="Garrison of Skulls", title="Siege Weapon Merchant", keep=18},
                {35499, 11774, 15438, "Griffon Siege-Master", id=1000140, role="Garrison of Skulls", title="Siege Weapon Merchant", keep=18},
                {36940, 62905, 16758, "Griffon Siege-Master", id=1000140, role="Southern Garrison", title="Siege Weapon Merchant", keep=17},
                {39055, 62096, 16379, "Griffon Siege-Master", id=1000140, role="Southern Garrison", title="Siege Weapon Merchant", keep=17},
                {18379, 36453, 14052, "Griffon Siege-Master", id=1000140, role="Warcamp", title="Siege Weapon Merchant"},
            },
            [107] = {
                {39736, 3842, 5775, "Griffon Siege-Master", id=1000140, role="Mandred's Hold", title="Siege Weapon Merchant", keep=11},
            },
            [108] = {
                {34055, 7897, 12271, "Griffon Siege-Master", id=1000140, role="Passwatch Castle", title="Siege Weapon Merchant", keep=13},
                {38051, 7496, 13235, "Griffon Siege-Master", id=1000140, role="Passwatch Castle", title="Siege Weapon Merchant", keep=13},
            },
            [109] = {
                {21749, 56655, 16494, "Griffon Siege-Master", id=1000140, role="Morr's Repose", title="Siege Weapon Merchant", keep=16},
                {22776, 59427, 17260, "Griffon Siege-Master", id=1000140, role="Morr's Repose", title="Siege Weapon Merchant", keep=16},
                {25585, 13002, 17128, "Griffon Siege-Master", id=1000140, role="Warcamp", title="Siege Weapon Merchant"},
                {30193, 24394, 18341, "Griffon Siege-Master", id=1000140, role="Wilhelm's Fist", title="Siege Weapon Merchant", keep=15},
                {30977, 27167, 19787, "Griffon Siege-Master", id=1000140, role="Wilhelm's Fist", title="Siege Weapon Merchant", keep=15},
            },
            [201] = {
                {33221, 48395, 7086, "Shining Siege-Master", id=1000142, role="Spite's Reach", title="Siege Weapon Merchant", keep=22},
                {46163, 42311, 6452, "Shining Siege-Master", id=1000142, role="Warcamp", title="Siege Weapon Merchant"},
            },
            [202] = {
                {29049, 56410, 4821, "Shining Siege-Master", id=1000142, role="Ghrond's Sacristy", title="Siege Weapon Merchant", keep=24},
                {29386, 54105, 5212, "Shining Siege-Master", id=1000142, role="Ghrond's Sacristy", title="Siege Weapon Merchant", keep=24},
                {41297, 55490, 4988, "Shining Siege-Master", id=1000142, role="Warcamp", title="Siege Weapon Merchant"},
            },
            [203] = {
                {2058, 31589, 7321, "Shining Siege-Master", id=1000142, role="Hatred's Way", title="Siege Weapon Merchant", keep=29},
                {4528, 31388, 6510, "Shining Siege-Master", id=1000142, role="Hatred's Way", title="Siege Weapon Merchant", keep=29},
                {29116, 40550, 9928, "Shining Siege-Master", id=1000142, role="Warcamp", title="Siege Weapon Merchant"},
                {44846, 31940, 9498, "Shining Siege-Master", id=1000142, role="Wrath's Resolve", title="Siege Weapon Merchant", keep=30},
                {48679, 31633, 8519, "Shining Siege-Master", id=1000142, role="Wrath's Resolve", title="Siege Weapon Merchant", keep=30},
            },
            [205] = {
                {35924, 32473, 12004, "Shining Siege-Master", id=1000142, role="Covenant of Flame", title="Siege Weapon Merchant", keep=27},
                {37796, 30302, 12661, "Shining Siege-Master", id=1000142, role="Covenant of Flame", title="Siege Weapon Merchant", keep=27},
                {17103, 33406, 8706, "Shining Siege-Master", id=1000142, role="Drakebreaker's Scourge", title="Siege Weapon Merchant", keep=28},
                {18829, 31300, 9249, "Shining Siege-Master", id=1000142, role="Drakebreaker's Scourge", title="Siege Weapon Merchant", keep=28},
                {1407, 25829, 4832, "Shining Siege-Master", id=1000142, role="Warcamp", title="Siege Weapon Merchant"},
            },
            [207] = {
                {34286, 34257, 6859, "Shining Siege-Master", id=1000142, role="Cascades of Thunder", title="Siege Weapon Merchant", keep=21},
            },
            [208] = {
                {17104, 15825, 5584, "Shining Siege-Master", id=1000142, role="The Well of Qhaysh", title="Siege Weapon Merchant", keep=23},
                {18961, 13811, 4826, "Shining Siege-Master", id=1000142, role="The Well of Qhaysh", title="Siege Weapon Merchant", keep=23},
            },
            [209] = {
                {50917, 34163, 5782, "Shining Siege-Master", id=1000142, role="Arbor of Light", title="Siege Weapon Merchant", keep=25},
                {54755, 34377, 6766, "Shining Siege-Master", id=1000142, role="Arbor of Light", title="Siege Weapon Merchant", keep=25},
                {14452, 36409, 7146, "Shining Siege-Master", id=1000142, role="Pillars of Remembrance", title="Siege Weapon Merchant", keep=26},
                {17121, 38352, 8332, "Shining Siege-Master", id=1000142, role="Pillars of Remembrance", title="Siege Weapon Merchant", keep=26},
                {36293, 27587, 5360, "Shining Siege-Master", id=1000142, role="Warcamp", title="Siege Weapon Merchant"},
            },
        },
        [2] = {
            [1] = {
                {32919, 32373, 3795, "Bloody Sun Siege-Master", id=1000139, role="Fangbreaka Swamp", title="Siege Weapon Merchant", keep=2},
                {26286, 26159, 6197, "Bloody Sun Siege-Master", id=1000139, role="Warcamp", title="Siege Weapon Merchant"},
            },
            [2] = {
                {20363, 43795, 4488, "Bloody Sun Siege-Master", id=1000139, role="Thickmuck Pit", title="Siege Weapon Merchant", keep=4},
                {20689, 41417, 5187, "Bloody Sun Siege-Master", id=1000139, role="Thickmuck Pit", title="Siege Weapon Merchant", keep=4},
                {45203, 45165, 4176, "Bloody Sun Siege-Master", id=1000139, role="Warcamp", title="Siege Weapon Merchant"},
            },
            [3] = {
                {42924, 53481, 6038, "Bloody Sun Siege-Master", id=1000139, role="Badmoon Hole", title="Siege Weapon Merchant", keep=10},
                {46185, 53883, 7041, "Bloody Sun Siege-Master", id=1000139, role="Badmoon Hole", title="Siege Weapon Merchant", keep=10},
                {25704, 18812, 8282, "Bloody Sun Siege-Master", id=1000139, role="Ironskin Skar", title="Siege Weapon Merchant", keep=9},
                {27217, 20439, 8777, "Bloody Sun Siege-Master", id=1000139, role="Ironskin Skar", title="Siege Weapon Merchant", keep=9},
                {16050, 59163, 9456, "Bloody Sun Siege-Master", id=1000139, role="Warcamp", title="Siege Weapon Merchant"},
            },
            [5] = {
                {33264, 35281, 11947, "Bloody Sun Siege-Master", id=1000139, role="Bloodfist Rock", title="Siege Weapon Merchant", keep=7},
                {37617, 35592, 13071, "Bloody Sun Siege-Master", id=1000139, role="Bloodfist Rock", title="Siege Weapon Merchant", keep=7},
                {2535, 34919, 13024, "Bloody Sun Siege-Master", id=1000139, role="Karak Karag", title="Siege Weapon Merchant", keep=8},
                {6025, 34732, 12535, "Bloody Sun Siege-Master", id=1000139, role="Karak Karag", title="Siege Weapon Merchant", keep=8},
                {38674, 57921, 10267, "Bloody Sun Siege-Master", id=1000139, role="Warcamp", title="Siege Weapon Merchant"},
            },
            [7] = {
                {31620, 36158, 7200, "Bloody Sun Siege-Master", id=1000139, role="Dok Karaz", title="Siege Weapon Merchant", keep=1},
                {41347, 45638, 5215, "Bloody Sun Siege-Master", id=1000139, role="Warcamp", title="Siege Weapon Merchant"},
            },
            [8] = {
                {2875, 16044, 10784, "Bloody Sun Siege-Master", id=1000139, role="Gnol Baraz", title="Siege Weapon Merchant", keep=3},
                {9059, 15490, 8965, "Bloody Sun Siege-Master", id=1000139, role="Gnol Baraz", title="Siege Weapon Merchant", keep=3},
                {34290, 8748, 7067, "Bloody Sun Siege-Master", id=1000139, role="Warcamp", title="Siege Weapon Merchant"},
            },
            [9] = {
                {42400, 18680, 10417, "Bloody Sun Siege-Master", id=1000139, role="Karaz Drengi", title="Siege Weapon Merchant", keep=5},
                {45516, 18869, 11070, "Bloody Sun Siege-Master", id=1000139, role="Karaz Drengi", title="Siege Weapon Merchant", keep=5},
                {31517, 48305, 9777, "Bloody Sun Siege-Master", id=1000139, role="Kazad Dammaz", title="Siege Weapon Merchant", keep=6},
                {34350, 46926, 10415, "Bloody Sun Siege-Master", id=1000139, role="Kazad Dammaz", title="Siege Weapon Merchant", keep=6},
                {38582, 50814, 9592, "Bloody Sun Siege-Master", id=1000139, role="Warcamp", title="Siege Weapon Merchant"},
            },
            [101] = {
                {2480, 56322, 7998, "Raven Host Siege-Master", id=1000141, role="Stonetroll Keep", title="Siege Weapon Merchant", keep=12},
            },
            [102] = {
                {4568, 58872, 15456, "Raven Host Siege-Master", id=1000141, role="Stoneclaw Castle", title="Siege Weapon Merchant", keep=14},
                {4659, 56542, 16001, "Raven Host Siege-Master", id=1000141, role="Stoneclaw Castle", title="Siege Weapon Merchant", keep=14},
            },
            [103] = {
                {37516, 46620, 14140, "Raven Host Siege-Master", id=1000141, role="Charon's Citadel", title="Siege Weapon Merchant", keep=20},
                {38784, 42978, 15124, "Raven Host Siege-Master", id=1000141, role="Charon's Citadel", title="Siege Weapon Merchant", keep=20},
                {24714, 30851, 14262, "Raven Host Siege-Master", id=1000141, role="Warcamp", title="Siege Weapon Merchant"},
                {31812, 9256, 14363, "Raven Host Siege-Master", id=1000141, role="Zimmeron's Hold", title="Siege Weapon Merchant", keep=19},
                {32056, 13597, 13332, "Raven Host Siege-Master", id=1000141, role="Zimmeron's Hold", title="Siege Weapon Merchant", keep=19},
            },
            [105] = {
                {35151, 13842, 14999, "Raven Host Siege-Master", id=1000141, role="Garrison of Skulls", title="Siege Weapon Merchant", keep=18},
                {35499, 11774, 15438, "Raven Host Siege-Master", id=1000141, role="Garrison of Skulls", title="Siege Weapon Merchant", keep=18},
                {36940, 62905, 16758, "Raven Host Siege-Master", id=1000141, role="Southern Garrison", title="Siege Weapon Merchant", keep=17},
                {39055, 62096, 16379, "Raven Host Siege-Master", id=1000141, role="Southern Garrison", title="Siege Weapon Merchant", keep=17},
                {42907, 38089, 14877, "Raven Host Siege-Master", id=1000141, role="Warcamp", title="Siege Weapon Merchant"},
            },
            [107] = {
                {39736, 3842, 5775, "Raven Host Siege-Master", id=1000141, role="Mandred's Hold", title="Siege Weapon Merchant", keep=11},
                {28496, 3346, 5000, "Raven Host Siege-Master", id=1000141, role="Warcamp", title="Siege Weapon Merchant"},
            },
            [108] = {
                {34055, 7897, 12271, "Raven Host Siege-Master", id=1000141, role="Passwatch Castle", title="Siege Weapon Merchant", keep=13},
                {38051, 7496, 13235, "Raven Host Siege-Master", id=1000141, role="Passwatch Castle", title="Siege Weapon Merchant", keep=13},
                {20059, 5909, 12023, "Raven Host Siege-Master", id=1000141, role="Warcamp", title="Siege Weapon Merchant"},
            },
            [109] = {
                {21749, 56655, 16494, "Raven Host Siege-Master", id=1000141, role="Morr's Repose", title="Siege Weapon Merchant", keep=16},
                {22776, 59427, 17260, "Raven Host Siege-Master", id=1000141, role="Morr's Repose", title="Siege Weapon Merchant", keep=16},
                {38961, 31123, 16439, "Raven Host Siege-Master", id=1000141, role="Warcamp", title="Siege Weapon Merchant"},
                {30193, 24394, 18341, "Raven Host Siege-Master", id=1000141, role="Wilhelm's Fist", title="Siege Weapon Merchant", keep=15},
                {30977, 27167, 19787, "Raven Host Siege-Master", id=1000141, role="Wilhelm's Fist", title="Siege Weapon Merchant", keep=15},
            },
            [201] = {
                {33221, 48395, 7086, "Uthorin Siege-Master", id=1000143, role="Spite's Reach", title="Siege Weapon Merchant", keep=22},
                {23219, 49431, 7153, "Uthorin Siege-Master", id=1000143, role="Warcamp", title="Siege Weapon Merchant"},
            },
            [202] = {
                {29049, 56410, 4821, "Uthorin Siege-Master", id=1000143, role="Ghrond's Sacristy", title="Siege Weapon Merchant", keep=24},
                {29386, 54105, 5212, "Uthorin Siege-Master", id=1000143, role="Ghrond's Sacristy", title="Siege Weapon Merchant", keep=24},
                {17644, 54606, 3753, "Uthorin Siege-Master", id=1000143, role="Warcamp", title="Siege Weapon Merchant"},
            },
            [203] = {
                {2058, 31589, 7321, "Uthorin Siege-Master", id=1000143, role="Hatred's Way", title="Siege Weapon Merchant", keep=29},
                {4528, 31388, 6510, "Uthorin Siege-Master", id=1000143, role="Hatred's Way", title="Siege Weapon Merchant", keep=29},
                {29575, 24994, 6333, "Uthorin Siege-Master", id=1000143, role="Warcamp", title="Siege Weapon Merchant"},
                {44846, 31940, 9498, "Uthorin Siege-Master", id=1000143, role="Wrath's Resolve", title="Siege Weapon Merchant", keep=30},
                {48679, 31633, 8519, "Uthorin Siege-Master", id=1000143, role="Wrath's Resolve", title="Siege Weapon Merchant", keep=30},
            },
            [205] = {
                {35924, 32473, 12004, "Uthorin Siege-Master", id=1000143, role="Covenant of Flame", title="Siege Weapon Merchant", keep=27},
                {37796, 30302, 12661, "Uthorin Siege-Master", id=1000143, role="Covenant of Flame", title="Siege Weapon Merchant", keep=27},
                {17103, 33406, 8706, "Uthorin Siege-Master", id=1000143, role="Drakebreaker's Scourge", title="Siege Weapon Merchant", keep=28},
                {18829, 31300, 9249, "Uthorin Siege-Master", id=1000143, role="Drakebreaker's Scourge", title="Siege Weapon Merchant", keep=28},
                {52554, 48835, 10104, "Uthorin Siege-Master", id=1000143, role="Warcamp", title="Siege Weapon Merchant"},
            },
            [207] = {
                {34286, 34257, 6859, "Uthorin Siege-Master", id=1000143, role="Cascades of Thunder", title="Siege Weapon Merchant", keep=21},
            },
            [208] = {
                {17104, 15825, 5584, "Uthorin Siege-Master", id=1000143, role="The Well of Qhaysh", title="Siege Weapon Merchant", keep=23},
                {18961, 13811, 4826, "Uthorin Siege-Master", id=1000143, role="The Well of Qhaysh", title="Siege Weapon Merchant", keep=23},
            },
            [209] = {
                {50917, 34163, 5782, "Uthorin Siege-Master", id=1000143, role="Arbor of Light", title="Siege Weapon Merchant", keep=25},
                {54755, 34377, 6766, "Uthorin Siege-Master", id=1000143, role="Arbor of Light", title="Siege Weapon Merchant", keep=25},
                {14452, 36409, 7146, "Uthorin Siege-Master", id=1000143, role="Pillars of Remembrance", title="Siege Weapon Merchant", keep=26},
                {17121, 38352, 8332, "Uthorin Siege-Master", id=1000143, role="Pillars of Remembrance", title="Siege Weapon Merchant", keep=26},
                {28195, 42517, 5184, "Uthorin Siege-Master", id=1000143, role="Warcamp", title="Siege Weapon Merchant"},
            },
        },
    },
    ["E"] = { -- Heralds (Weekly Live Event)
        [1] = {
            [62] = {
                {36317, 37483, 10946, "Gotrek Gurnisson", id=1010007, role="Dungeon Weekly", title="Claim rewards"},
                {34777, 34907, 10953, "Kettri Ironhand", id=1003548, role="RvR Weekly", title="Claim rewards"},
            },
            [106] = {
                {28179, 18318, 5099, "Kadius Kridt", id=98301, role="RvR Weekly", title="Claim rewards"},
            },
            [110] = {
                {7335, 3604, 16426, "Kadius Kridt", id=98301, role="RvR Weekly", title="Claim rewards"},
            },
            [162] = {
                {32522, 48808, 13741, "Markus Wulfhart", id=1010006, role="Dungeon Weekly", title="Claim rewards"},
                {26884, 30965, 12600, "Kadius Kridt", id=98301, role="RvR Weekly", title="Claim rewards"},
            },
        },
        [2] = {
            [61] = {
                {28451, 34471, 10544, "Badruk Eadsplitta", id=1010010, role="Dungeon Weekly", title="Claim rewards"},
                {34273, 24209, 10032, "Brugash Grudgemaker", id=1004553, role="RvR Weekly", title="Claim rewards"},
            },
            [104] = {
                {5866, 48497, 19647, "Kralf Hexenkrieger", id=98306, role="RvR Weekly", title="Claim rewards"},
            },
            [106] = {
                {40895, 4871, 4799, "Kralf Hexenkrieger", id=98306, role="RvR Weekly", title="Claim rewards"},
            },
            [161] = {
                {24013, 51095, 17256, "Herald of Slaanesh", id=1010009, role="Dungeon Weekly", title="Claim rewards"},
                {29560, 32410, 16850, "Kralf Hexenkrieger", id=98306, role="RvR Weekly", title="Claim rewards"},
            },
        },
    },
    ["H"] = { -- Barber surgeons
        [1] = {
            [62] = {
                {23106, 32975, 10938, "Barbier Bronsson", id=1003013},
            },
            [110] = {
                {6183, 4655, 16478, "Seymour Skalp", id=98808},
            },
            [162] = {
                {25981, 33950, 12584, "Seymour Skalp", id=98808},
                {26460, 34013, 12572, "Seymour Skalp", id=98808},
            },
        },
        [2] = {
            [61] = {
                {37239, 25640, 10297, "Skalpa Szizorz", id=1004202},
            },
            [161] = {
                {31062, 36361, 16872, "Karven Nurfayc", id=98661},
            },
        },
    },
    ["I"] = { -- Rally masters
        [1] = {
            [1] = {
                {3281, 22485, 5826, "Durrig Olfrinson", id=1000778, role="Dwarf Chapter 5", title="Olfrinson's Outpost", bind=27},
                {13095, 5754, 5783, "Murdogh Kadrikson", id=5321, role="Dwarf Chapter 6", title="Murdogh's Hold", bind=28},
                {55455, 14843, 4744, "Barin Oathsmiter", id=4237, role="Dwarf Chapter 8", title="Reekmarsh Camp", bind=30},
                {56148, 42050, 4800, "Droki Redbeard", id=10204, role="Dwarf Chapter 9", title="Oathhold", bind=31},
                {38657, 43688, 4592, "Hamril Stoutheart", id=66160, role="Warcamp", title="Thurarikson's Warcamp", bind=271},
            },
            [2] = {
                {10908, 39344, 6120, "Alethewn Stoutgut", id=10205, role="Dwarf Chapter 10", title="Norrikson's Excavation", bind=32},
                {13149, 16903, 5504, "Skaf Copperstone", id=99675, role="Dwarf Chapter 11", title="Copperstone's River Crossing", bind=33},
                {32981, 12467, 6040, "Dunhilda Grodrikdotr", id=86436, role="Dwarf Chapter 13", title="Dunhilda's Lads", bind=35},
                {47416, 15438, 8344, "Athran Ironbeard", id=10202, role="Dwarf Chapter 14", title="Ironbeard's Assault", bind=36},
                {15825, 33734, 5317, "Folgren Ironforger", id=66141, role="Warcamp", title="Dour Guard", bind=273},
            },
            [3] = {
                {51151, 9986, 10071, "Ellamina Craghelm", id=3363, role="Dwarf Chapter 20", title="Craghelm's Hold", bind=42},
                {34037, 19615, 11296, "Gargrim Oathgrund", id=10214, role="Dwarf Chapter 21", title="Oathgrund's Watch", bind=43},
                {36601, 47529, 9928, "Gav Hallmundr", id=6990, role="Dwarf Chapter 22", title="Gav's Oathbearers", bind=44},
                {47177, 6385, 9992, "Corsa Grimhammer", id=66179, role="Warcamp", title="Kargrund's Stand", bind=275},
            },
            [5] = {
                {4949, 8054, 11696, "Zamgrund Lorkinson", id=1140, role="Dwarf Chapter 17", title="Lorkinson's Excavation", bind=39},
                {12721, 25846, 11520, "Bari Hlavengr", id=10215, role="Dwarf Chapter 18", title="Palik Watch", bind=40},
                {55416, 24820, 11278, "Dolgr Grinarson", id=401, role="Dwarf Chapter 19", title="Dragonslayer Ridge", bind=41},
                {36552, 11753, 10672, "Dagren Ironshot", id=66187, role="Warcamp", title="Hammerstriker Point", bind=291},
            },
            [6] = {
                {34892, 37198, 7000, "Rordin Ironmane", id=617, role="Dwarf Chapter 1", title="Mordrin's Anvil", bind=23},
                {46007, 31476, 7257, "Krogan Redhammer", id=622, role="Dwarf Chapter 2", title="Redhammer Brewery", bind=24},
                {54839, 17105, 8976, "Gorend Hammerfist", id=66180, role="Warcamp", title="Grudgekeg's Guard", bind=270},
            },
            [7] = {
                {31345, 50264, 5636, "Thane Karrasteel", id=13405, role="Dwarf Chapter 7", title="Thane's Defense", bind=29},
                {21960, 43119, 5120, "Borgrim Runecaller", id=66145, role="Warcamp", title="Goldpeak's Warcamp", bind=272},
            },
            [8] = {
                {47587, 59832, 6080, "Varmir Proudrock", id=34217, role="Dwarf Chapter 12", title="Proudrock", bind=34},
                {35318, 23074, 7420, "Thoren Hammerwall", id=66183, role="Warcamp", title="Odinadotr's Watch", bind=274},
            },
            [9] = {
                {14143, 10926, 14648, "Skoragrin Drokison", id=1549, role="Dwarf Chapter 15", title="Kazad Gromar", bind=37},
                {16708, 42358, 11574, "Furen Brazenbrow", id=1144, role="Dwarf Chapter 16", title="Hungry Troll Pub", bind=38},
                {27008, 5127, 11608, "Balin Runeshield", id=66149, role="Warcamp", title="Gharvin's Brace", bind=277},
            },
            [11] = {
                {7404, 25053, 6976, "Odarik Rorkisson", id=2691, role="Dwarf Chapter 3", title="Komar", bind=25},
                {44489, 16579, 7424, "Captain Skalfson", id=2151, role="Dwarf Chapter 4", title="Skalfson's Watch", bind=26},
            },
            [62] = {
                {28624, 32504, 10955, "Living Ancestor Gromdal", id=1003039, role="Capital", title="", bind=246},
            },
            [100] = {
                {54894, 57744, 5966, "Captain Kleinke", id=126, role="Empire Chapter 4", title="Gotland Advance", bind=48},
            },
            [101] = {
                {6336, 23174, 11718, "Siegmund Kraemer", id=3512, role="Empire Chapter 5", title="Suskarg", bind=49},
                {17614, 53582, 5840, "Captain Oswin Breitenbach", id=4654, role="Empire Chapter 6", title="Felde Castle", bind=50},
                {39801, 61653, 4136, "Captain Victor Krauss", id=66140, role="Warcamp", title="Blackbramble Hollow", bind=279},
            },
            [102] = {
                {4679, 29320, 16775, "Captain Nuhr", id=5670, role="Empire Chapter 10", title="Nuhr's Crest", bind=54},
                {9002, 58396, 15786, "Grizela Hirtzel", id=6451, role="Empire Chapter 11", title="Raven's End", bind=55},
                {43220, 57307, 14384, "Konrad Riese", id=34717, role="Empire Chapter 12", title="Bitter Woods", bind=56},
                {33771, 55253, 14173, "Gerhardt Brecht", id=66164, role="Warcamp", title="Dogbite Ridge", bind=280},
            },
            [103] = {
                {19950, 62755, 13389, "Valdred Kaltenbach", id=15020, role="Empire Chapter 20", title="Kaltenbach Expedition", bind=64},
                {53370, 45365, 13737, "Sigric Drakenhof", id=6182, role="Empire Chapter 21", title="Camp of the Faithful", bind=65},
                {61124, 5474, 14464, "General Vogel", id=6928, role="Empire Chapter 22", title="Fires of Sigmar", bind=66},
                {45178, 37111, 14769, "Drake Wernhold", id=66142, role="Warcamp", title="Tannebach's Doom", bind=281},
            },
            [105] = {
                {13566, 56350, 14646, "Captain Lieberholz", id=6235, role="Empire Chapter 17", title="Lieberholz's Command", bind=61},
                {14258, 49980, 13222, "Captain Becker", id=3040, role="Empire Chapter 18", title="Death's Cross", bind=62},
                {27897, 24724, 13490, "Krasa Falkenheim", id=301, role="Empire Chapter 19", title="Knight's Watch", bind=63},
                {15322, 37634, 13974, "Captain Reinold", id=66167, role="Warcamp", title="Westmark Barricade", bind=282},
            },
            [106] = {
                {26081, 54263, 7830, "Eldred Krebs", id=109, role="Empire Chapter 1", title="Grimmenhagen Village", bind=45},
                {21647, 27626, 5192, "Werner Fassbinder", id=539, role="Empire Chapter 2", title="Grey Lady Coaching Inn", bind=46},
                {31927, 18519, 4806, "General Breuer", id=662, role="Empire Chapter 3", title="Breuer's Regiment", bind=47},
                {28609, 19247, 5104, "Heinreich von Ghent", id=66159, role="Warcamp", title="Arnholdt's Company", bind=278},
            },
            [107] = {
                {54371, 1945, 4820, "Sergeant Kraussner", id=4381, role="Empire Chapter 7", title="Kraussner 's Garrison", bind=51},
                {32395, 26319, 4608, "Demona Gaertner", id=8381, role="Empire Chapter 8", title="Bohsenfels", bind=52},
                {48997, 54225, 5864, "Liebert Naubhof", id=5894, role="Empire Chapter 9", title="Wolfenburg Inn", bind=53},
            },
            [108] = {
                {61208, 9078, 7767, "Captain Melicent Drauwulf", id=35631, role="Empire Chapter 13", title="Hergig Landing", bind=57},
                {45031, 43283, 9136, "Emil Trachsel", id=35623, role="Empire Chapter 14", title="One Tree Hill", bind=58},
            },
            [109] = {
                {7732, 33893, 16304, "Elmeric Oberholzer", id=1567, role="Empire Chapter 15", title="Kreuznach", bind=59},
                {18675, 15000, 22208, "Greta Machholt", id=1346, role="Empire Chapter 16", title="Reik River Observatory", bind=60},
                {24294, 12571, 17255, "Ilsa von Rein", id=66165, role="Warcamp", title="Deathwatch Landing", bind=283},
            },
            [162] = {
                {13427, 39705, 12288, "Bernward Schiefer", id=2001539, role="Capital", title="", bind=297},
                {25781, 31825, 12559, "Captain Helbelinch", id=98807, role="Capital", title="", bind=248},
                {19455, 37632, 12143, "Roland Kriegsworn", id=2001604, role="Capital", title="", hidden=true},
                {25308, 35691, 12347, "Roland Kriegsworn", id=2001604, role="Capital", title="", hidden=true},
                {30481, 28283, 12149, "Roland Kriegsworn", id=2001604, role="Capital", title="", hidden=true},
                {36557, 40093, 12153, "Roland Kriegsworn", id=2001604, role="Capital", title="", hidden=true},
            },
            [200] = {
                {48421, 13878, 8114, "Captain Talorith", id=190, role="High Elf Chapter 1", title="Moonrise Tower", bind=89},
                {42751, 25817, 7066, "Kyrinn Silversea", id=1400, role="High Elf Chapter 2", title="Adunei", bind=90},
                {43887, 49108, 4825, "Salia Everwind", id=66174, role="Warcamp", title="Tor Aendris", bind=284},
            },
            [201] = {
                {59616, 11445, 5856, "Mathrin Leafwind", id=3060, role="High Elf Chapter 5", title="Mathrin's Watch", bind=93},
                {38391, 14220, 5968, "Captain Nenthuil", id=3075, role="High Elf Chapter 6", title="Sorrowstrand", bind=94},
                {52163, 38655, 7552, "Liradean Swiftarm", id=5771, role="High Elf Chapter 7", title="Skyblade's Hold", bind=95},
                {46146, 41489, 6485, "Lathal Silversword", id=66144, role="Warcamp", title="Bladewatch", bind=285},
            },
            [202] = {
                {27085, 9360, 8928, "Cirribhir Strongwing", id=180, role="High Elf Chapter 10", title="Fernwood", bind=98},
                {59841, 9605, 11368, "Aeddriel Swiftspear", id=35333, role="High Elf Chapter 11", title="Grimwater", bind=99},
                {45800, 34366, 6684, "Sethril Stillwater", id=35315, role="High Elf Chapter 12", title="Whisperwood", bind=100},
                {42049, 54473, 5024, "Caelas Whitewave", id=66153, role="Warcamp", title="Gaen Mere", bind=286},
            },
            [203] = {
                {49325, 51277, 13320, "Elralion Drakestar", id=86373, role="High Elf Chapter 21", title="Drakestar's Lament", bind=109},
                {16320, 50130, 14368, "Aen Cinderblood", id=9944, role="High Elf Chapter 22", title="Asuryan's Reach", bind=110},
                {29832, 38983, 9888, "Aethalas Flowingmane", id=66220, role="Warcamp", title="Conqueror's Descent", bind=287},
            },
            [205] = {
                {61482, 21196, 5120, "Aenarma Fellwater", id=5491, role="High Elf Chapter 17", title="Caelanriol", bind=105},
                {45761, 22213, 6440, "Hithandror Oakbrow", id=1782, role="High Elf Chapter 18", title="Oakbrow's Charge", bind=106},
                {6731, 47278, 9272, "Haelynar Silverstar", id=743, role="High Elf Chapter 19", title="Spires of Vaul", bind=107},
                {2331, 54760, 11408, "Prince Endhil", id=973, role="High Elf Chapter 20", title="Cinderblade", bind=108},
                {1375, 24868, 4891, "Renth Goldleaf", id=66150, role="Warcamp", title="Drakewarden Keep", bind=288},
            },
            [206] = {
                {52220, 1886, 4976, "Morithwen Nightwhisper", id=1445, role="High Elf Chapter 3", title="Blightsward", bind=91},
                {49630, 32170, 6786, "Caduin Goldbough", id=2810, role="High Elf Chapter 4", title="Cliffs of Ushuru", bind=92},
            },
            [207] = {
                {57019, 54290, 8325, "Faelyn Wildwind", id=9000099, role="Dungeon entrance", title="Hunter's Vale", bind=294},
                {52088, 10465, 7536, "Andalian Windrider", id=14020, role="High Elf Chapter 8", title="Windrider Plain", bind=96},
                {45688, 42113, 7736, "Ithiloen Truedale", id=4775, role="High Elf Chapter 9", title="Reaverspring", bind=97},
            },
            [208] = {
                {52412, 4617, 8360, "Berliol Shadowseer", id=35293, role="High Elf Chapter 13", title="Thornvale Manor", bind=101},
                {55684, 45179, 9264, "Menuthil Fargaze", id=36849, role="High Elf Chapter 14", title="Menuthil's Burden", bind=102},
            },
            [209] = {
                {61497, 13240, 4680, "Aelthyan Brightblade", id=1577, role="High Elf Chapter 15", title="Goldenvale Manor", bind=103},
                {20193, 18113, 6072, "Saelir Haleril", id=5510, role="High Elf Chapter 16", title="Haleril's Resolve", bind=104},
                {36223, 25466, 6104, "Adrial Amberstaff", id=66170, role="Warcamp", title="Eataine Mustering", bind=289},
            },
        },
        [2] = {
            [1] = {
                {20748, 7210, 5808, "Bonerender", id=4112, role="Greenskin Chapter 6", title="Bonerender's Bash", bind=6},
                {24451, 25026, 6200, "Breaka da Big", id=66139, role="Warcamp", title="Morth's Mire", bind=263},
            },
            [2] = {
                {16248, 5915, 6912, "Trug", id=1107, role="Greenskin Chapter 11", title="Trug's Hut", bind=11},
                {46005, 45635, 4208, "Kazza", id=66163, role="Warcamp", title="Muggar's Choppaz", bind=265},
            },
            [3] = {
                {23296, 35721, 10124, "Grimgork", id=1497, role="Greenskin Chapter 15", title="Red Dust Camp", bind=15},
                {9761, 14532, 10568, "Mugash", id=1973, role="Greenskin Chapter 16", title="Da Great Big Food Pot", bind=16},
                {18322, 60445, 9624, "Gasha", id=66171, role="Warcamp", title="Gudmud's Strong-Huts", bind=267},
            },
            [5] = {
                {12209, 60247, 9634, "Slagrot", id=6237, role="Greenskin Chapter 17", title="Hot Foot Boyz", bind=17},
                {14073, 42016, 11196, "Brugg One-Eye", id=7494, role="Greenskin Chapter 18", title="Da Scrappin' Camp", bind=18},
                {56490, 45074, 11064, "Fudja Mudnose", id=8182, role="Greenskin Chapter 19", title="Da Big Bones", bind=19},
                {37370, 59038, 10308, "Murk Skullsmasha", id=66136, role="Warcamp", title="Mudja's Warcamp", bind=268},
            },
            [6] = {
                {58550, 38426, 6904, "Gorgor", id=281, role="Greenskin Chapter 4", title="Gorgor's Smash", bind=4},
            },
            [7] = {
                {8749, 31041, 4229, "Nogaz", id=3188, role="Greenskin Chapter 5", title="Nogaz's Boyz", bind=5},
                {32293, 59386, 5316, "Rottoof", id=3284, role="Greenskin Chapter 7", title="Rottoof's Mugz", bind=7},
                {55984, 26751, 4396, "Malgrog", id=4482, role="Greenskin Chapter 8", title="Port of Barak Varr", bind=8},
                {28249, 18356, 4352, "Mobash", id=8195, role="Greenskin Chapter 9", title="Mobash's Place", bind=9},
                {39843, 44074, 5560, "Toofbreaka", id=66173, role="Warcamp", title="Foultooth's Warcamp", bind=264},
            },
            [8] = {
                {4661, 52030, 5604, "Moogz", id=8943, role="Greenskin Chapter 10", title="Moogz's Brawl", bind=10},
                {31317, 59085, 8259, "Drok Gunash", id=8181, role="Greenskin Chapter 12", title="Drok's Fist", bind=12},
                {32340, 36446, 5529, "Gorthug", id=3692, role="Greenskin Chapter 13", title="Gorthug's Chew", bind=13},
                {47842, 27234, 5194, "Skargor", id=8942, role="Greenskin Chapter 14", title="Da Big Burn", bind=14},
                {32513, 9719, 7014, "Gark da Crusha", id=66155, role="Warcamp", title="Blackteef's Boyz", bind=266},
            },
            [9] = {
                {51916, 58136, 10000, "Naguk", id=8187, role="Greenskin Chapter 20", title="Naguk's Cold Camp", bind=20},
                {40478, 41411, 11568, "Gashfang", id=8186, role="Greenskin Chapter 21", title="Gashfang's Warband", bind=21},
                {42941, 33669, 15002, "Badrot", id=6129, role="Greenskin Chapter 22", title="Badrot's Bashin' Place", bind=22},
                {37280, 51947, 9626, "Naklag da Axa", id=66158, role="Warcamp", title="Krung's Scrappin' Spot", bind=269},
            },
            [11] = {
                {33152, 53732, 6420, "Maggut", id=100, role="Greenskin Chapter 1", title="Skarzag's Stompin' Grounds", bind=1},
                {17270, 53962, 6113, "Grokk", id=266, role="Greenskin Chapter 2", title="Da War Maker", bind=2},
                {3743, 27551, 7258, "Splinta", id=2566, role="Greenskin Chapter 3", title="Komar", bind=3},
                {7396, 18340, 8464, "Rotfoot da Picka", id=66156, role="Warcamp", title="Screeb's Stunty Killin' Camp", bind=262},
            },
            [61] = {
                {33068, 31898, 10386, "Taugrek the Throttler", id=1004160, role="Capital", title="", bind=247},
            },
            [100] = {
                {33966, 13123, 6520, "The Eidolon", id=15, role="Chaos Chapter 1", title="Unshackled Host", bind=67},
                {36851, 32471, 5224, "Haldar", id=334, role="Chaos Chapter 2", title="Sorcerer's Axiom", bind=68},
            },
            [101] = {
                {12997, 62297, 5520, "Gunvor", id=2303, role="Chaos Chapter 6", title="Felde", bind=72},
                {42041, 39313, 4056, "Halza", id=2883, role="Chaos Chapter 8", title="Trovolek Advance", bind=74},
                {54371, 16613, 8460, "Yggdren", id=3433, role="Chaos Chapter 9", title="Trollhaugen", bind=75},
            },
            [102] = {
                {37365, 32386, 17888, "Urun", id=34454, role="Chaos Chapter 13", title="Bloodmarr", bind=79},
                {49214, 20778, 17112, "Albodi the Scarred", id=34460, role="Chaos Chapter 14", title="Jaggedspine Ridge", bind=80},
            },
            [103] = {
                {2865, 5517, 17230, "Larus", id=1456, role="Chaos Chapter 15", title="Deathchill", bind=81},
                {13006, 47383, 14662, "Ydreda", id=6410, role="Chaos Chapter 16", title="Awakened Tempest", bind=82},
                {23161, 31939, 14505, "Ruzia", id=66177, role="Warcamp", title="Seven Shades Creep", bind=253},
            },
            [105] = {
                {6971, 10338, 14944, "Korzah the Exalted", id=7915, role="Chaos Chapter 17", title="Korzah's Assault", bind=83},
                {48133, 4514, 16504, "Exalted Magus Thurik", id=6763, role="Chaos Chapter 18", title="Daemonfire", bind=84},
                {44918, 48187, 15993, "Lord Xyshrenth", id=414, role="Chaos Chapter 19", title="Southern Breach", bind=85},
                {44057, 37726, 14923, "Ruekl the Blinding", id=66137, role="Warcamp", title="Ravensworn", bind=254},
            },
            [106] = {
                {41946, 851, 4797, "Volshehk", id=395, role="Chaos Chapter 3", title="Death's Brink", bind=69},
                {57715, 19821, 7046, "Authun Skandsen", id=2231, role="Chaos Chapter 4", title="Authun's Host", bind=70},
                {40842, 4912, 4794, "Vandred Borgisson", id=66146, role="Warcamp", title="Blessed Gathering", bind=250},
            },
            [107] = {
                {7861, 27219, 5048, "Turaanos", id=2253, role="Chaos Chapter 5", title="Ferlangen", bind=71},
                {53378, 12237, 5144, "Kournar the Chosen", id=549, role="Chaos Chapter 7", title="Kournar's Encampment", bind=73},
                {29261, 5599, 4960, "Geirvec Holvan", id=66148, role="Warcamp", title="Raven's Edge", bind=251},
            },
            [108] = {
                {3116, 29957, 6886, "Vul'toren", id=34262, role="Chaos Chapter 10", title="Goblin's Head Coaching Inn", bind=76},
                {16201, 3895, 11360, "Arinbjorn", id=4445, role="Chaos Chapter 11", title="Witches' Hollow", bind=77},
                {42773, 4731, 11180, "Ulvarin", id=34897, role="Chaos Chapter 12", title="Volgen", bind=78},
                {21586, 6834, 11960, "Thelus Scarhand", id=66154, role="Warcamp", title="Hellfang Ridge", bind=252},
            },
            [109] = {
                {48572, 8647, 16400, "Astryth the Reaver", id=7918, role="Chaos Chapter 20", title="Mark of the Reaver", bind=86},
                {45465, 34582, 17424, "Chieftain Vanik", id=3474, role="Chaos Chapter 21", title="Vanik's Horde", bind=87},
                {34874, 53606, 16380, "Khyathor", id=5821, role="Chaos Chapter 22", title="The Inevitable Fire", bind=88},
                {40061, 30863, 16424, "Wulvanr", id=66168, role="Warcamp", title="Darkstone Vantage", bind=255},
            },
            [161] = {
                {38423, 52810, 16921, "Ashkarn, Stalwart of Change", id=2001603, role="Capital", title="", hidden=true},
                {30216, 36299, 16869, "Gansi Agmundr", id=98662, role="Capital", title="", bind=249},
                {21797, 35138, 16218, "Mokai Warp-Changed", id=2001547, role="Capital", title="", bind=296},
            },
            [200] = {
                {10350, 19252, 7986, "Master Kaltarn", id=232, role="Dark Elf Chapter 1", title="Nemesis Landing", bind=111},
                {13217, 31245, 7756, "Akrana", id=2158, role="Dark Elf Chapter 2", title="Akrana's Storm", bind=112},
                {12698, 51750, 9066, "Kulvorath Bloodhand", id=2159, role="Dark Elf Chapter 3", title="Poisonblade Heath", bind=113},
                {25564, 57593, 4700, "Kelath Darkspear", id=66151, role="Warcamp", title="Cynathai Span", bind=256},
            },
            [201] = {
                {36317, 8952, 5744, "Lord Yldrian", id=2617, role="Dark Elf Chapter 5", title="Ruins of Anlec", bind=115},
                {5599, 10500, 5936, "Harodir", id=2616, role="Dark Elf Chapter 6", title="Sundered Strand", bind=116},
                {18019, 37511, 6488, "Ralkuth", id=2615, role="Dark Elf Chapter 7", title="Ralkuth's Return", bind=117},
                {24186, 50662, 7172, "Terathal Shardblade", id=66147, role="Warcamp", title="Oath's End", bind=257},
            },
            [202] = {
                {5276, 12486, 3887, "Ilries Stillfury", id=4626, role="Dark Elf Chapter 10", title="Burnwood", bind=120},
                {23387, 24232, 6268, "Sarava Scornblade", id=21026, role="Dark Elf Chapter 11", title="Scornblade's Siege", bind=121},
                {4919, 45548, 4248, "Devak Bloodbane", id=4030, role="Dark Elf Chapter 12", title="Jade Coast", bind=122},
                {17465, 53853, 3843, "Varil Shadowsage", id=66143, role="Warcamp", title="Isha's Fall", bind=258},
            },
            [203] = {
                {1124, 23868, 5995, "Thalyn Marr", id=1503, role="Dark Elf Chapter 15", title="Crimson Scar", bind=125},
                {45881, 7462, 3768, "Velathor Lashstrider", id=1515, role="Dark Elf Chapter 16", title="Drakeshadow", bind=126},
                {28752, 24151, 6312, "Cael Bloodwind", id=66181, role="Warcamp", title="Conqueror's Watch", bind=259},
            },
            [205] = {
                {1425, 11189, 4088, "Taenia Scarletmoon", id=7815, role="Dark Elf Chapter 17", title="Saruthil's Wake", bind=127},
                {27709, 16878, 4776, "Taromir Sarath", id=5949, role="Dark Elf Chapter 18", title="Taromir's Malice", bind=128},
                {52321, 48326, 10115, "Hyethan Baneblade", id=785, role="Dark Elf Chapter 19", title="Celrath Pass", bind=129},
                {52179, 45221, 9996, "Galith Shattershield", id=66138, role="Warcamp", title="Drakeslayer Hold", bind=260},
            },
            [206] = {
                {18673, 25311, 10052, "General Malagurn", id=2492, role="Dark Elf Chapter 4", title="Malagurn's Charge", bind=114},
            },
            [207] = {
                {4950, 9850, 6456, "Baromad Drakanth", id=3743, role="Dark Elf Chapter 8", title="Brokenblade", bind=118},
                {14337, 37656, 6464, "Kesida Garalond", id=7823, role="Dark Elf Chapter 9", title="Goldmead", bind=119},
                {26420, 33025, 8438, "Iliya Thornspine", id=9000102, role="Dungeon entrance", title="Hunter's Vale", bind=295},
            },
            [208] = {
                {11078, 6590, 4416, "Morithia Shadowblight", id=7812, role="Dark Elf Chapter 13", title="Knife's Edge", bind=123},
                {8282, 33944, 3736, "Kyaran Noth", id=7821, role="Dark Elf Chapter 14", title="Kyaran's Advance", bind=124},
            },
            [209] = {
                {2266, 55521, 7216, "Hellis Vileclaw", id=1049, role="Dark Elf Chapter 20", title="Honor's Scourge", bind=130},
                {21702, 44673, 6224, "Hathdror Lightslayer", id=1026, role="Dark Elf Chapter 21", title="Lightslayer's Umbrage", bind=131},
                {43569, 43575, 5376, "Morelan Darkslayer", id=42470, role="Dark Elf Chapter 22", title="Asuryan's End", bind=132},
                {28050, 42551, 5184, "Voruk Soulreaper", id=66157, role="Warcamp", title="Ebonhold Watch", bind=261},
            },
        },
    },
    ["J"] = { -- Talisman merchants
        [1] = {
            [62] = {
                {21549, 32203, 10954, "Runescribe Wrin Ragmir", id=1003365},
            },
            [162] = {
                {27030, 36203, 12576, "Fina the Flawless", id=2001607},
                {26804, 35653, 12596, "Tim the Imbuer", id=2001606},
            },
        },
        [2] = {
            [61] = {
                {39341, 29322, 10297, "Ick da Waaaghsmith", id=1004271},
            },
            [161] = {
                {32818, 36270, 16870, "Kris'la the Warpsmith", id=2001605},
                {33007, 38465, 16865, "Pryda the Pure", id=2001608},
            },
            [191] = {
                {55789, 8994, 10304, "Choblit", id=93694},
            },
        },
    },
    ["K"] = { -- Upgrade merchants
        [1] = {
            [1] = {
                {34077, 32035, 3824, "Oathbearer Steward", id=9000007, role="Fangbreaka Swamp", title="Upgrade Merchant", keep=2},
            },
            [2] = {
                {21312, 40425, 5216, "Oathbearer Steward", id=9000007, role="Thickmuck Pit", title="Upgrade Merchant", keep=4},
            },
            [3] = {
                {47190, 54563, 7070, "Oathbearer Steward", id=9000007, role="Badmoon Hole", title="Upgrade Merchant", keep=10},
                {27540, 21578, 8806, "Oathbearer Steward", id=9000007, role="Ironskin Skar", title="Upgrade Merchant", keep=9},
            },
            [5] = {
                {38603, 36277, 13100, "Oathbearer Steward", id=9000007, role="Bloodfist Rock", title="Upgrade Merchant", keep=7},
                {1533, 34335, 13056, "Oathbearer Steward", id=9000007, role="Karak Karag", title="Upgrade Merchant", keep=8},
            },
            [7] = {
                {32668, 35663, 7232, "Oathbearer Steward", id=9000007, role="Dok Karaz", title="Upgrade Merchant", keep=1},
            },
            [8] = {
                {1879, 15449, 10816, "Oathbearer Steward", id=9000007, role="Gnol Baraz", title="Upgrade Merchant", keep=3},
            },
            [9] = {
                {46468, 19538, 11102, "Oathbearer Steward", id=9000007, role="Karaz Drengi", title="Upgrade Merchant", keep=5},
                {35511, 47089, 10447, "Oathbearer Steward", id=9000007, role="Kazad Dammaz", title="Upgrade Merchant", keep=6},
            },
            [101] = {
                {1535, 55648, 8028, "Griffon Steward", id=9000006, role="Stonetroll Keep", title="Upgrade Merchant", keep=12},
            },
            [102] = {
                {5599, 55856, 16031, "Griffon Steward", id=9000006, role="Stoneclaw Castle", title="Upgrade Merchant", keep=14},
            },
            [103] = {
                {39444, 42018, 15154, "Griffon Steward", id=9000006, role="Charon's Citadel", title="Upgrade Merchant", keep=20},
                {31992, 8056, 14392, "Griffon Steward", id=9000006, role="Zimmeron's Hold", title="Upgrade Merchant", keep=19},
            },
            [105] = {
                {36254, 10851, 15468, "Griffon Steward", id=9000006, role="Garrison of Skulls", title="Upgrade Merchant", keep=18},
                {35845, 63013, 16793, "Griffon Steward", id=9000006, role="Southern Garrison", title="Upgrade Merchant", keep=17},
            },
            [107] = {
                {40333, 2931, 5810, "Griffon Steward", id=9000006, role="Mandred's Hold", title="Upgrade Merchant", keep=11},
            },
            [108] = {
                {39101, 7309, 13270, "Griffon Steward", id=9000006, role="Passwatch Castle", title="Upgrade Merchant", keep=13},
            },
            [109] = {
                {22225, 60361, 17295, "Griffon Steward", id=9000006, role="Morr's Repose", title="Upgrade Merchant", keep=16},
                {31793, 26455, 19822, "Griffon Steward", id=9000006, role="Wilhelm's Fist", title="Upgrade Merchant", keep=15},
            },
            [201] = {
                {33565, 47313, 7147, "Shining Steward", id=9000005, role="Spite's Reach", title="Upgrade Merchant", keep=22},
            },
            [202] = {
                {30119, 53240, 5272, "Shining Steward", id=9000005, role="Ghrond's Sacristy", title="Upgrade Merchant", keep=24},
            },
            [203] = {
                {1183, 30870, 7382, "Shining Steward", id=9000005, role="Hatred's Way", title="Upgrade Merchant", keep=29},
            },
            [205] = {
                {38874, 30091, 12716, "Shining Steward", id=9000005, role="Covenant of Flame", title="Upgrade Merchant", keep=27},
                {19920, 30994, 9310, "Shining Steward", id=9000005, role="Drakebreaker's Scourge", title="Upgrade Merchant", keep=28},
            },
            [207] = {
                {33441, 34947, 6914, "Shining Steward", id=9000005, role="Cascades of Thunder", title="Upgrade Merchant", keep=21},
            },
            [208] = {
                {16048, 15977, 5639, "Shining Steward", id=9000005, role="The Well of Qhaysh", title="Upgrade Merchant", keep=23},
            },
            [209] = {
                {55534, 35125, 6821, "Shining Steward", id=9000005, role="Arbor of Light", title="Upgrade Merchant", keep=25},
                {16619, 39332, 8387, "Shining Steward", id=9000005, role="Pillars of Remembrance", title="Upgrade Merchant", keep=26},
            },
        },
        [2] = {
            [1] = {
                {34077, 32035, 3824, "Bloody Sun Steward", id=9000004, role="Fangbreaka Swamp", title="Upgrade Merchant", keep=2},
            },
            [2] = {
                {21312, 40425, 5216, "Bloody Sun Steward", id=9000004, role="Thickmuck Pit", title="Upgrade Merchant", keep=4},
            },
            [3] = {
                {47190, 54563, 7070, "Bloody Sun Steward", id=9000004, role="Badmoon Hole", title="Upgrade Merchant", keep=10},
                {27540, 21578, 8806, "Bloody Sun Steward", id=9000004, role="Ironskin Skar", title="Upgrade Merchant", keep=9},
            },
            [5] = {
                {38603, 36277, 13100, "Bloody Sun Steward", id=9000004, role="Bloodfist Rock", title="Upgrade Merchant", keep=7},
                {1533, 34335, 13056, "Bloody Sun Steward", id=9000004, role="Karak Karag", title="Upgrade Merchant", keep=8},
            },
            [7] = {
                {32668, 35663, 7232, "Bloody Sun Steward", id=9000004, role="Dok Karaz", title="Upgrade Merchant", keep=1},
            },
            [8] = {
                {1879, 15449, 10816, "Bloody Sun Steward", id=9000004, role="Gnol Baraz", title="Upgrade Merchant", keep=3},
            },
            [9] = {
                {46468, 19538, 11102, "Bloody Sun Steward", id=9000004, role="Karaz Drengi", title="Upgrade Merchant", keep=5},
                {35511, 47089, 10447, "Bloody Sun Steward", id=9000004, role="Kazad Dammaz", title="Upgrade Merchant", keep=6},
            },
            [101] = {
                {1535, 55648, 8028, "Raven Host Steward", id=9000003, role="Stonetroll Keep", title="Upgrade Merchant", keep=12},
            },
            [102] = {
                {5599, 55856, 16031, "Raven Host Steward", id=9000003, role="Stoneclaw Castle", title="Upgrade Merchant", keep=14},
            },
            [103] = {
                {39444, 42018, 15154, "Raven Host Steward", id=9000003, role="Charon's Citadel", title="Upgrade Merchant", keep=20},
                {31992, 8056, 14392, "Raven Host Steward", id=9000003, role="Zimmeron's Hold", title="Upgrade Merchant", keep=19},
            },
            [105] = {
                {36254, 10851, 15468, "Raven Host Steward", id=9000003, role="Garrison of Skulls", title="Upgrade Merchant", keep=18},
                {35845, 63013, 16793, "Raven Host Steward", id=9000003, role="Southern Garrison", title="Upgrade Merchant", keep=17},
            },
            [107] = {
                {40333, 2931, 5810, "Raven Host Steward", id=9000003, role="Mandred's Hold", title="Upgrade Merchant", keep=11},
            },
            [108] = {
                {39101, 7309, 13270, "Raven Host Steward", id=9000003, role="Passwatch Castle", title="Upgrade Merchant", keep=13},
            },
            [109] = {
                {22225, 60361, 17295, "Raven Host Steward", id=9000003, role="Morr's Repose", title="Upgrade Merchant", keep=16},
                {31793, 26455, 19822, "Raven Host Steward", id=9000003, role="Wilhelm's Fist", title="Upgrade Merchant", keep=15},
            },
            [201] = {
                {33565, 47313, 7147, "Uthorin Steward", id=9000002, role="Spite's Reach", title="Upgrade Merchant", keep=22},
            },
            [202] = {
                {30119, 53240, 5272, "Uthorin Steward", id=9000002, role="Ghrond's Sacristy", title="Upgrade Merchant", keep=24},
            },
            [203] = {
                {1183, 30870, 7382, "Uthorin Steward", id=9000002, role="Hatred's Way", title="Upgrade Merchant", keep=29},
            },
            [205] = {
                {38874, 30091, 12716, "Uthorin Steward", id=9000002, role="Covenant of Flame", title="Upgrade Merchant", keep=27},
                {19920, 30994, 9310, "Uthorin Steward", id=9000002, role="Drakebreaker's Scourge", title="Upgrade Merchant", keep=28},
            },
            [207] = {
                {33441, 34947, 6914, "Uthorin Steward", id=9000002, role="Cascades of Thunder", title="Upgrade Merchant", keep=21},
            },
            [208] = {
                {16048, 15977, 5639, "Uthorin Steward", id=9000002, role="The Well of Qhaysh", title="Upgrade Merchant", keep=23},
            },
            [209] = {
                {55534, 35125, 6821, "Uthorin Steward", id=9000002, role="Arbor of Light", title="Upgrade Merchant", keep=25},
                {16619, 39332, 8387, "Uthorin Steward", id=9000002, role="Pillars of Remembrance", title="Upgrade Merchant", keep=26},
            },
        },
    },
    ["L"] = { -- Mailboxes
        [1] = {
            [1] = {
                {2878, 23124, 5844, "Mailbox", id=44},
                {12652, 5701, 5866, "Mailbox", id=44},
                {39125, 44115, 4600, "Mailbox", id=44},
                {55230, 14028, 4744, "Mailbox", id=44},
                {56050, 42627, 4800, "Mailbox", id=44},
            },
            [2] = {
                {10799, 39206, 6120, "Mailbox", id=44},
                {12935, 16842, 5504, "Mailbox", id=44},
                {15880, 33633, 5323, "Mailbox", id=44},
                {33336, 12949, 5984, "Mailbox", id=44},
                {46208, 14560, 8336, "Mailbox", id=44},
            },
            [3] = {
                {33599, 19898, 11288, "Mailbox", id=44},
                {36474, 45970, 9784, "Mailbox", id=44},
                {46685, 6231, 10017, "Mailbox", id=44},
                {52099, 9920, 10072, "Mailbox", id=44},
            },
            [5] = {
                {4037, 7226, 11643, "Mailbox", id=44},
                {12201, 25898, 11480, "Mailbox", id=44},
                {36469, 11748, 10672, "Mailbox", id=44},
                {55597, 24055, 11281, "Mailbox", id=44},
            },
            [6] = {
                {22404, 40364, 8865, "Mailbox", id=44},
                {45615, 31359, 7338, "Mailbox", id=44},
                {54921, 17329, 8976, "Mailbox", id=44},
            },
            [7] = {
                {22382, 43741, 5176, "Mailbox", id=44},
                {31434, 49990, 5586, "Mailbox", id=44},
            },
            [8] = {
                {36148, 21212, 7908, "Mailbox", id=44},
                {46114, 58999, 5604, "Mailbox", id=44},
            },
            [9] = {
                {13865, 10359, 14664, "Mailbox", id=44},
                {15060, 43056, 11504, "Mailbox", id=44},
                {27189, 6687, 11608, "Mailbox", id=44},
            },
            [11] = {
                {4396, 17417, 9303, "Mailbox", id=44},
                {7165, 24585, 6980, "Mailbox", id=44},
                {43569, 18034, 7358, "Mailbox", id=44},
            },
            [62] = {
                {7105, 21813, 29469, "Mailbox", id=620114},
                {12731, 22214, 28937, "Mailbox", id=620114},
                {16871, 29183, 10954, "Mailbox", id=620114},
                {17293, 36767, 10954, "Mailbox", id=620114},
                {21495, 39905, 11784, "Mailbox", id=620114},
                {21676, 25007, 11906, "Mailbox", id=620114},
                {21689, 28690, 10954, "Mailbox", id=620114},
                {23058, 33512, 10958, "Mailbox", id=620114},
                {23764, 38995, 10955, "Mailbox", id=620114},
                {25034, 33406, 10955, "Mailbox", id=620114},
                {25639, 44686, 10955, "Mailbox", id=620114},
                {29081, 36289, 10929, "Mailbox", id=620114},
                {29323, 45106, 11083, "Mailbox", id=620114},
                {30415, 32336, 10956, "Mailbox", id=620114},
                {31300, 34543, 10990, "Mailbox", id=620114},
                {33458, 28199, 12382, "Mailbox", id=620114},
                {33478, 38886, 10954, "Mailbox", id=620114},
                {33484, 34239, 10954, "Mailbox", id=620114},
                {36549, 40010, 11790, "Mailbox", id=620114},
                {38304, 30998, 10954, "Mailbox", id=620114},
                {40235, 37183, 10953, "Mailbox", id=620114},
            },
            [100] = {
                {55021, 58031, 5933, "Mailbox", id=44},
            },
            [101] = {
                {6972, 25293, 11424, "Mailbox", id=44},
                {17939, 52952, 5840, "Mailbox", id=44},
                {40631, 61075, 4136, "Mailbox", id=44},
            },
            [102] = {
                {4783, 29287, 16776, "Mailbox", id=44},
                {11098, 59410, 16054, "Mailbox", id=44},
                {35316, 56811, 14202, "Mailbox", id=44},
                {43282, 57522, 14384, "Mailbox", id=44},
            },
            [103] = {
                {19930, 62655, 13395, "Mailbox", id=44},
                {47850, 36456, 15133, "Mailbox", id=44},
                {54158, 45563, 13744, "Mailbox", id=44},
                {61220, 5298, 14465, "Mailbox", id=44},
            },
            [105] = {
                {12293, 56625, 14577, "Mailbox", id=44},
                {14874, 50274, 13199, "Mailbox", id=44},
                {15854, 37175, 13640, "Mailbox", id=44},
                {27726, 24614, 13484, "Mailbox", id=44},
            },
            [106] = {
                {19662, 27353, 5240, "Mailbox", id=44},
                {26545, 54938, 7848, "Mailbox", id=44},
                {28274, 20054, 5158, "Mailbox", id=44},
                {32615, 18981, 4761, "Mailbox", id=44},
            },
            [107] = {
                {30952, 27453, 4719, "Mailbox", id=44},
                {49036, 50205, 5649, "Mailbox", id=44},
                {53135, 2156, 4888, "Mailbox", id=44},
            },
            [108] = {
                {44932, 43460, 9136, "Mailbox", id=44},
                {61705, 11011, 7592, "Mailbox", id=44},
            },
            [109] = {
                {7813, 33779, 16183, "Mailbox", id=44},
                {17954, 16920, 21928, "Mailbox", id=44},
                {25545, 12437, 17128, "Mailbox", id=44},
            },
            [110] = {
                {6614, 3820, 16421, "Mailbox", id=44},
            },
            [162] = {
                {20737, 37999, 12328, "Mailbox", id=44},
                {24210, 48879, 13668, "Mailbox", id=44},
                {25930, 35006, 12584, "Mailbox", id=44},
                {31105, 28994, 12360, "Mailbox", id=44},
                {37249, 40904, 12344, "Mailbox", id=44},
            },
            [191] = {
                {60240, 45110, 10269, "Mailbox", id=44},
            },
            [200] = {
                {44367, 47258, 4820, "Mailbox", id=44},
                {44424, 27188, 7066, "Mailbox", id=44},
                {48424, 14166, 8124, "Mailbox", id=44},
            },
            [201] = {
                {38232, 13483, 5968, "Mailbox", id=44},
                {46751, 42250, 6473, "Mailbox", id=44},
                {52275, 41126, 7160, "Mailbox", id=44},
                {60477, 10750, 5872, "Mailbox", id=44},
            },
            [202] = {
                {27878, 9206, 8872, "Mailbox", id=44},
                {41924, 55355, 5136, "Mailbox", id=44},
                {46102, 34457, 6768, "Mailbox", id=44},
                {59603, 10554, 11368, "Mailbox", id=44},
            },
            [203] = {
                {17139, 50285, 14361, "Mailbox", id=44},
                {27899, 38307, 9928, "Mailbox", id=44},
                {49469, 50904, 13304, "Mailbox", id=44},
            },
            [205] = {
                {1300, 24830, 4896, "Mailbox", id=44},
                {2763, 55200, 11408, "Mailbox", id=44},
                {7047, 47481, 9272, "Mailbox", id=44},
                {46082, 22618, 6400, "Mailbox", id=44},
                {61523, 20532, 5120, "Mailbox", id=44},
            },
            [206] = {
                {47729, 10143, 7083, "Mailbox", id=44},
                {52381, 1507, 4976, "Mailbox", id=44},
                {54063, 31684, 7800, "Mailbox", id=44},
            },
            [207] = {
                {44841, 41262, 7541, "Mailbox", id=44},
                {52471, 10798, 7515, "Mailbox", id=44},
            },
            [208] = {
                {52138, 4882, 8360, "Mailbox", id=44},
                {54609, 44030, 9264, "Mailbox", id=44},
            },
            [209] = {
                {20868, 19577, 6072, "Mailbox", id=44},
                {35391, 25879, 6104, "Mailbox", id=44},
                {62101, 12193, 4650, "Mailbox", id=44},
            },
        },
        [2] = {
            [1] = {
                {20973, 6552, 5808, "Mailbox", id=132},
                {23824, 24490, 6202, "Mailbox", id=132},
            },
            [2] = {
                {16570, 4661, 6935, "Mailbox", id=132},
                {46075, 46165, 4180, "Mailbox", id=132},
            },
            [3] = {
                {10070, 14335, 10576, "Mailbox", id=132},
                {17855, 62988, 9144, "Mailbox", id=132},
                {21637, 36156, 9999, "Mailbox", id=132},
            },
            [5] = {
                {11428, 39844, 10762, "Mailbox", id=132},
                {13249, 60730, 9584, "Mailbox", id=132},
                {38600, 55648, 10840, "Mailbox", id=132},
                {57472, 44490, 11089, "Mailbox", id=132},
            },
            [6] = {
                {58610, 38659, 6904, "Mailbox", id=132},
                {62131, 15413, 9318, "Mailbox", id=132},
            },
            [7] = {
                {8615, 31216, 4232, "Mailbox", id=132},
                {28153, 19753, 4308, "Mailbox", id=132},
                {32652, 60738, 5116, "Mailbox", id=132},
                {40659, 42363, 5568, "Mailbox", id=132},
                {55877, 27318, 4441, "Mailbox", id=132},
            },
            [8] = {
                {4831, 52042, 5604, "Mailbox", id=132},
                {31052, 35916, 5538, "Mailbox", id=132},
                {32385, 57922, 7787, "Mailbox", id=132},
                {32883, 9453, 7015, "Mailbox", id=132},
                {47636, 27389, 5128, "Mailbox", id=132},
            },
            [9] = {
                {37153, 51932, 9631, "Mailbox", id=132},
                {39759, 32787, 14722, "Mailbox", id=132},
                {39945, 39841, 11602, "Mailbox", id=132},
                {51631, 57135, 10000, "Mailbox", id=132},
            },
            [11] = {
                {3079, 25117, 6984, "Mailbox", id=132},
                {7357, 18378, 8462, "Mailbox", id=132},
                {17686, 53869, 6144, "Mailbox", id=132},
                {40066, 52900, 6859, "Mailbox", id=132},
            },
            [61] = {
                {21192, 28880, 10930, "Mailbox", id=610038},
                {21200, 24973, 11650, "Mailbox", id=610038},
                {23120, 36410, 9449, "Mailbox", id=610038},
                {23430, 32194, 13978, "Mailbox", id=610038},
                {25624, 27147, 10288, "Mailbox", id=610038},
                {27733, 33809, 10544, "Mailbox", id=610038},
                {28657, 23526, 10339, "Mailbox", id=610038},
                {28779, 35533, 13087, "Mailbox", id=610038},
                {29802, 37586, 11081, "Mailbox", id=610038},
                {32121, 26431, 10032, "Mailbox", id=610038},
                {32323, 32404, 10439, "Mailbox", id=610038},
                {33447, 16712, 9999, "Mailbox", id=610038},
                {35467, 29353, 10287, "Mailbox", id=610038},
                {36064, 38014, 11081, "Mailbox", id=610038},
                {36197, 24371, 10289, "Mailbox", id=610038},
                {38138, 29055, 10287, "Mailbox", id=610038},
                {38759, 32458, 10544, "Mailbox", id=610038},
                {42388, 38482, 7936, "Mailbox", id=610038},
            },
            [100] = {
                {33281, 13480, 6535, "Mailbox", id=132},
                {35539, 31996, 5245, "Mailbox", id=132},
            },
            [101] = {
                {12089, 61750, 5526, "Mailbox", id=132},
                {42328, 39213, 4060, "Mailbox", id=132},
                {53612, 17390, 8464, "Mailbox", id=132},
            },
            [102] = {
                {35200, 32268, 17896, "Mailbox", id=132},
                {49221, 20633, 17112, "Mailbox", id=132},
            },
            [103] = {
                {3421, 6919, 17163, "Mailbox", id=132},
                {11603, 47108, 14392, "Mailbox", id=132},
                {24354, 30315, 14382, "Mailbox", id=132},
            },
            [104] = {
                {8513, 46292, 19637, "Mailbox", id=132},
            },
            [105] = {
                {6351, 10488, 14942, "Mailbox", id=132},
                {43247, 38603, 14941, "Mailbox", id=132},
                {45970, 48119, 16057, "Mailbox", id=132},
                {50125, 8085, 16912, "Mailbox", id=132},
            },
            [106] = {
                {39796, 4200, 4818, "Mailbox", id=132},
                {41619, 761, 4816, "Mailbox", id=132},
                {57586, 20672, 6983, "Mailbox", id=132},
            },
            [107] = {
                {8640, 27926, 5050, "Mailbox", id=132},
                {27840, 5338, 5008, "Mailbox", id=132},
                {53731, 13728, 5184, "Mailbox", id=132},
            },
            [108] = {
                {3003, 30209, 6775, "Mailbox", id=132},
                {16145, 3139, 11360, "Mailbox", id=132},
                {20766, 6363, 11960, "Mailbox", id=132},
                {41397, 5324, 11088, "Mailbox", id=132},
            },
            [109] = {
                {34881, 52977, 16368, "Mailbox", id=132},
                {39807, 31174, 16424, "Mailbox", id=132},
                {45933, 34961, 17472, "Mailbox", id=132},
                {48875, 8792, 16400, "Mailbox", id=132},
            },
            [161] = {
                {19858, 35462, 17186, "Mailbox", id=132},
                {28233, 32339, 17218, "Mailbox", id=132},
                {29126, 36141, 16934, "Mailbox", id=132},
                {29417, 42555, 17101, "Mailbox", id=132},
                {30947, 51207, 17350, "Mailbox", id=132},
                {46582, 36400, 16775, "Mailbox", id=132},
            },
            [191] = {
                {56714, 7302, 10365, "Mailbox", id=44},
            },
            [200] = {
                {4144, 11892, 8462, "Mailbox", id=132},
                {12748, 52701, 9008, "Mailbox", id=132},
                {13763, 31788, 7791, "Mailbox", id=132},
                {26303, 56460, 4722, "Mailbox", id=132},
            },
            [201] = {
                {5333, 10685, 5936, "Mailbox", id=132},
                {17920, 37318, 6488, "Mailbox", id=132},
                {24063, 51730, 7172, "Mailbox", id=132},
                {36256, 9129, 5749, "Mailbox", id=132},
            },
            [202] = {
                {5253, 11780, 3912, "Mailbox", id=132},
                {5489, 45377, 4232, "Mailbox", id=132},
                {17398, 53079, 3912, "Mailbox", id=132},
                {23637, 22151, 6195, "Mailbox", id=132},
            },
            [203] = {
                {1790, 22909, 5928, "Mailbox", id=132},
                {28696, 24409, 6312, "Mailbox", id=132},
                {45572, 7229, 3784, "Mailbox", id=132},
            },
            [205] = {
                {1134, 10040, 4016, "Mailbox", id=132},
                {26861, 17325, 4720, "Mailbox", id=132},
                {52199, 46421, 10123, "Mailbox", id=132},
                {53467, 47602, 10120, "Mailbox", id=132},
            },
            [206] = {
                {20051, 14055, 7266, "Mailbox", id=132},
                {21129, 26161, 10072, "Mailbox", id=132},
            },
            [207] = {
                {5782, 10236, 6456, "Mailbox", id=132},
                {15371, 36628, 6464, "Mailbox", id=132},
            },
            [208] = {
                {8889, 34936, 3792, "Mailbox", id=132},
                {9362, 5647, 4202, "Mailbox", id=132},
                {11699, 5392, 4430, "Mailbox", id=132},
            },
            [209] = {
                {1189, 54741, 7216, "Mailbox", id=132},
                {20629, 45269, 6237, "Mailbox", id=132},
                {27546, 42000, 5184, "Mailbox", id=132},
                {44410, 44897, 5376, "Mailbox", id=132},
            },
        },
    },
    ["O"] = { -- Guild registrars
        [1] = {
            [62] = {
                {33485, 35184, 10954, "Rundal Dalfsson", id=1003469},
            },
            [110] = {
                {7679, 2383, 16754, "Guntram Schreiber", id=924},
            },
            [162] = {
                {18862, 49683, 13735, "Guntram Schreiber", id=924},
            },
        },
        [2] = {
            [61] = {
                {28517, 26277, 10288, "Skotgurk Da Writa", id=1004067},
            },
            [104] = {
                {6541, 49721, 19080, "Astrid Ragnein", id=1757},
            },
            [161] = {
                {32986, 29432, 17415, "Astrid Ragnein", id=1757},
            },
        },
    },
    ["Q"] = { -- Quartermasters
        [1] = {
            [1] = {
                {39945, 42097, 4593, "Griffon Master-at-Arms", id=98894},
            },
            [2] = {
                {15187, 34605, 5328, "Griffon Master-at-Arms", id=98894},
            },
            [3] = {
                {45382, 8125, 9960, "Griffon Master-at-Arms", id=98894},
            },
            [5] = {
                {37043, 10316, 10592, "Griffon Master-at-Arms", id=98894},
            },
            [6] = {
                {56114, 17878, 8976, "Griffon Master-at-Arms", id=98894},
            },
            [7] = {
                {22441, 43931, 5176, "Griffon Master-at-Arms", id=98894},
            },
            [8] = {
                {33789, 24666, 7420, "Griffon Master-at-Arms", id=98894},
            },
            [9] = {
                {26995, 6657, 11608, "Griffon Master-at-Arms", id=98894},
            },
            [62] = {
                {32233, 35742, 10990, "War Room Supplier", id=1003068, hall=62},
            },
            [101] = {
                {41585, 59961, 4136, "Griffon Master-at-Arms", id=98894},
            },
            [102] = {
                {34357, 55512, 14176, "Griffon Master-at-Arms", id=98894},
            },
            [103] = {
                {48152, 37572, 15144, "Griffon Master-at-Arms", id=98894},
            },
            [105] = {
                {16623, 37192, 13640, "Griffon Master-at-Arms", id=98894},
            },
            [106] = {
                {28869, 19948, 5104, "Griffon Master-at-Arms", id=98894},
            },
            [109] = {
                {25521, 13184, 17128, "Griffon Master-at-Arms", id=98894},
            },
            [198] = {
                {17041, 49312, 28012, "Lieutenant Berkel", id=1000881, hall=162},
            },
            [200] = {
                {44640, 49483, 4875, "Griffon Master-at-Arms", id=98894},
            },
            [201] = {
                {46875, 42184, 6472, "Griffon Master-at-Arms", id=98894},
            },
            [202] = {
                {41193, 54590, 5000, "Griffon Master-at-Arms", id=98894},
            },
            [203] = {
                {28637, 40259, 9928, "Griffon Master-at-Arms", id=98894},
            },
            [205] = {
                {973, 24278, 4896, "Griffon Master-at-Arms", id=98894},
            },
            [209] = {
                {35615, 26075, 6104, "Griffon Master-at-Arms", id=98894},
            },
        },
        [2] = {
            [1] = {
                {24141, 24684, 6189, "Raven Host Master-at-Arms", id=98569},
            },
            [2] = {
                {47013, 44810, 4169, "Raven Host Master-at-Arms", id=98569},
            },
            [3] = {
                {16744, 63146, 9000, "Raven Host Master-at-Arms", id=98569},
            },
            [5] = {
                {38575, 55335, 10840, "Raven Host Master-at-Arms", id=98569},
            },
            [7] = {
                {41466, 43189, 5560, "Raven Host Master-at-Arms", id=98569},
            },
            [8] = {
                {33779, 9620, 7030, "Raven Host Master-at-Arms", id=98569},
            },
            [9] = {
                {36955, 52615, 9680, "Raven Host Master-at-Arms", id=98569},
            },
            [11] = {
                {6273, 19626, 8456, "Raven Host Master-at-Arms", id=98569},
            },
            [61] = {
                {29413, 25265, 10332, "Waaagh Qwartermasta", id=1004066, hall=61},
            },
            [103] = {
                {22878, 31817, 14564, "Raven Host Master-at-Arms", id=98569},
            },
            [105] = {
                {43639, 37119, 14896, "Raven Host Master-at-Arms", id=98569},
            },
            [106] = {
                {41621, 4617, 4794, "Raven Host Master-at-Arms", id=98569},
            },
            [107] = {
                {26516, 6179, 4960, "Raven Host Master-at-Arms", id=98569},
            },
            [108] = {
                {20975, 6837, 11950, "Raven Host Master-at-Arms", id=98569},
            },
            [109] = {
                {39914, 32449, 16424, "Raven Host Master-at-Arms", id=98569},
            },
            [161] = {
                {21878, 35045, 16214, "Blomp", id=5250989},
            },
            [178] = {
                {28744, 26545, 20386, "Elisia Bloodraven", id=2128, hall=161},
            },
            [200] = {
                {25917, 57493, 4700, "Raven Host Master-at-Arms", id=98569},
            },
            [201] = {
                {23520, 51548, 7224, "Raven Host Master-at-Arms", id=98569},
            },
            [202] = {
                {17143, 52878, 3896, "Raven Host Master-at-Arms", id=98569},
            },
            [203] = {
                {27936, 24377, 6312, "Raven Host Master-at-Arms", id=98569},
            },
            [205] = {
                {52283, 45203, 9992, "Raven Host Master-at-Arms", id=98569},
            },
            [209] = {
                {27181, 42060, 5184, "Raven Host Master-at-Arms", id=98569},
            },
        },
    },
    ["R"] = { -- Renown trainers
        [1] = {
            [4] = {
                {33452, 6897, 8202, "Oathbearer Siege Trainer", id=9000017, role="Fortress", title="Renown Trainer"},
            },
            [6] = {
                {56139, 16213, 8976, "Bull Jorgesson", id=1159},
            },
            [8] = {
                {34638, 24154, 7420, "Bull Jorgesson", id=1159},
            },
            [10] = {
                {30207, 54940, 13718, "Oathbearer Siege Trainer", id=9000017, role="Fortress", title="Renown Trainer"},
            },
            [62] = {
                {31145, 37107, 10951, "Anud Proudshield", id=1003492},
                {26003, 38644, 10969, "Dunfar Ironskull", id=1003490},
                {7958, 21544, 29460, "Korgan Dragonborn", id=1003216},
            },
            [104] = {
                {19374, 64706, 13137, "Griffon Siege Trainer", id=9000018, role="Fortress", title="Renown Trainer"},
            },
            [106] = {
                {28646, 19333, 5104, "Reginald Vance", id=670},
            },
            [110] = {
                {4920, 3515, 16776, "Magda Schwarzenhorn", id=1434},
                {5148, 3150, 16776, "Sturm the Hunter", id=917},
                {21922, 16561, 17478, "Griffon Siege Trainer", id=9000018, role="Fortress", title="Renown Trainer"},
            },
            [162] = {
                {15651, 38055, 12572, "Magda Schwarzenhorn", id=1434},
                {19375, 48752, 13734, "Magda Schwarzenhorn", id=1434},
                {15214, 38493, 12572, "Sturm the Hunter", id=917},
            },
            [191] = {
                {61036, 45282, 10248, "Laefwyn Waterspring", id=93579},
            },
            [200] = {
                {44293, 47750, 4820, "Tansolthril Tendersong", id=1575},
            },
            [204] = {
                {62455, 32608, 6253, "Shining Siege Trainer", id=9000021, role="Fortress", title="Renown Trainer"},
            },
            [210] = {
                {14356, 32776, 8976, "Shining Siege Trainer", id=9000021, role="Fortress", title="Renown Trainer"},
            },
            [413] = {
                {46442, 21368, 8670, "Seral the Fearless", id=2005012},
            },
        },
        [2] = {
            [4] = {
                {31013, 16430, 10498, "Bloody Sun Siege Trainer", id=9000016, role="Fortress", title="Renown Trainer"},
            },
            [10] = {
                {24430, 63300, 11808, "Bloody Sun Siege Trainer", id=9000016, role="Fortress", title="Renown Trainer"},
            },
            [11] = {
                {8048, 18206, 8464, "Tofuz Gutsticka", id=1005},
            },
            [61] = {
                {34419, 16514, 10031, "Frag Glerock", id=1004230},
                {21866, 26292, 11708, "Kleeba Batbrainz", id=1004056},
                {23502, 31716, 13978, "Skullcrusha Oof", id=1004040},
            },
            [104] = {
                {6708, 49627, 19080, "Arinbjorn Frostheart", id=27539},
                {6448, 49440, 19091, "Jona Silentsoul", id=28103},
                {20722, 52683, 16057, "Raven Host Siege Trainer", id=9000019, role="Fortress", title="Renown Trainer"},
            },
            [106] = {
                {40010, 4003, 4822, "Davos the Blighted", id=379},
            },
            [110] = {
                {22178, 2331, 17075, "Raven Host Siege Trainer", id=9000019, role="Fortress", title="Renown Trainer"},
            },
            [161] = {
                {23201, 36465, 17198, "Arinbjorn Frostheart", id=27539},
                {29109, 53380, 17363, "Arinbjorn Frostheart", id=27539},
                {41745, 35393, 15321, "Arinbjorn Frostheart", id=27539},
                {21883, 37799, 17195, "Jona Silentsoul", id=28103},
                {30845, 56081, 17441, "Reva Silentscythe", id=1000691},
            },
            [191] = {
                {58133, 8605, 10328, "Vareich Paleshroud", id=93746},
            },
            [200] = {
                {26310, 56828, 4700, "Ensalos Shadowstorm", id=1209},
            },
            [204] = {
                {48826, 29742, 10511, "Uthorin Siege Trainer", id=9000020, role="Fortress", title="Renown Trainer"},
            },
            [210] = {
                {3589, 34552, 6033, "Uthorin Siege Trainer", id=9000020, role="Fortress", title="Renown Trainer"},
            },
            [413] = {
                {40180, 22791, 8670, "Skretrerk Zik", id=2005009},
            },
        },
    },
    ["S"] = { -- Name registrars
        [1] = {
            [62] = {
                {28626, 26580, 12072, "Royal Reception", id=1003470},
            },
            [162] = {
                {26583, 29868, 12712, "Registrar Harlen", id=20245},
            },
        },
        [2] = {
            [61] = {
                {33935, 37383, 10706, "Bloodwrita Triks", id=1004240},
            },
            [161] = {
                {31238, 25028, 16849, "Saldis Stormrend", id=33286},
            },
        },
    },
    ["T"] = { -- Craft trainers
        [1] = {
            [6] = {
                {45965, 30817, 7344, "Brewmeister Melba", id=644, role="Apothecary", title="Apothecary"},
                {44044, 30388, 7410, "Thorgil Thrungrothason", id=625, role="Butchering", title="Butcher"},
                {46145, 30116, 7344, "Balagil Axegrinder", id=595, role="Cultivating", title="Cultivator"},
                {43808, 30453, 7344, "Morden Snowbeard", id=3913, role="Magical Salvaging", title="Salvager"},
                {46219, 30033, 7344, "Bergul Chiselstone", id=619, role="Scavenging", title="Scavenger"},
                {45690, 30153, 7420, "Dani Binasdotr", id=3919, role="Talisman Making", title="Hedge Wizard"},
            },
            [62] = {
                {23281, 31224, 10957, "Dern Bandor", id=1003016, role="Apothecary", title="Apothecary"},
                {24247, 32580, 11008, "Kadri Thorgun", id=1003014, role="Butchering", title="Butcher"},
                {22519, 32549, 10938, "Olka Dunkar", id=1003015, role="Cultivating", title="Cultivator"},
                {22585, 33426, 10938, "Skaldor Svensson", id=1003018, role="Magical Salvaging", title="Salvager"},
                {24093, 33344, 10938, "Hugnir Azbakaz", id=1003017, role="Scavenging", title="Scavenger"},
                {23290, 34737, 10958, "Valma Ankarsdottir", id=1003019, role="Talisman Making", title="Hedge Wizard"},
            },
            [106] = {
                {20099, 28333, 5462, "Ellene Weber", id=1546, role="Apothecary", title="Apothecary"},
                {19931, 27446, 5240, "Mekel Falkenheim", id=1540, role="Butchering", title="Butcher"},
                {21326, 27417, 5192, "Adric Baer", id=673, role="Cultivating", title="Cultivator"},
                {20164, 27900, 5462, "Dekmar Wulfmann", id=4668, role="Magical Salvaging", title="Salvager"},
                {20336, 28486, 5462, "Odwin Eisenhauer", id=4220, role="Scavenging", title="Scavenger"},
                {20694, 27539, 5247, "Aidan Bond", id=5034, role="Talisman Making", title="Hedge Wizard"},
            },
            [110] = {
                {6848, 3853, 16414, "Gesine Niederlitz", id=27439, role="Apothecary", title="Apothecary"},
                {6385, 4233, 16457, "Jorge Eckenhaus", id=811, role="Butchering", title="Butcher"},
                {8388, 3638, 16208, "Gerolf Vinebrow", id=804, role="Cultivating", title="Cultivator"},
                {9222, 2775, 16392, "Franklin Meisse", id=27447, role="Magical Salvaging", title="Salvager"},
                {7526, 4205, 16389, "Elsbeth Reiss", id=849, role="Scavenging", title="Scavenger"},
                {7522, 2166, 16912, "Lukas Gelderen", id=1433, role="Talisman Making", title="Hedge Wizard"},
            },
            [162] = {
                {24744, 32458, 12576, "Gesine Niederlitz", id=27439, role="Apothecary", title="Apothecary"},
                {26749, 33007, 12575, "Jorge Eckenhaus", id=811, role="Butchering", title="Butcher"},
                {24442, 34072, 12577, "Gerolf Vinebrow", id=804, role="Cultivating", title="Cultivator"},
                {26293, 32462, 12575, "Franklin Meisse", id=27447, role="Magical Salvaging", title="Salvager"},
                {26663, 32657, 12575, "Elsbeth Reiss", id=849, role="Scavenging", title="Scavenger"},
                {26675, 34066, 12577, "Lukas Gelderen", id=1433, role="Talisman Making", title="Hedge Wizard"},
            },
            [200] = {
                {44552, 26171, 7066, "Izidryal Moonfire", id=1408, role="Apothecary", title="Apothecary"},
                {44410, 26933, 7066, "Belisil Ithilblade", id=2385, role="Butchering", title="Butcher"},
                {43454, 26514, 7066, "Nalsolaire Bravebaugh", id=1406, role="Cultivating", title="Cultivator"},
                {43398, 27882, 7066, "Letealian Wingblade", id=2369, role="Magical Salvaging", title="Salvager"},
                {43694, 26657, 7066, "Talsalrir Glittermoon", id=182, role="Scavenging", title="Scavenger"},
                {44224, 25438, 7066, "Drilian Lightpath", id=1399, role="Talisman Making", title="Hedge Wizard"},
            },
        },
        [2] = {
            [11] = {
                {16589, 51814, 6128, "Groozle Garglegob", id=310, role="Apothecary", title="Apothecary"},
                {17844, 53751, 6130, "Kromorth Squigpounda", id=2134, role="Butchering", title="Butcher"},
                {15415, 54213, 6158, "Toofless Moguk", id=258, role="Cultivating", title="Cultivator"},
                {15320, 54644, 6138, "Da Slinka", id=326, role="Magical Salvaging", title="Salvager"},
                {16142, 52145, 6127, "Vag Mudlash", id=2135, role="Scavenging", title="Scavenger"},
                {14889, 54016, 6160, "Dripnose Shinymaka", id=316, role="Talisman Making", title="Hedge Wizard"},
            },
            [61] = {
                {35858, 26242, 10288, "Dempotz Izhelfy", id=1004199, role="Apothecary", title="Apothecary"},
                {35716, 25636, 10301, "Kutem Upnpeecez", id=1004198, role="Butchering", title="Butcher"},
                {37762, 27400, 10289, "Fulrot Greenthumbz", id=1004194, role="Cultivating", title="Cultivator"},
                {39323, 27649, 10297, "Rekkit Crusha", id=1004193, role="Magical Salvaging", title="Salvager"},
                {35544, 24847, 10297, "Finderz Keeperz", id=1004197, role="Scavenging", title="Scavenger"},
                {36885, 28538, 10503, "Greenseer Norbit", id=1004192, role="Talisman Making", title="Hedge Wizard"},
            },
            [100] = {
                {35672, 33034, 5067, "Vechkin Vilebrew", id=1641, role="Apothecary", title="Apothecary"},
                {35722, 33076, 5065, "Bagmaul the Glutton", id=99413, role="Butchering", title="Butcher"},
                {35670, 32971, 5070, "Vilhjajmur Witherfume", id=749, role="Cultivating", title="Cultivator"},
                {35760, 32773, 5072, "Torus Savageblade", id=1643, role="Magical Salvaging", title="Salvager"},
                {35716, 32847, 5072, "Hredric Taintblade", id=335, role="Scavenging", title="Scavenger"},
                {35868, 32817, 5072, "Anatai Blackreed", id=347, role="Talisman Making", title="Hedge Wizard"},
            },
            [104] = {
                {8987, 47474, 19824, "Doomseer Webbweaver", id=28742, role="Apothecary", title="Apothecary"},
                {7444, 46842, 19624, "Diedrick Goedbloed", id=1353, role="Butchering", title="Butcher"},
                {7885, 47262, 19624, "Spana Soulseed", id=1356, role="Cultivating", title="Cultivator"},
                {5466, 48959, 19672, "Traldor Leadgut", id=3664, role="Magical Salvaging", title="Salvager"},
                {5459, 48779, 19672, "Lorne Foulsteel", id=1358, role="Scavenging", title="Scavenger"},
                {5403, 48887, 19672, "Zarhen Stranglevine", id=3723, role="Talisman Making", title="Hedge Wizard"},
            },
            [161] = {
                {29769, 36613, 16871, "Doomseer Webbweaver", id=28742, role="Apothecary", title="Apothecary"},
                {31655, 37026, 16865, "Diedrick Goedbloed", id=1353, role="Butchering", title="Butcher"},
                {29796, 38488, 16873, "Spana Soulseed", id=1356, role="Cultivating", title="Cultivator"},
                {31413, 36586, 16869, "Traldor Leadgut", id=3664, role="Magical Salvaging", title="Salvager"},
                {31597, 36726, 16871, "Lorne Foulsteel", id=1358, role="Scavenging", title="Scavenger"},
                {31503, 38493, 16867, "Zarhen Stranglevine", id=3723, role="Talisman Making", title="Hedge Wizard"},
            },
            [200] = {
                {13450, 31837, 7757, "Erata Banefire", id=2216, role="Apothecary", title="Apothecary"},
                {12333, 31660, 7766, "Thraknul Redmist", id=1414, role="Butchering", title="Butcher"},
                {14106, 31286, 7813, "Viertix Weepingstar", id=2866, role="Cultivating", title="Cultivator"},
                {13124, 31831, 7756, "Tavrik Bladefire", id=3018, role="Magical Salvaging", title="Salvager"},
                {13299, 32108, 7756, "Ghurstak Palemoon", id=2221, role="Scavenging", title="Scavenger"},
                {12450, 32301, 7756, "Ezkar Cleaveheart", id=2958, role="Talisman Making", title="Hedge Wizard"},
            },
        },
    },
    ["U"] = { -- Auctioneers
        [1] = {
            [62] = {
                {25769, 35011, 10955, "Auctioneer Grimsdottir", id=1003471},
            },
            [110] = {
                {5618, 4605, 16560, "Aldus", id=1446},
                {5651, 4678, 16560, "Orella", id=1436},
            },
            [162] = {
                {25267, 34721, 12595, "Aldus", id=1446},
                {25441, 34750, 12595, "Orella", id=1436},
            },
        },
        [2] = {
            [61] = {
                {36297, 23054, 10345, "Masta Haggla", id=1004163},
            },
            [104] = {
                {5672, 49071, 19690, "Chieftain Korac", id=438},
                {5518, 48700, 19672, "Chieftain Reala", id=28101},
            },
            [161] = {
                {28130, 35543, 16844, "Chieftain Korac", id=438},
                {27970, 35337, 16849, "Chieftain Reala", id=28101},
            },
        },
    },
    ["V"] = { -- Guild vaults
        [1] = {
            [62] = {
                {25725, 31705, 10846, "Guildbanker Trommdum", id=1003467},
            },
            [110] = {
                {5034, 3216, 16776, "Vaultmaster Jervis", id=27438},
            },
            [162] = {
                {21883, 38029, 12375, "Vaultmaster Jervis", id=27438},
            },
        },
        [2] = {
            [61] = {
                {40633, 28486, 10176, "Vaultkeepa Prindrak", id=1004182},
            },
            [104] = {
                {6459, 49864, 19080, "Keeper Wrathwind", id=32582},
            },
            [161] = {
                {27953, 43265, 17017, "Keeper Wrathwind", id=32582},
            },
        },
    },
    ["W"] = { -- Guild halls
        [1] = {
            [62] = {
                {33386, 34926, 10953, "The War Room", id=620108, enterArea=24, objectName="Portal"},
            },
            [162] = {
                {17713, 49477, 14183, "Sigmar's Hammer", id=99644, enterZone=198},
            },
        },
        [2] = {
            [61] = {
                {28775, 26126, 10287, "WAAAGH! Room", id=610141, enterArea=22},
            },
            [161] = {
                {33411, 29218, 17353, "The Viper Pit", id=289, enterZone=178},
            },
        },
    },
    ["X"] = { -- Skaven tunnels
        [1] = {
            [1] = {
                {38915, 36315, 3640, "Damp Skaven Tunnel", id=98845, role="To Barak Varr", title="Two-way crossing", large=true},
                {27131, 40800, 3721, "Mossy Skaven Tunnel", id=99667, role="To Barak Varr", title="Two-way crossing", objectName="Kadrin Mines Entrance", large=true},
                {16377, 41547, 3736, "Withered Skaven Tunnel", id=100132, role="To Barak Varr", title="Two-way crossing", large=true},
            },
            [2] = {
                {37375, 53309, 4872, "Damp Skaven Tunnel", id=98845, role="To Black Fire Pass", title="Two-way crossing", large=true},
                {23730, 60546, 8297, "Mossy Skaven Tunnel", id=99667, role="To Black Fire Pass", title="Two-way crossing", objectName="Kadrin Mines Entrance", large=true},
                {26943, 46593, 5592, "Withered Skaven Tunnel", id=100132, role="To Black Fire Pass", title="Two-way crossing", large=true},
            },
            [3] = {
                {51613, 11919, 9972, "Skaven Tunnel", id=71000, role="One-way south to Greyshard Cliffs", title="From the Order warcamp", objectName="One-way Tunnel South"},
            },
            [7] = {
                {45677, 36515, 4168, "Damp Skaven Tunnel", id=98845, role="To Marshes of Madness", title="Two-way crossing", large=true},
                {31991, 41927, 4809, "Mossy Skaven Tunnel", id=99667, role="To Marshes of Madness", title="Two-way crossing", objectName="Kadrin Mines Entrance", large=true},
                {24255, 32267, 5344, "Withered Skaven Tunnel", id=100132, role="To Marshes of Madness", title="Two-way crossing", large=true},
            },
            [8] = {
                {27501, 26535, 5735, "Damp Skaven Tunnel", id=98845, role="To The Badlands", title="Two-way crossing", large=true},
                {20417, 23596, 5270, "Mossy Skaven Tunnel", id=99667, role="To The Badlands", title="Two-way crossing", objectName="Kadrin Mines Entrance", large=true},
                {18413, 14530, 6548, "Withered Skaven Tunnel", id=100132, role="To The Badlands", title="Two-way crossing", large=true},
            },
            [9] = {
                {21975, 3303, 12602, "Damp Skaven Tunnel", id=98845, role="One-way south to Snow Pass", title="From the Order warcamp"},
            },
            [201] = {
                {49668, 45108, 6976, "Cave", id=242, role="One-way to Ellyrion", title="Bladewatch to Shining Meadow", objectName="Portal"},
            },
        },
        [2] = {
            [1] = {
                {38915, 36315, 3640, "Damp Skaven Tunnel", id=98845, role="To Barak Varr", title="Two-way crossing", large=true},
                {27131, 40800, 3721, "Mossy Skaven Tunnel", id=99667, role="To Barak Varr", title="Two-way crossing", objectName="Kadrin Mines Entrance", large=true},
                {16377, 41547, 3736, "Withered Skaven Tunnel", id=100132, role="To Barak Varr", title="Two-way crossing", large=true},
            },
            [2] = {
                {37375, 53309, 4872, "Damp Skaven Tunnel", id=98845, role="To Black Fire Pass", title="Two-way crossing", large=true},
                {23730, 60546, 8297, "Mossy Skaven Tunnel", id=99667, role="To Black Fire Pass", title="Two-way crossing", objectName="Kadrin Mines Entrance", large=true},
                {26943, 46593, 5592, "Withered Skaven Tunnel", id=100132, role="To Black Fire Pass", title="Two-way crossing", large=true},
            },
            [3] = {
                {13908, 56742, 9437, "Skaven Tunnel", id=71001, role="One-way north to Brokefoot Ridge", title="From the Destruction warcamp", objectName="One-way Tunnel North"},
            },
            [7] = {
                {45677, 36515, 4168, "Damp Skaven Tunnel", id=98845, role="To Marshes of Madness", title="Two-way crossing", large=true},
                {31991, 41927, 4809, "Mossy Skaven Tunnel", id=99667, role="To Marshes of Madness", title="Two-way crossing", objectName="Kadrin Mines Entrance", large=true},
                {24255, 32267, 5344, "Withered Skaven Tunnel", id=100132, role="To Marshes of Madness", title="Two-way crossing", large=true},
            },
            [8] = {
                {27501, 26535, 5735, "Damp Skaven Tunnel", id=98845, role="To The Badlands", title="Two-way crossing", large=true},
                {20417, 23596, 5270, "Mossy Skaven Tunnel", id=99667, role="To The Badlands", title="Two-way crossing", objectName="Kadrin Mines Entrance", large=true},
                {18413, 14530, 6548, "Withered Skaven Tunnel", id=100132, role="To The Badlands", title="Two-way crossing", large=true},
            },
            [9] = {
                {45270, 55597, 10333, "Mossy Skaven Tunnel", id=99667, role="One-way north to Peak Pass", title="From the Destruction warcamp", objectName="Kadrin Mines Entrance"},
            },
            [201] = {
                {21970, 55091, 6991, "Cave", id=242, role="One-way to Ellyrion", title="Oath's End to Aenarion's Walk", objectName="Portal"},
            },
        },
    },
    ["Y"] = { -- Seasonal heralds
        [1] = {
            [62] = {
                {11782, 21984, 29007, "Wyvernslayer Thorrek", id=99747, role="Eastern Wyvern Hunt", title="Claim rewards"},
                {11885, 24476, 28651, "Mogrub Bleedingfist", id=100601, role="Goldtooth's Great Feast", title="Claim rewards"},
                {39722, 31466, 11150, "Borgrim Mugslammer", id=2001600, role="Keg End", title="Claim rewards"},
                {39718, 31573, 11150, "Josef Bugman", id=1003487, role="Keg End", title="Start the event"},
                {28472, 22887, 12455, "Rorgrim Grudgesettler", id=50201, role="Saga", title="Claim rewards"},
            },
            [162] = {
                {27725, 35006, 12518, "Konstanty Tarnowsky", id=8693, role="Feast of Shoika", title="Claim rewards"},
                {14024, 38302, 12802, "Arch Lector Kaslain", id=99900, role="Sigmartag", title="Claim rewards"},
            },
        },
        [2] = {
            [61] = {
                {27053, 36388, 13019, "Masta Wrangla Gribz", id=99746, role="Eastern Wyvern Hunt", title="Claim rewards"},
                {32211, 28434, 10000, "Bolron Skinscrapper", id=100602, role="Goldtooth's Great Feast", title="Claim rewards"},
                {32184, 16239, 10325, "Gaggmagit Slopreek", id=2001601, role="Keg End", title="Claim rewards"},
                {32509, 16395, 10361, "Wurrzag Ud Ura Zahubu", id=1004225, role="Keg End", title="Start the event"},
                {32598, 40866, 11120, "Grodruk Beardtaker", id=50202, role="Saga", title="Claim rewards"},
            },
            [161] = {
                {32969, 38406, 16865, "Chief Zhan'daq", id=8694, role="Feast of Shoika", title="Claim rewards"},
                {41884, 35425, 15319, "Sven Bloody-Hand", id=99901, role="Sigmartag", title="Claim rewards"},
            },
        },
    },
    ["Z"] = { -- Mount vendors
        [1] = {
            [1] = {
                {55579, 41193, 4800, "Grumditalyn Broadfinger", id=2001666, mountRank=16, gold=8, title="Merchant"},
                {55293, 14236, 4744, "Nali Gildedstone", id=4245, mountRank=16, gold=8, title="Merchant"},
                {39945, 42097, 4593, "Griffon Master-at-Arms", id=98894, mountRank=16, gold=10, title="Quartermaster"},
            },
            [2] = {
                {11062, 39179, 6120, "Ararsaet Embermaul", id=2001667, mountRank=16, gold=8, title="Merchant"},
                {12290, 16320, 5384, "Durissabo Jadeshield", id=2001668, mountRank=16, gold=8, title="Merchant"},
                {32744, 12568, 6032, "Khourairgith Leatherhand", id=2001670, mountRank=16, gold=8, title="Merchant"},
                {46486, 14494, 8336, "Yonder Earthbelly", id=2001671, mountRank=16, gold=8, title="Merchant"},
                {15187, 34605, 5328, "Griffon Master-at-Arms", id=98894, mountRank=16, gold=10, title="Quartermaster"},
            },
            [3] = {
                {45382, 8125, 9960, "Griffon Master-at-Arms", id=98894, mountRank=16, gold=10, title="Quartermaster"},
            },
            [5] = {
                {37043, 10316, 10592, "Griffon Master-at-Arms", id=98894, mountRank=16, gold=10, title="Quartermaster"},
            },
            [6] = {
                {56114, 17878, 8976, "Griffon Master-at-Arms", id=98894, mountRank=16, gold=10, title="Quartermaster"},
            },
            [7] = {
                {22441, 43931, 5176, "Griffon Master-at-Arms", id=98894, mountRank=16, gold=10, title="Quartermaster"},
            },
            [8] = {
                {49475, 59395, 6080, "Glastraic Noblemane", id=2001669, mountRank=16, gold=8, title="Merchant"},
                {33789, 24666, 7420, "Griffon Master-at-Arms", id=98894, mountRank=16, gold=10, title="Quartermaster"},
            },
            [9] = {
                {26995, 6657, 11608, "Griffon Master-at-Arms", id=98894, mountRank=16, gold=10, title="Quartermaster"},
            },
            [62] = {
                {32233, 35742, 10990, "War Room Supplier", id=1003068, mountRank=16, gold=10, title="Quartermaster", hall=62},
            },
            [101] = {
                {41585, 59961, 4136, "Griffon Master-at-Arms", id=98894, mountRank=16, gold=10, title="Quartermaster"},
            },
            [102] = {
                {3697, 28287, 16784, "Gunner Dean", id=2001643, mountRank=16, gold=8, title="Merchant"},
                {43784, 57464, 14384, "Julia Brieger", id=2001645, mountRank=16, gold=8, title="Merchant"},
                {10780, 58675, 15992, "Ronald Pensor", id=2001644, mountRank=16, gold=8, title="Merchant"},
                {34357, 55512, 14176, "Griffon Master-at-Arms", id=98894, mountRank=16, gold=10, title="Quartermaster"},
            },
            [103] = {
                {48152, 37572, 15144, "Griffon Master-at-Arms", id=98894, mountRank=16, gold=10, title="Quartermaster"},
            },
            [105] = {
                {16623, 37192, 13640, "Griffon Master-at-Arms", id=98894, mountRank=16, gold=10, title="Quartermaster"},
            },
            [106] = {
                {28869, 19948, 5104, "Griffon Master-at-Arms", id=98894, mountRank=16, gold=10, title="Quartermaster"},
            },
            [107] = {
                {48219, 50058, 5850, "Louis Ghaal", id=2001642, mountRank=16, gold=8, title="Merchant"},
                {30926, 27203, 4688, "Magdalena Huber", id=2001641, mountRank=16, gold=8, title="Merchant"},
            },
            [108] = {
                {44624, 43740, 9136, "Francine Slaughter", id=2001647, mountRank=16, gold=8, title="Merchant"},
                {61831, 10679, 7592, "Skarvig Steelshield", id=2001646, mountRank=16, gold=8, title="Merchant"},
            },
            [109] = {
                {25521, 13184, 17128, "Griffon Master-at-Arms", id=98894, mountRank=16, gold=10, title="Quartermaster"},
            },
            [110] = {
                {8997, 2805, 16392, "Stablemaster Hans", id=1000907, mountRank=16, gold=10, title="Mount Vendor"},
                {9081, 2794, 16392, "Dismounted Knight", id=1000908, mountRank=38, gold=100, title="Mount Vendor"},
            },
            [162] = {
                {19047, 47953, 13479, "Stablemaster Hans", id=1000907, mountRank=16, gold=10, title="Mount Vendor"},
                {18795, 47699, 13480, "Dismounted Knight", id=1000908, mountRank=38, gold=100, title="Mount Vendor"},
            },
            [198] = {
                {17041, 49312, 28012, "Lieutenant Berkel", id=1000881, mountRank=16, gold=10, title="Quartermaster", hall=162},
            },
            [200] = {
                {44640, 49483, 4875, "Griffon Master-at-Arms", id=98894, mountRank=16, gold=10, title="Quartermaster"},
            },
            [201] = {
                {46875, 42184, 6472, "Griffon Master-at-Arms", id=98894, mountRank=16, gold=10, title="Quartermaster"},
            },
            [202] = {
                {28569, 9850, 8906, "Alea Heiroris", id=2001656, mountRank=16, gold=8, title="Merchant"},
                {45653, 34448, 6680, "Naevys Balcaryn", id=2001658, mountRank=16, gold=8, title="Merchant"},
                {60344, 10089, 11368, "Oncith Petkas", id=2001657, mountRank=16, gold=8, title="Merchant"},
                {41193, 54590, 5000, "Griffon Master-at-Arms", id=98894, mountRank=16, gold=10, title="Quartermaster"},
            },
            [203] = {
                {28637, 40259, 9928, "Griffon Master-at-Arms", id=98894, mountRank=16, gold=10, title="Quartermaster"},
            },
            [205] = {
                {973, 24278, 4896, "Griffon Master-at-Arms", id=98894, mountRank=16, gold=10, title="Quartermaster"},
            },
            [207] = {
                {43248, 41194, 7616, "Elnaril Yingeiros", id=2001655, mountRank=16, gold=8, title="Merchant"},
                {51667, 10124, 7506, "Merith Balxina", id=2001654, mountRank=16, gold=8, title="Merchant"},
            },
            [208] = {
                {56007, 43066, 9313, "Ciliren Chaejor", id=2001660, mountRank=16, gold=8, title="Merchant"},
                {52672, 6041, 8360, "Llarm Rorie", id=2001659, mountRank=16, gold=8, title="Merchant"},
            },
            [209] = {
                {35615, 26075, 6104, "Griffon Master-at-Arms", id=98894, mountRank=16, gold=10, title="Quartermaster"},
            },
        },
        [2] = {
            [1] = {
                {24141, 24684, 6189, "Raven Host Master-at-Arms", id=98569, mountRank=16, gold=10, title="Quartermaster"},
            },
            [2] = {
                {17450, 5547, 6912, "Srot", id=2001701, mountRank=16, gold=8, title="Merchant"},
                {47013, 44810, 4169, "Raven Host Master-at-Arms", id=98569, mountRank=16, gold=10, title="Quartermaster"},
            },
            [3] = {
                {16744, 63146, 9000, "Raven Host Master-at-Arms", id=98569, mountRank=16, gold=10, title="Quartermaster"},
            },
            [5] = {
                {38575, 55335, 10840, "Raven Host Master-at-Arms", id=98569, mountRank=16, gold=10, title="Quartermaster"},
            },
            [7] = {
                {27688, 18589, 4381, "Deala", id=2001392, mountRank=16, gold=8, title="Merchant"},
                {56486, 26552, 4394, "Gorgash", id=4483, mountRank=16, gold=8, title="Merchant"},
                {41466, 43189, 5560, "Raven Host Master-at-Arms", id=98569, mountRank=16, gold=10, title="Quartermaster"},
            },
            [8] = {
                {46830, 27338, 5121, "Glyss", id=2001704, mountRank=16, gold=8, title="Merchant"},
                {32333, 35838, 5564, "Gryligs", id=2001703, mountRank=16, gold=8, title="Merchant"},
                {3695, 52175, 5137, "Gudhagh", id=2001700, mountRank=16, gold=8, title="Merchant"},
                {31810, 59017, 8246, "Surgug", id=2001702, mountRank=16, gold=8, title="Merchant"},
                {33779, 9620, 7030, "Raven Host Master-at-Arms", id=98569, mountRank=16, gold=10, title="Quartermaster"},
            },
            [9] = {
                {36955, 52615, 9680, "Raven Host Master-at-Arms", id=98569, mountRank=16, gold=10, title="Quartermaster"},
            },
            [11] = {
                {6273, 19626, 8456, "Raven Host Master-at-Arms", id=98569, mountRank=16, gold=10, title="Quartermaster"},
            },
            [61] = {
                {29413, 25265, 10332, "Waaagh Qwartermasta", id=1004066, mountRank=16, gold=10, title="Quartermaster", hall=61},
            },
            [101] = {
                {42343, 38490, 4387, "Lutzgar Gunnarsson", id=2001677, mountRank=16, gold=8, title="Merchant"},
                {57956, 16536, 9000, "Trollhaugen Shopkeep", id=5002, mountRank=16, gold=8, title="Merchant"},
            },
            [102] = {
                {37654, 32382, 17888, "Heimdal", id=2001681, mountRank=16, gold=8, title="Merchant"},
                {48934, 22911, 17351, "Helger", id=2001682, mountRank=16, gold=8, title="Merchant"},
            },
            [103] = {
                {22878, 31817, 14564, "Raven Host Master-at-Arms", id=98569, mountRank=16, gold=10, title="Quartermaster"},
            },
            [104] = {
                {7338, 46952, 19624, "Roeland Beastbreaker", id=1731, mountRank=16, gold=10, title="Mount Vendor"},
                {8037, 47094, 19624, "Gesture Stalker", id=98752, mountRank=38, gold=100, title="Mount Vendor"},
            },
            [105] = {
                {43639, 37119, 14896, "Raven Host Master-at-Arms", id=98569, mountRank=16, gold=10, title="Quartermaster"},
            },
            [106] = {
                {41621, 4617, 4794, "Raven Host Master-at-Arms", id=98569, mountRank=16, gold=10, title="Quartermaster"},
            },
            [107] = {
                {26516, 6179, 4960, "Raven Host Master-at-Arms", id=98569, mountRank=16, gold=10, title="Quartermaster"},
            },
            [108] = {
                {3467, 30314, 6800, "Bledgam", id=2001678, mountRank=16, gold=8, title="Merchant"},
                {15510, 3776, 11352, "Ragnar Sunder", id=2001679, mountRank=16, gold=8, title="Merchant"},
                {41202, 5678, 11088, "Rifgruld", id=2001680, mountRank=16, gold=8, title="Merchant"},
                {20975, 6837, 11950, "Raven Host Master-at-Arms", id=98569, mountRank=16, gold=10, title="Quartermaster"},
            },
            [109] = {
                {39914, 32449, 16424, "Raven Host Master-at-Arms", id=98569, mountRank=16, gold=10, title="Quartermaster"},
            },
            [161] = {
                {22462, 31876, 17526, "Roeland Beastbreaker", id=1731, mountRank=16, gold=10, title="Mount Vendor"},
                {21398, 31728, 17522, "Gesture Stalker", id=98752, mountRank=38, gold=100, title="Mount Vendor"},
                {21276, 38558, 17177, "Tarvest Juyn", id=98713, mountRank=38, gold=100, title="Merchant"},
            },
            [178] = {
                {28744, 26545, 20386, "Elisia Bloodraven", id=2128, mountRank=16, gold=10, title="Quartermaster", hall=161},
            },
            [200] = {
                {25917, 57493, 4700, "Raven Host Master-at-Arms", id=98569, mountRank=16, gold=10, title="Quartermaster"},
            },
            [201] = {
                {23520, 51548, 7224, "Raven Host Master-at-Arms", id=98569, mountRank=16, gold=10, title="Quartermaster"},
            },
            [202] = {
                {4362, 11552, 3840, "Dhitra Durdriser", id=2001690, mountRank=16, gold=8, title="Merchant"},
                {6828, 45637, 4232, "Ilfes Yielvush", id=2001692, mountRank=16, gold=8, title="Merchant"},
                {23561, 23803, 6248, "Ydraid Kubugu", id=2001691, mountRank=16, gold=8, title="Merchant"},
                {17143, 52878, 3896, "Raven Host Master-at-Arms", id=98569, mountRank=16, gold=10, title="Quartermaster"},
            },
            [203] = {
                {27936, 24377, 6312, "Raven Host Master-at-Arms", id=98569, mountRank=16, gold=10, title="Quartermaster"},
            },
            [205] = {
                {52283, 45203, 9992, "Raven Host Master-at-Arms", id=98569, mountRank=16, gold=10, title="Quartermaster"},
            },
            [207] = {
                {5971, 8440, 6536, "Kliener Voss", id=32612, mountRank=16, gold=8, title="Merchant"},
                {16194, 37056, 6464, "Rhekae Mulzadih", id=2001689, mountRank=16, gold=8, title="Merchant"},
            },
            [208] = {
                {9846, 34017, 3680, "Ephnire Krienireih", id=2001694, mountRank=16, gold=8, title="Merchant"},
                {9624, 6415, 4192, "Nundrar Khemodu", id=2001693, mountRank=16, gold=8, title="Merchant"},
            },
            [209] = {
                {27181, 42060, 5184, "Raven Host Master-at-Arms", id=98569, mountRank=16, gold=10, title="Quartermaster"},
            },
        },
    },
}
