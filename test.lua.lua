repeat task.wait() until game:IsLoaded()
local Players = game:GetService("Players")
local RunService = game:GetService("RunService")
local TweenService = game:GetService("TweenService")
local CoreGui = game:GetService("CoreGui")
local lp = Players.LocalPlayer
timeee = os.time()
local W_angle = 30
local lastChange = tick()
local function __BuiltinDefaults()
    return {
    Team = "Pirates",
    General = {
        HopWhenIdle   = true,
        AutoHop       = true,
        AutoHopDelay  = 60 * 60,
        FpsBoost      = false,
        blackscreen   = false,
        LowGraphics   = true,
        Noclip        = true,
        AntiGravity   = true,
        AutoKen       = true,
        BringMobs     = true,
    },
    Farm = {
        QuestFromAnywhere   = true,
        QuestReturnMaxDist  = 600,
        CollectDropsMaxDist = 150,
        TaskLock            = true,
        TaskMaxMinutes      = 60,
    },
    Sea = {
        AutoSea2 = true,
        AutoSea3 = true,
        StayInSea2UntilHaveDarkFragments = true,
    },
    Melee = {
        AutoFullyMelees      = true,
        AutoBuy              = true,
        BuyWhenEnoughBeli    = true,
        StartAtLevel         = 3000,
        CheckMasteryAfterBuy = true,
        RaidAtV1Mastery      = 500,
        GodhumanAtV2Mastery  = 400,
        ElectroWaitCloudSeconds = 120,
    },
    Mastery = {
        FarmMasteryMelee = false,
        MeleeTarget      = 600,
        FarmMasterySword = false,
        SwordTarget      = 600,
    },
    Weapons = {
        BuyAllSword = true,
        Sword = {
            ["Shark Saw"]        = true,
            ["Wardens Sword"]    = true,
            ["Pole (1st Form)"]  = true,
            ["Gravity Blade"]    = true,
            ["Longsword"]        = true,
            ["Rengoku"]          = true,
            ["Flail"]            = true,
            ["Twin Hooks"]       = true,
        },
        BossWeapons = {
            ["Awakened Ice Admiral"] = true,
            ["Tide Keeper"]          = true,
            ["Deandre"]              = true,
            ["Urban"]                = true,
            ["Diablo"]               = true,
            ["Soul Reaper"]          = true,
            ["Cake Prince"]          = true,
            ["Core"]                 = true,
            ["Darkbeard"]            = true,
            ["Katakuri"]             = true,
            ["Beautiful Pirates"]    = true,
        },
    },
    Items = {
        Saber            = true,
        CursedDualKatana = true,
        SoulGuitar       = true,
        RaceV2           = true,
        AutoRaceV3       = true,
        AutoRandomFruit  = false,
    },
    Raid = {
        AutoRaidIce_TargetFragments = 5000,
    },
    RaceV4 = {
        AutoPullLever            = false,
        OnlyWithRaceV3           = true,
        SearchOnlyBeforeFullMoon = true,
        BoatName                 = "PirateBrigade",
        BoatSpeed                = 250,
        SailHeading              = "Forward",
        ResetDistance            = 9999,
        KitsuneIsland            = "Ignore",
        PrehistoricIsland        = "Ignore",
        VisitSeconds             = 60,
        MirrorFractalHop         = true,
        MoonViaMirror            = true,
        TalkSealedKing           = true,
    },
    HopAPI = {
        Enabled    = true,
        DoughKing  = true,
        Darkbeard  = true,
        FullMoon   = true,
        RipIndra   = true,
        SoulReaper = true,
        CakePrince = true,
        PirateRaid = true,
    },
    SecretQuest = {
        Enabled    = true,
        StartLevel = 2800,
        Hop        = false,
    },
    PanicMode = {
        Enabled           = true,
        LowHealthPercent  = 20,
        SafeHealthPercent = 75,
        EscapeHeight      = 2000,
        CheckInterval     = 1,
    },
}
end
local __UserConfig
do
    local okg, genv = pcall(function() return getgenv and getgenv() or nil end)
    local cand = (okg and genv and rawget(genv, "Config")) or rawget(_G, "Config")
    if type(cand) == "table" then __UserConfig = cand end
end
Config = {
    Team = "Pirates",
    General = {
        HopWhenIdle   = true,
        AutoHop       = true,
        AutoHopDelay  = 60 * 60,
        FpsBoost      = false,
        blackscreen   = false,
        LowGraphics   = true,
        Noclip        = true,
        AntiGravity   = true,
        AutoKen       = true,
        BringMobs     = true,
    },
    Farm = {
        QuestFromAnywhere   = true,
        QuestReturnMaxDist  = 600,
        CollectDropsMaxDist = 150,
        TaskLock            = true,
        TaskMaxMinutes      = 60,
    },
    Sea = {
        AutoSea2 = true,
        AutoSea3 = true,
        StayInSea2UntilHaveDarkFragments = true,
    },
    Melee = {
        AutoFullyMelees      = true,
        AutoBuy              = true,
        BuyWhenEnoughBeli    = true,
        StartAtLevel         = 3000,
        CheckMasteryAfterBuy = true,
        RaidAtV1Mastery      = 500,
        GodhumanAtV2Mastery  = 400,
        ElectroWaitCloudSeconds = 120,
    },
    Mastery = {
        FarmMasteryMelee = false,
        MeleeTarget      = 600,
        FarmMasterySword = false,
        SwordTarget      = 600,
    },
    Weapons = {
        BuyAllSword = true,
        Sword = {
            ["Shark Saw"]        = true,
            ["Wardens Sword"]    = true,
            ["Pole (1st Form)"]  = true,
            ["Gravity Blade"]    = true,
            ["Longsword"]        = true,
            ["Rengoku"]          = true,
            ["Flail"]            = true,
            ["Twin Hooks"]       = true,
        },
        BossWeapons = {
            ["Awakened Ice Admiral"] = true,
            ["Tide Keeper"]          = true,
            ["Deandre"]              = true,
            ["Urban"]                = true,
            ["Diablo"]               = true,
            ["Soul Reaper"]          = true,
            ["Cake Prince"]          = true,
            ["Core"]                 = true,
            ["Darkbeard"]            = true,
            ["Katakuri"]             = true,
            ["Beautiful Pirates"]    = true,
        },
    },
    Items = {
        Saber            = true,
        CursedDualKatana = true,
        SoulGuitar       = true,
        RaceV2           = true,
        AutoRaceV3       = true,
        AutoRandomFruit  = false,
    },
    Raid = {
        AutoRaidIce_TargetFragments = 5000,
    },
    RaceV4 = {
        AutoPullLever            = false,
        OnlyWithRaceV3           = true,
        SearchOnlyBeforeFullMoon = true,
        BoatName                 = "PirateBrigade",
        BoatSpeed                = 250,
        SailHeading              = "Forward",
        ResetDistance            = 9999,
        KitsuneIsland            = "Ignore",
        PrehistoricIsland        = "Ignore",
        VisitSeconds             = 60,
        MirrorFractalHop         = true,
        MoonViaMirror            = true,
        TalkSealedKing           = true,
    },
    HopAPI = {
        Enabled    = true,
        DoughKing  = true,
        Darkbeard  = true,
        FullMoon   = true,
        RipIndra   = true,
        SoulReaper = true,
        CakePrince = true,
        PirateRaid = true,
    },
    SecretQuest = {
        Enabled    = true,
        StartLevel = 2800,
        Hop        = false,
    },
    PanicMode = {
        Enabled           = true,
        LowHealthPercent  = 20,
        SafeHealthPercent = 75,
        EscapeHeight      = 2000,
        CheckInterval     = 1,
    },
}
do
    local function merge(dst, src)
        for key, val in pairs(src) do
            if type(val) == "table" and type(dst[key]) == "table" then
                for k2, v2 in pairs(val) do dst[key][k2] = v2 end
            else
                dst[key] = val
            end
        end
    end
    local final = __BuiltinDefaults()
    local inFile = rawget(_G, "Config")
    local okg, genv = pcall(function() return getgenv and getgenv() or nil end)
    if okg and genv then
        local gc = rawget(genv, "Config")
        if type(gc) == "table" then inFile = gc end
    end
    if type(inFile) == "table" then merge(final, inFile) end
    if type(__UserConfig) == "table" and __UserConfig ~= inFile then merge(final, __UserConfig) end
    Config = final
    pcall(function() if getgenv then getgenv().Config = final end end)
    _G.Config = final
    print(__UserConfig and "[Config] Dùng config của người dùng (thiếu mục nào lấy mặc định)" or "[Config] Không có config người dùng -> dùng config mặc định")
    __UserConfig = nil
end
do
    local C = Config
    C.Configuration = {
        HopWhenIdle = C.General.HopWhenIdle, AutoHop = C.General.AutoHop, AutoHopDelay = C.General.AutoHopDelay,
        FpsBoost = C.General.FpsBoost, blackscreen = C.General.blackscreen, LowGraphics = C.General.LowGraphics,
        Noclip = C.General.Noclip, AntiGravity = C.General.AntiGravity,
        QuestReturnMaxDist = C.Farm.QuestReturnMaxDist, QuestFromAnywhere = C.Farm.QuestFromAnywhere,
        CollectDropsMaxDist = C.Farm.CollectDropsMaxDist,
    }
    C.AutoKen = C.General.AutoKen
    C.BringMobs = C.General.BringMobs
    C.AutoSea2 = C.Sea.AutoSea2
    C.AutoSea3 = C.Sea.AutoSea3
    C.Settings = {StayInSea2UntilHaveDarkFragments = C.Sea.StayInSea2UntilHaveDarkFragments}
    C.Sword = C.Weapons.Sword
    C.BossWeapons = C.Weapons.BossWeapons
    C.AutoRaidIce_TargetFragments = C.Raid.AutoRaidIce_TargetFragments
    C.Items.AutoFullyMelees = C.Melee.AutoFullyMelees
    C.Items.BuyAllSword = C.Weapons.BuyAllSword
    C.Items.AutoSecretQuest = C.SecretQuest.Enabled
    C.Items.SecretQuestStartLevel = C.SecretQuest.StartLevel
    C.Items.SecretQuestHop = C.SecretQuest.Hop
end
_G.ChooseWP = "Melee"
_G.SelectWeapon = nil
task.spawn(function()
    while task.wait(0.5) do
        pcall(function()
            local bp = LocalPlayer:FindFirstChild("Backpack")
            if not bp then return end
            if _G.ChooseWP == "Melee" then
                for _, v in pairs(bp:GetChildren()) do
                    if v:IsA("Tool") and v.ToolTip == "Melee" then
                        _G.SelectWeapon = v.Name
                        break
                    end
                end
            elseif _G.ChooseWP == "Sword" then
                for _, v in pairs(bp:GetChildren()) do
                    if v:IsA("Tool") and v.ToolTip == "Sword" then
                        _G.SelectWeapon = v.Name
                        break
                    end
                end
            elseif _G.ChooseWP == "Gun" then
                for _, v in pairs(bp:GetChildren()) do
                    if v:IsA("Tool") and v.ToolTip == "Gun" then
                        _G.SelectWeapon = v.Name
                        break
                    end
                end
            elseif _G.ChooseWP == "Blox Fruit" then
                for _, v in pairs(bp:GetChildren()) do
                    if v:IsA("Tool") and v.ToolTip == "Blox Fruit" then
                        _G.SelectWeapon = v.Name
                        break
                    end
                end
            end
        end)
    end
end)
local GameData = {
	QUESTS = {
		Sea_1 = {
			{1, 9, "Team-dependent", "Team-dependent", 1},
			{10, 14, "Monkey", "JungleQuest", 1},
			{15, 29, "Gorilla", "JungleQuest", 2, "The Gorilla King", 20},
			{30, 39, "Pirate", "BuggyQuest1", 1},
			{40, 59, "Brute", "BuggyQuest1", 2, "Chief", 55},
			{60, 74, "Desert Bandit", "DesertQuest", 1},
			{75, 89, "Desert Officer", "DesertQuest", 2},
			{90, 99, "Snow Bandit", "SnowQuest", 1},
			{100, 119, "Snowman", "SnowQuest", 2, "Yeti", 105},
			{120, 149, "Chief Petty Officer", "MarineQuest2", 1, "Vice Admiral", 130},
			{150, 174, "Sky Bandit", "SkyQuest", 1},
			{175, 189, "Dark Master", "SkyQuest", 2},
			{190, 209, "Prisoner", "PrisonerQuest", 1},
			{210, 249, "Dangerous Prisoner", "PrisonerQuest", 2, {"Warden", 220, "ImpelQuest", 1}, {"Chief Warden", 230, "ImpelQuest", 2}, {"Swan", 240, "ImpelQuest", 3}},
			{250, 274, "Toga Warrior", "ColosseumQuest", 1},
			{275, 299, "Gladiator", "ColosseumQuest", 2},
			{300, 324, "Military Soldier", "MagmaQuest", 1},
			{325, 374, "Military Spy", "MagmaQuest", 2, "Magma Admiral", 350},
			{375, 399, "Fishman Warrior", "FishmanQuest", 1},
			{400, 449, "Fishman Commando", "FishmanQuest", 2, "Fishman Lord", 425},
			{450, 474, "God's Guard", "SkyExp1Quest", 1},
			{475, 524, "Shanda", "SkyExp1Quest", 2, "Wysper", 500},
			{525, 549, "Royal Squad", "SkyExp2Quest", 1},
			{550, 624, "Royal Soldier", "SkyExp2Quest", 2, "Thunder God", 575},
			{625, 649, "Galley Pirate", "FountainQuest", 1},
			{650, 9999, "Galley Captain", "FountainQuest", 2, "Cyborg", 675},
		},
		Sea_2 = {
			{700, 724, "Raider", "Area1Quest", 1},
			{725, 774, "Mercenary", "Area1Quest", 2, "Diamond", 750},
			{775, 799, "Swan Pirate", "Area2Quest", 1},
			{800, 874, "Factory Staff", "Area2Quest", 2, "Jeremy", 850},
			{875, 899, "Marine Lieutenant", "MarineQuest3", 1},
			{900, 949, "Marine Captain", "MarineQuest3", 2, "Orbitus", 925},
			{950, 974, "Zombie", "ZombieQuest", 1},
			{975, 999, "Vampire", "ZombieQuest", 2},
			{1000, 1049, "Snow Trooper", "SnowMountainQuest", 1},
			{1050, 1099, "Winter Warrior", "SnowMountainQuest", 2},
			{1100, 1124, "Lab Subordinate", "IceSideQuest", 1},
			{1125, 1174, "Horned Warrior", "IceSideQuest", 2, "Smoke Admiral", 1150},
			{1175, 1199, "Magma Ninja", "FireSideQuest", 1},
			{1200, 1249, "Lava Pirate", "FireSideQuest", 2},
			{1250, 1274, "Ship Deckhand", "ShipQuest1", 1},
			{1275, 1299, "Ship Engineer", "ShipQuest1", 2},
			{1300, 1324, "Ship Steward", "ShipQuest2", 1},
			{1325, 1349, "Ship Officer", "ShipQuest2", 2},
			{1350, 1374, "Arctic Warrior", "FrostQuest", 1},
			{1375, 1424, "Snow Lurker", "FrostQuest", 2, "Awakened Ice Admiral", 1400},
			{1425, 1449, "Sea Soldier", "ForgottenQuest", 1},
			{1450, 9999, "Water Fighter", "ForgottenQuest", 2, "Tide Keeper", 1475},
		},
		Sea_3 = {
			{1500, 1524, "Pirate Millionaire", "PiratePortQuest", 1},
			{1525, 1574, "Pistol Billionaire", "PiratePortQuest", 2},
			{1575, 1599, "Dragon Crew Warrior", "DragonCrewQuest", 1},
			{1600, 1624, "Dragon Crew Archer", "DragonCrewQuest", 2},
			{1625, 1649, "Hydra Enforcer", "VenomCrewQuest", 1},
			{1650, 1699, "Venomous Assailant", "VenomCrewQuest", 2},
			{1700, 1724, "Marine Commodore", "MarineTreeIsland", 1},
			{1725, 1774, "Marine Rear Admiral", "MarineTreeIsland", 2},
			{1775, 1799, "Fishman Raider", "DeepForestIsland3", 1},
			{1800, 1824, "Fishman Captain", "DeepForestIsland3", 2},
			{1825, 1849, "Forest Pirate", "DeepForestIsland", 1},
			{1850, 1899, "Mythological Pirate", "DeepForestIsland", 2},
			{1900, 1924, "Jungle Pirate", "DeepForestIsland2", 1},
			{1925, 1974, "Musketeer Pirate", "DeepForestIsland2", 2},
			{1975, 1999, "Reborn Skeleton", "HauntedQuest1", 1},
			{2000, 2024, "Living Zombie", "HauntedQuest1", 2},
			{2025, 2049, "Demonic Soul", "HauntedQuest2", 1},
			{2050, 2074, "Posessed Mummy", "HauntedQuest2", 2},
			{2075, 2099, "Peanut Scout", "NutsIslandQuest", 1},
			{2100, 2124, "Peanut President", "NutsIslandQuest", 2},
			{2125, 2149, "Ice Cream Chef", "IceCreamIslandQuest", 1},
			{2150, 2199, "Ice Cream Commander", "IceCreamIslandQuest", 2},
			{2200, 2224, "Cookie Crafter", "CakeQuest1", 1},
			{2225, 2249, "Cake Guard", "CakeQuest1", 2},
			{2250, 2274, "Baking Staff", "CakeQuest2", 1},
			{2275, 2299, "Head Baker", "CakeQuest2", 2},
			{2300, 2324, "Cocoa Warrior", "ChocQuest1", 1},
			{2325, 2349, "Chocolate Bar Battler", "ChocQuest1", 2},
			{2350, 2374, "Sweet Thief", "ChocQuest2", 1},
			{2375, 2399, "Candy Rebel", "ChocQuest2", 2},
			{2400, 2424, "Candy Pirate", "CandyQuest1", 1},
			{2425, 2449, "Snow Demon", "CandyQuest1", 2},
			{2450, 2474, "Isle Outlaw", "TikiQuest1", 1},
			{2475, 2499, "Island Boy", "TikiQuest1", 2},
			{2500, 2524, "Sun-kissed Warrior", "TikiQuest2", 1},
			{2525, 2549, "Isle Champion", "TikiQuest2", 2},
			{2550, 2574, "Serpent Hunter", "TikiQuest3", 1},
			{2575, 2599, "Skull Slayer", "TikiQuest3", 2},
			{2600, 2624, "Reef Bandit", "SubmergedQuest1", 1},
			{2625, 2649, "Coral Pirate", "SubmergedQuest1", 2},
			{2650, 2674, "Sea Chanter", "SubmergedQuest2", 1},
			{2675, 2699, "High Disciple", "SubmergedQuest3", 1},
			{2700, 9999, "Grand Devotee", "SubmergedQuest3", 2},
		}
	},
	BossList = {
		Sea_1 = {
			{20, "The Gorilla King", "JungleQuest", 3, CFrame.new(-1602, 37, 153)},
			{55, "Chief", "BuggyQuest1", 2, CFrame.new(-1140, 5, 3827)},
			{105, "Yeti", "SnowQuest", 3, CFrame.new(1387, 87, -1298)},
			{130, "Vice Admiral", "MarineQuest2", 2, CFrame.new(-5036, 29, 4325)},
			{220, "Warden", "ImpelQuest", 1, CFrame.new(5192, 3, 686)},
			{230, "Chief Warden", "ImpelQuest", 2, CFrame.new(5192, 3, 686)},
			{240, "Swan", "ImpelQuest", 3, CFrame.new(5192, 3, 686)},
			{350, "Magma Admiral", "MagmaQuest", 3, CFrame.new(-5315, 12, 8517)},
			{425, "Fishman Lord", "FishmanQuest", 3, CFrame.new(61123, 18, 1569)},
			{500, "Wysper", "SkyExp1Quest", 3, CFrame.new(-7862, 5546, -380)},
			{575, "Thunder God", "SkyExp2Quest", 3, CFrame.new(-7903, 5636, -1411)},
			{675, "Cyborg", "FountainQuest", 3, CFrame.new(5258, 39, 4050)},
		},
		Sea_2 = {
			{750, "Diamond", "Area1Quest", 3, CFrame.new(-428, 73, 1835)},
			{850, "Jeremy", "Area2Quest", 3, CFrame.new(637, 73, 918)},
			{925, "Orbitus", "MarineQuest3", 3, CFrame.new(-2442, 73, -3218)},
			{1150, "Smoke Admiral", "IceSideQuest", 3, CFrame.new(-5429, 16, -5298)},
			{1400, "Awakened Ice Admiral", "FrostQuest", 3, CFrame.new(5669, 29, -6483)},
			{1475, "Tide Keeper", "ForgottenQuest", 3, CFrame.new(-3054, 237, -10145)},
		},
		Sea_3 = {
			{1575, "Stone", "PiratePortQuest", 3, CFrame.new(-290, 44, 5580)},
			{1775, "Kilo Admiral", "MarineTreeIsland", 3, CFrame.new(2179, 29, -6740)},
			{1875, "Captain Elephant", "DeepForestIsland", 3, CFrame.new(-13233, 332, -7626)},
			{1950, "Beautiful Pirate", "DeepForestIsland2", 3, CFrame.new(-12682, 391, -9902)},
			{2175, "Cake Queen", "IceCreamIslandQuest", 3, CFrame.new(-819, 65, -10967)},
		}
	},
	MaterialEnemies = {
		Sea_1 = {
			["Angel Wings"] = { "Shanda", "Royal Squad", "Royal Soldier", "Wysper", "Thunder God" },
			["Leather + Scrap Metal"] = { "Brute", "Pirate" },
			["Magma Ore"] = { "Military Soldier", "Military Spy", "Magma Admiral" },
			["Fish Tail"] = { "Fishman Warrior", "Fishman Commando", "Fishman Lord" },
		},
		Sea_2 = {
			["Leather + Scrap Metal"] = { "Marine Captain" },
			["Magma Ore"] = { "Magma Ninja", "Lava Pirate" },
			["Ectoplasm"] = { "Ship Deckhand", "Ship Engineer", "Ship Steward", "Ship Officer" },
			["Mystic Droplet"] = { "Water Fighter" },
			["Radioactive Material"] = { "Factory Staff" },
			["Vampire Fang"] = { "Vampire" },
		},
		Sea_3 = {
			["Leather + Scrap Metal"] = { "Jungle Pirate" },
			["Demonic Wisp"] = { "Demonic Soul" },
			["Fish Tail"] = { "Fishman Raider", "Fishman Captain" },
			["Conjured Cocoa"] = { "Chocolate Bar Battler", "Cocoa Warrior" },
			["Dragon Scale"] = { "Dragon Crew Archer", "Dragon Crew Warrior" },
			["Gunpowder"] = { "Pistol Billionaire" },
			["Mini Tusk"] = { "Mythological Pirate" },
			["Nightmare Catcher"] = { "Reborn Skeleton", "Living Zombie" },
		}
	},
	Materials = {
		Sea_1 = { "Leather + Scrap Metal", "Angel Wings", "Magma Ore", "Fish Tail" },
		Sea_2 = { "Leather + Scrap Metal", "Radioactive Material", "Ectoplasm", "Mystic Droplet", "Magma Ore", "Vampire Fang" },
		Sea_3 = { "Leather + Scrap Metal", "Demonic Wisp", "Conjured Cocoa", "Dragon Scale", "Gunpowder", "Fish Tail", "Mini Tusk", "Nightmare Catcher" }
	},
	BossNames = {
		Sea_1 = { "The Gorilla King", "Chief", "Yeti", "Vice Admiral", "Warden", "Chief Warden", "Swan", "Magma Admiral", "Fishman Lord", "Wysper", "Thunder God", "Cyborg", "Saw" },
		Sea_2 = { "Diamond", "Jeremy", "Orbitus", "Smoke Admiral", "Awakened Ice Admiral", "Tide Keeper", "Don Swan" },
		Sea_3 = { "Stone", "Kilo Admiral", "Captain Elephant", "Beautiful Pirate", "Cake Queen" }
	},
	MeleeNames = {
		Sea_1 = { "Black Leg", "Electro", "Fishman Karate" },
		Sea_2 = { "Death Step", "Dragon Claw", "Sharkman Karate", "Superhuman" },
		Sea_3 = { "Dragon Talon", "Electric Claw", "Godhuman", "Sanguine Art" }
	},
	Melees = {
		["Black Leg"] = {
			Model = "Dark Step Teacher",
			Npc = "Dark Step Teacher",
			npc = "Dark Step Teacher",
			CFrame = CFrame.new(-1147.284, 4.752, 3816.326),
			cframe = CFrame.new(-1147.284, 4.752, 3816.326),
			Remote = { "BuyBlackLeg" },
			remote = { "BuyBlackLeg" },
			Sea = 1
		},
		["Electro"] = {
			Model = "Mad Scientist",
			Npc = "Mad Scientist",
			npc = "Mad Scientist",
			CFrame = CFrame.new(-4842.112, 717.670, -2623.149),
			cframe = CFrame.new(-4842.112, 717.670, -2623.149),
			Remote = { "BuyElectro" },
			remote = { "BuyElectro" },
			Sea = 1
		},
		["Fishman Karate"] = {
			Model = "Water Kung-fu Teacher",
			Npc = "Water Kung-fu Teacher",
			npc = "Water Kung-fu Teacher",
			CFrame = CFrame.new(61122.652, 18.497, 1568.351),
			cframe = CFrame.new(61122.652, 18.497, 1568.351),
			Remote = { "BuyFishmanKarate" },
			remote = { "BuyFishmanKarate" },
			Sea = 1
		},
		["Dragon Claw"] = {
			Model = "Sabi",
			Npc = "Sabi",
			npc = "Sabi",
			CFrame = CFrame.new(699.029, 185.661, 654.895),
			cframe = CFrame.new(699.029, 185.661, 654.895),
			CFrames = {
				Sea_2 = CFrame.new(699.029, 185.661, 654.895),
			},
			cframes = {
				Sea_2 = CFrame.new(699.029, 185.661, 654.895),
			},
			Remote = { { "BlackbeardReward", "DragonClaw", "1" }, { "BlackbeardReward", "DragonClaw", "2" } },
			remote = { { "BlackbeardReward", "DragonClaw", "1" }, { "BlackbeardReward", "DragonClaw", "2" } },
			Sea = 2
		},
		["Superhuman"] = {
			Model = "Martial Arts Master",
			Npc = "Martial Arts Master",
			npc = "Martial Arts Master",
			CFrame = CFrame.new(1377.125, 246.542, -5189.951),
			cframe = CFrame.new(1377.125, 246.542, -5189.951),
			CFrames = {
				Sea_2 = CFrame.new(1377.125, 246.542, -5189.951),
			},
			cframes = {
				Sea_2 = CFrame.new(1377.125, 246.542, -5189.951),
			},
			Remote = { "BuySuperhuman" },
			remote = { "BuySuperhuman" },
			Sea = 2
		},
		["Death Step"] = {
			Model = "Phoeyu, the Reformed",
			Npc = "Phoeyu, the Reformed",
			npc = "Phoeyu, the Reformed",
			CFrame = CFrame.new(6356.472, 296.100, -6762.771),
			cframe = CFrame.new(6356.472, 296.100, -6762.771),
			CFrames = {
				Sea_2 = CFrame.new(6356.472, 296.100, -6762.771),
			},
			cframes = {
				Sea_2 = CFrame.new(6356.472, 296.100, -6762.771),
			},
			Remote = { "BuyDeathStep" },
			remote = { "BuyDeathStep" },
			Sea = 2
		},
		["Sharkman Karate"] = {
			Model = "Sharkman Teacher",
			Npc = "Sharkman Teacher",
			npc = "Sharkman Teacher",
			CFrame = CFrame.new(-2599.622, 238.198, -10315.998),
			cframe = CFrame.new(-2599.622, 238.198, -10315.998),
			CFrames = {
				Sea_2 = CFrame.new(-2599.622, 238.198, -10315.998),
			},
			cframes = {
				Sea_2 = CFrame.new(-2599.622, 238.198, -10315.998),
			},
			Remote = { "BuySharkmanKarate" },
			remote = { "BuySharkmanKarate" },
			Sea = 2
		},
		["Electric Claw"] = {
			Model = "Previous Hero",
			Npc = "Previous Hero",
			npc = "Previous Hero",
			CFrame = CFrame.new(-10368.514, 331.788, -10134.120),
			cframe = CFrame.new(-10368.514, 331.788, -10134.120),
			CFrames = {
				Sea_3 = CFrame.new(-10368.514, 331.788, -10134.120),
			},
			cframes = {
				Sea_3 = CFrame.new(-10368.514, 331.788, -10134.120),
			},
			Remote = { "BuyElectricClaw" },
			remote = { "BuyElectricClaw" },
			Sea = 3
		},
		["Dragon Talon"] = {
			Model = "Uzoth",
			Npc = "Uzoth",
			npc = "Uzoth",
			CFrame = CFrame.new(-9515.372, 142.130, 5535.089),
			cframe = CFrame.new(-9515.372, 142.130, 5535.089),
			CFrames = {
				Sea_3 = CFrame.new(-9515.372, 142.130, 5535.089),
			},
			cframes = {
				Sea_3 = CFrame.new(-9515.372, 142.130, 5535.089),
			},
			Remote = { "BuyDragonTalon" },
			remote = { "BuyDragonTalon" },
			Sea = 3
		},
		["Godhuman"] = {
			Model = "Ancient Monk",
			Npc = "Ancient Monk",
			npc = "Ancient Monk",
			CFrame = CFrame.new(-12463.870, 374.910, -7523.770),
			cframe = CFrame.new(-12463.870, 374.910, -7523.770),
			CFrames = {
				Sea_3 = CFrame.new(-12463.870, 374.910, -7523.770),
			},
			cframes = {
				Sea_3 = CFrame.new(-12463.870, 374.910, -7523.770),
			},
			Remote = { "BuyGodhuman" },
			remote = { "BuyGodhuman" },
			Sea = 3
		},
		["Sanguine Art"] = {
			Model = "Shafi",
			Npc = "Shafi",
			npc = "Shafi",
			CFrame = CFrame.new(-16548.800, 12.000, 412.300),
			cframe = CFrame.new(-16548.800, 12.000, 412.300),
			CFrames = {
				Sea_3 = CFrame.new(-16548.800, 12.000, 412.300),
			},
			cframes = {
				Sea_3 = CFrame.new(-16548.800, 12.000, 412.300),
			},
			Remote = { { "BuySanguineArt", true }, { "BuySanguineArt" } },
			remote = { { "BuySanguineArt", true }, { "BuySanguineArt" } },
			Sea = 3
		},
	},
	ItemsToBuy = {
		["Frags"] = {
			["Race Rerol"] = { "BlackbeardReward", "Reroll", "2" },
			["Reset Stats"] = { "BlackbeardReward", "Refund", "2" }
		},
		["Ability"] = {
			["Geppo"] = { "BuyHaki", "Geppo" },
			["Buso Haki"] = { "BuyHaki", "Buso" },
			["Soru"] = { "BuyHaki", "Soru" },
			["Observation Haki"] = { "KenTalk", "Buy" }
		},
		["Gun"] = {
			["Slingshot"] = { "BuyItem", "Slingshot" },
			["Musket"] = { "BuyItem", "Musket" },
			["Flintlock"] = { "BuyItem", "Flintlock" },
			["Refined Slingshot"] = { "BuyItem", "Refined Flintlock" },
			["Refined Flintlock"] = { "BuyItem", "Refined Flintlock" },
			["Cannon"] = { "BuyItem", "Cannon" },
			["Kabucha"] = { "BlackbeardReward", "Slingshot", "1" },
			["Bizarre Rifle"] = { "Ectoplasm", "Buy", 1 }
		},
		["Accessory"] = {
			["Black Cape"] = { "Black Cape" },
			["Swordsman Hat"] = { "Swordsman Hat" },
			["Tomoe Ring"] = { "Tomoe Ring" }
		},
		["Sword"] = {
			["Cutlass"] = { "Cutlass" },
			["Katana"] = { "Katana" },
			["Iron Mace"] = { "Iron Mace" },
			["Dual Katana"] = { "Duel Katana" },
			["Triple Katana"] = { "Triple Katana" },
			["Pipe"] = { "Pipe" },
			["Dual-Headed Blade"] = { "Dual-Headed Blade" },
			["Bisento"] = { "Bisento" },
			["Soul Cane"] = { "Soul Cane" },
			["Pole v.2"] = { "ThunderGodTalk" }
		}
	},
	Islands = {
		["Sea 1"] = {
			["Pirate Starter"] = CFrame.new(1047, 15, 1506),
			["Marine Starter"] = CFrame.new(-2728, 25, 2056),
			["Middle Town"] = CFrame.new(-688, 15, 1585),
			["Jungle"] = CFrame.new(-1614, 37, 146),
			["Pirate Village"] = CFrame.new(-1173, 45, 3837),
			["Desert"] = CFrame.new(944, 21, 4373),
			["Frozen Village"] = CFrame.new(1298, 87, -1344),
			["Marine Fortress"] = CFrame.new(-4810, 21, 4359),
			["Colosseum"] = CFrame.new(-1535, 7, -3014),
			["Lower Skylands"] = CFrame.new(-4814, 718, -2551),
			["Skylands"] = CFrame.new(-4652, 873, -1754),
			["Upper Skylands"] = CFrame.new(-7895, 5547, -380),
			["Prison"] = CFrame.new(4870, 6, 736),
			["Magma Village"] = CFrame.new(-5290, 9, 8349),
			["Underwater City"] = CFrame.new(61164, 5, 1820),
			["Fountain City"] = CFrame.new(5757, 91, 4017),
			["Jean-Luc Island"] = CFrame.new(-2850, 7, 5355),
		},
		["Sea 2"] = {
			["The Cafe"] = CFrame.new(-382, 73, 290),
			["First Spot"] = CFrame.new(-11, 29, 2771),
			["Dark Arena"] = CFrame.new(3494, 13, -3259),
			["Don Swan Mansion"] = CFrame.new(-317, 331, 597),
			["Don Swan Room"] = CFrame.new(2285, 15, 905),
			["Green Zone"] = CFrame.new(-2258, 73, -2696),
			["Graveyard"] = CFrame.new(-5552, 194, -776),
			["Snow Mountain"] = CFrame.new(752, 408, -5277),
			["Hot and Cold"] = CFrame.new(-6008, 29, -5018),
			["Cursed Ship"] = CFrame.new(919, 125, 32869),
			["Ice Castle"] = CFrame.new(5505, 40, -6178),
			["Forgotten Island"] = CFrame.new(-3050, 240, -10178),
			["Remote Island"] = CFrame.new(4816, 8, 2863),
		},
		["Sea 3"] = {
			["Mansion"] = CFrame.new(-12471, 374, -7551),
			["Port Town"] = CFrame.new(-340, 21, 5524),
			["Great Tree"] = CFrame.new(2205, 22, -6766),
			["Castle On The Sea"] = CFrame.new(-4980, 314, -3018),
			["Hydra Island"] = CFrame.new(5294, 1005, 391),
			["Floating Turtle"] = CFrame.new(-12528, 332, -8658),
			["Haunted Castle"] = CFrame.new(-9517, 142, 5528),
			["Ice Cream Land"] = CFrame.new(-843, 66, -10944),
			["Peanut Land"] = CFrame.new(-2082, 38, -10190),
			["Cake Land"] = CFrame.new(-1897, 14, -11576),
			["Candy Cane Land"] = CFrame.new(-1094, 64, -14519),
			["Chocolate Land"] = CFrame.new(219, 127, -12604),
			["Tiki Outpost"] = CFrame.new(-16224, 9, 439),
		}
	},
	PortalLocations = {
		Sea_1 = {
			Vector3.new(-7894.62, 5545.49, -380.25),
			Vector3.new(-4607.82, 872.54, -1667.56),
			Vector3.new(61163.85, 11.76, 1819.78),
			Vector3.new(3876.28, 35.11, -1939.32)
		},
		Sea_2 = {
			Vector3.new(-288.46, 306.13, 598),
			Vector3.new(2284.91, 15.15, 905.48),
			Vector3.new(923.21, 126.98, 32852.83),
			Vector3.new(-6508.56, 89.03, -132.84)
		},
		Sea_3 = {
			Vector3.new(-5058.77, 314.52, -3155.88),
			Vector3.new(-12463.87, 374.91, -7523.77),
			Vector3.new(28282.57, 14896.85, 105.1),
			Vector3.new(5661.53, 1013.09, -334.96),
			Vector3.new(5319, 23, -93),
			Vector3.new(5651, 1018, -350),
			Vector3.new(28286, 14897, 103)
		}
	},
	SwordData = {
		["Dark Blade"] = { Rarity = "Mythical", Order = 1 },
		["True Triple Katana"] = { Rarity = "Mythical", Order = 1 },
		["Cursed Dual Katana"] = { Rarity = "Mythical", Order = 1 },
		["Hallow Scythe"] = { Rarity = "Mythical", Order = 1 },
		["Triple Dark Blade"] = { Rarity = "Mythical", Order = 1 },
		["Dog Blade"] = { Rarity = "Mythical", Order = 1 },
		["Rengoku"] = { Rarity = "Legendary", Order = 2 },
		["Yama"] = { Rarity = "Legendary", Order = 2 },
		["Tushita"] = { Rarity = "Legendary", Order = 2 },
		["Buddy Sword"] = { Rarity = "Legendary", Order = 2 },
		["Shark Anchor"] = { Rarity = "Legendary", Order = 2 },
		["Fox Lamp"] = { Rarity = "Legendary", Order = 2 },
		["Dragon Trident"] = { Rarity = "Legendary", Order = 2 },
		["Saber"] = { Rarity = "Legendary", Order = 2 },
		["Canvander"] = { Rarity = "Legendary", Order = 2 },
		["Dark Dagger"] = { Rarity = "Legendary", Order = 2 },
		["Dragonheart"] = { Rarity = "Legendary", Order = 2 },
		["Koko"] = { Rarity = "Legendary", Order = 2 },
		["Midnight Blade"] = { Rarity = "Legendary", Order = 2 },
		["Oroshi"] = { Rarity = "Legendary", Order = 2 },
		["Pole (1st Form)"] = { Rarity = "Legendary", Order = 2 },
		["Pole (2nd Form)"] = { Rarity = "Legendary", Order = 2 },
		["Saishi"] = { Rarity = "Legendary", Order = 2 },
		["Shizu"] = { Rarity = "Legendary", Order = 2 },
		["Longsword"] = { Rarity = "Legendary", Order = 2 },
		["Pipe"] = { Rarity = "Legendary", Order = 2 },
		["Soul Cane"] = { Rarity = "Legendary", Order = 2 },
		["Trident"] = { Rarity = "Legendary", Order = 2 },
		["Wardens Sword"] = { Rarity = "Legendary", Order = 2 },
		["Bisento"] = { Rarity = "Legendary", Order = 2 },
		["Triple Katana"] = { Rarity = "Legendary", Order = 2 },
		["Twin Hooks"] = { Rarity = "Legendary", Order = 2 },
		["Dual-Headed Blade"] = { Rarity = "Legendary", Order = 2 },
		["Flail"] = { Rarity = "Legendary", Order = 2 },
		["Gravity Blade"] = { Rarity = "Legendary", Order = 2 },
		["Spikey Trident"] = { Rarity = "Rare", Order = 3 },
		["Fishing Trophy"] = { Rarity = "Rare", Order = 3 },
		["Shark Saw"] = { Rarity = "Rare", Order = 3 },
		["Iron Mace"] = { Rarity = "Uncommon", Order = 4 },
		["Cutlass"] = { Rarity = "Common", Order = 5 },
		["Katana"] = { Rarity = "Common", Order = 5 },
		["Dual Katana"] = { Rarity = "Common", Order = 5 },
	},
	BoatsList = {
		'Dinghy',
		'PirateSloop',
		'PirateBrigade',
		'PirateGrandBrigade',
		'MarineSloop',
		'MarineBrigade',
		'MarineGrandBrigade',
		'Beast Hunter',
		'Lantern',
		'Guardian',
		'Grand Brigade',
		'Sloop',
		'The Sentinel'
	},
	ZoneList = {
		'Level 1',
		'Level 2',
		'Level 3',
		'Level 4',
		'Level 5',
		'Level 6',
		'Infinite'
	},
	SeaEventTargets = {
		"Terror Shark",
		"Sea Beast",
		"Shark",
		"Piranha",
		"Fish Crew Member",
		"Pirate Brigade",
		"Pirate Grand Brigade",
		"Ghost Ship"
	},
	RodsList = {
		"Fishing Rod",
		"Gold Rod",
		"Shark Rod",
		"Shell Rod",
		"Treasure Rod",
		"Shark (Corrupted)",
		"Shell (Celestial)"
	},
	BaitsList = {
		"Basic Bait",
		"Kelp Bait",
		"Good Bait",
		"Abyssal Bait",
		"Frozen Bait",
		"Epic Bait",
		"Carnivore Bait"
	},
	DungeonCards = {
		"Hyper",
		"Overflow",
		"Fortress",
		"Shadow",
		"Sniper",
		"Lifesteal",
		"Unbreakable",
		"Health",
		"Defense",
		"Armor",
		"Melee",
		"Sword",
		"Fruit",
		"Gun"
	},
	TrainMethods = {
		"Bones",
		"Cakes"
	},
	LegendarySwordNames = {
		"Shizu",
		"Oroshi",
		"Saishi"
	},
	BossHopNames = {
		"Greybeard",
		"Darkbeard",
		"Cursed Captain",
		"rip_indra True Form",
		"Soul Reaper",
		"Cake Prince",
		"Dough King",
		"Tyrant of the Skies"
	},
	BossMap = {
		["Greybeard"] = "Greybeard",
		["Darkbeard"] = "Darkbeard",
		["Cursed Captain"] = "CursedCaptain",
		["rip_indra True Form"] = "Ripindra",
		["Soul Reaper"] = "SoulReaper",
		["Cake Prince"] = "CakePrince",
		["Dough King"] = "DoughKing",
		["Tyrant of the Skies"] = "Tyrant"
	},
	ScrollList = {
		"Common Scroll",
		"Rare Scroll",
		"Legendary Scroll",
		"Mythical Scroll"
	},
	ChestTiers = {
		"Diamond",
		"Gold",
		"Silver"
	},
	IgnoreNPC = {
		"Quest",
		"Boat",
		"Home"
	},
	DracoSequence = {
		"Relic1",
		"EndRelic1",
		"Relic2",
		"EndRelic2",
		"Relic3",
		"EndRelic3"
	},
	SwordList = {
		"Shizu",
		"Saishi",
		"Oroshi"
	},
	DealerFruitList = {
		"Rocket-Rocket",
		"Spin-Spin",
		"Blade-Blade",
		"Spring-Spring",
		"Bomb-Bomb",
		"Smoke-Smoke",
		"Spike-Spike",
		"Flame-Flame",
		"Ice-Ice",
		"Sand-Sand",
		"Dark-Dark",
		"Diamond-Diamond",
		"Rubber-Rubber",
		"Eagle-Eagle",
		"Light-Light",
		"Ghost-Ghost",
		"Magma-Magma",
		"Quake-Quake",
		"Love-Love",
		"Spider-Spider",
		"Sound-Sound",
		"Mammoth-Mammoth",
		"Buddha-Buddha",
		"Creation-Creation",
		"Phoenix-Phoenix",
		"Portal-Portal",
		"Lightning-Lightning",
		"Pain-Pain",
		"Blizzard-Blizzard",
		"Gravity-Gravity",
		"T-Rex-T-Rex",
		"Shadow-Shadow",
		"Venom-Venom",
		"Gas-Gas",
		"Spirit-Spirit",
		"Tiger-Tiger",
		"Dough-Dough",
		"Yeti-Yeti",
		"Kitsune-Kitsune",
		"Control-Control",
		"Dragon-Dragon",
		"Leopard-Leopard",
		"Skull-Skull",
		"Paw-Paw",
		"Gravity Beast-Gravity Beast",
		"Barrier-Barrier",
		"Bomb-Bomb",
		"Op Op-Op Op",
	}
}
function hoangtuveu()
    local W = {Instances = {}}
    repeat task.wait() until game.CoreGui
    local ISLAND_DIM = 0
    local ISLAND_SHOW_ALERT = false
    do
        local TweenService = game:GetService("TweenService")
        local WHITE, SUB = Color3.new(1, 1, 1), Color3.fromRGB(165, 170, 188)
        local Back = Enum.EasingStyle.Back
        local MED = Enum.Font.GothamMedium
        local function tw(inst, props, t, style, dir)
            TweenService:Create(inst, TweenInfo.new(t or 0.3, style or Enum.EasingStyle.Quint, dir or Enum.EasingDirection.Out), props):Play()
        end
        local function new(class, props)
            local i = Instance.new(class)
            for k, v in pairs(props) do
                if k ~= "Parent" then i[k] = v end
            end
            i.Parent = props.Parent
            return i
        end
        local function round(inst, r)
            return new("UICorner", { CornerRadius = r == 1 and UDim.new(1, 0) or UDim.new(0, r), Parent = inst })
        end
        local ICONS = { { 0x1F000, 0x1FAFF }, { 0x2600, 0x27BF }, { 0x2300, 0x23FF }, { 0x25A0, 0x25FF }, { 0x2B00, 0x2BFF }, { 0xFE0F, 0xFE0F }, { 0x200D, 0x200D }, { 0x20E3, 0x20E3 } }
        local function noIcons(s)
            s = tostring(s or "")
            local ok, res = pcall(function()
                local out = {}
                for _, cp in utf8.codes(s) do
                    local drop = false
                    for _, r in ipairs(ICONS) do
                        if cp >= r[1] and cp <= r[2] then
                            drop = true
                            break
                        end
                    end
                    if not drop then out[#out + 1] = utf8.char(cp) end
                end
                return table.concat(out)
            end)
            s = ok and res or s
            s = s:gsub("%s%s+", " ")
            s = s:gsub("^%s+", "")
            s = s:gsub("%s+$", "")
            return s
        end
        local function plain(s) return noIcons((tostring(s or ""):gsub("<[^>]+>", ""))) end
        local function clean(s)
            s = plain(s)
            if s == "" or s == " " or s == "..." or s == "n/a" then return nil end
            return s
        end
        local function stripTask(s)
            s = tostring(s or "")
            return s:match("^%a+Task%s*:%s*(.+)$") or s
        end
        local function colorFor(s)
            s = s:lower()
            if s:find("boss") or s:find("elite") then return Color3.fromRGB(255, 95, 95)
            elseif s:find("raid") then return Color3.fromRGB(175, 115, 255)
            elseif s:find("quest") or s:find("saber") or s:find("guitar") or s:find("cursed") or s:find("cdk") or s:find("race") then return Color3.fromRGB(255, 205, 80)
            elseif s:find("travel") or s:find("hop") or s:find("rejoin") then return Color3.fromRGB(255, 150, 70)
            elseif s:find("material") or s:find("resource") or s:find("fragment") or s:find("bones") or s:find("collect") then return Color3.fromRGB(70, 225, 225)
            elseif s:find("level") or s:find("farm") then return Color3.fromRGB(85, 225, 125) end
            return Color3.fromRGB(110, 180, 255)
        end
        local BOLD = Enum.Font.GothamBold
        local T = {}
        local shown, override, token, lastC = true, nil, 0, nil
        local expanded, compactW, lastH = false, 200, 0
        local cam = workspace.CurrentCamera
        local vp = cam and cam.ViewportSize or Vector2.new(1280, 720)
        local maxW = math.min(420, vp.X - 24)
        local gui = new("ScreenGui", { Name = "KaitunUI", ResetOnSpawn = false, IgnoreGuiInset = true, DisplayOrder = 1000, ZIndexBehavior = Enum.ZIndexBehavior.Sibling })
        local okParent = pcall(function() gui.Parent = (gethui and gethui()) or game:GetService("CoreGui") end)
        if not okParent then gui.Parent = game:GetService("Players").LocalPlayer:WaitForChild("PlayerGui") end
        local dimFrame = new("Frame", { Size = UDim2.fromScale(1, 1), BackgroundColor3 = Color3.new(0, 0, 0), BackgroundTransparency = 1, BorderSizePixel = 0, ZIndex = 0, Parent = gui })
        local blurEffect
        local function setDim(c)
            c = math.clamp(c, 0, 0.95)
            tw(dimFrame, { BackgroundTransparency = 1 - c }, 0.3, Enum.EasingStyle.Cubic)
            if c <= 0 and not blurEffect then return end
            if not blurEffect then
                blurEffect = new("BlurEffect", { Name = "CustomBlur", Size = 0, Parent = game:GetService("Lighting") })
            end
            tw(blurEffect, { Size = c * 30 }, 0.3, Enum.EasingStyle.Cubic)
        end
        local blocker = new("TextButton", { Text = "", Size = UDim2.fromScale(1, 1), BackgroundTransparency = 1, Visible = false, ZIndex = 8, Parent = gui })
        local halo = new("Frame", { AnchorPoint = Vector2.new(0.5, 0), Position = UDim2.new(0.5, 0, 0, -64), Size = UDim2.fromOffset(218, 66), BackgroundColor3 = Color3.fromRGB(110, 180, 255), BackgroundTransparency = 0.93, BorderSizePixel = 0, ZIndex = 9, Parent = gui })
        round(halo, 30)
        local root = new("Frame", { Name = "Island", AnchorPoint = Vector2.new(0.5, 0), Position = UDim2.new(0.5, 0, 0, -50), Size = UDim2.fromOffset(compactW, 46), BackgroundColor3 = WHITE, BackgroundTransparency = 0.03, BorderSizePixel = 0, ZIndex = 10, Parent = gui })
        local corner = round(root, 23)
        new("UIGradient", { Rotation = 90, Color = ColorSequence.new(Color3.fromRGB(38, 40, 52), Color3.fromRGB(8, 8, 12)), Parent = root })
        new("UIStroke", { Color = WHITE, Transparency = 0.86, Thickness = 1, ApplyStrokeMode = Enum.ApplyStrokeMode.Border, Parent = root })
        local scale = new("UIScale", { Parent = root })
        root:GetPropertyChangedSignal("Size"):Connect(function()
            local s = root.Size
            halo.Size = UDim2.fromOffset(s.X.Offset + 28, s.Y.Offset + 28)
        end)
        tw(root, { Position = UDim2.new(0.5, 0, 0, 10) }, 0.8, Enum.EasingStyle.Elastic)
        tw(halo, { Position = UDim2.new(0.5, 0, 0, -4) }, 0.8, Enum.EasingStyle.Elastic)
        local clip = new("CanvasGroup", { Size = UDim2.fromScale(1, 1), BackgroundTransparency = 1, ZIndex = 11, Parent = root })
        local clipCorner = round(clip, 23)
        local compact = new("CanvasGroup", { Size = UDim2.fromScale(1, 1), BackgroundTransparency = 1, Parent = clip })
        local dot = new("Frame", { AnchorPoint = Vector2.new(0.5, 0.5), Position = UDim2.new(0, 18, 0.5, 0), Size = UDim2.fromOffset(9, 9), BackgroundColor3 = Color3.fromRGB(110, 180, 255), BorderSizePixel = 0, Parent = compact })
        round(dot, 1)
        local rings = {}
        for i = 1, 2 do
            local r = new("Frame", { AnchorPoint = Vector2.new(0.5, 0.5), Position = UDim2.new(0, 18, 0.5, 0), Size = UDim2.fromOffset(9, 9), BackgroundTransparency = 1, BorderSizePixel = 0, Parent = compact })
            round(r, 1)
            local st = new("UIStroke", { Color = dot.BackgroundColor3, Thickness = 1.6, Transparency = 0.15, Parent = r })
            rings[i] = st
            local info = TweenInfo.new(1.8, Enum.EasingStyle.Quad, Enum.EasingDirection.Out, -1, false, (i - 1) * 0.9)
            TweenService:Create(r, info, { Size = UDim2.fromOffset(30, 30) }):Play()
            TweenService:Create(st, info, { Transparency = 1 }):Play()
        end
        local txt = new("TextLabel", { Position = UDim2.fromOffset(36, 6), Size = UDim2.new(1, -52, 0, 18), BackgroundTransparency = 1, Font = BOLD, TextSize = 13, TextColor3 = WHITE, TextXAlignment = Enum.TextXAlignment.Left, TextTruncate = Enum.TextTruncate.AtEnd, Text = "Starting...", Parent = compact })
        local subTxt = new("TextLabel", { Position = UDim2.fromOffset(36, 24), Size = UDim2.new(1, -52, 0, 15), BackgroundTransparency = 1, Font = MED, TextSize = 11, TextColor3 = Color3.fromRGB(165, 172, 195), TextXAlignment = Enum.TextXAlignment.Left, TextTruncate = Enum.TextTruncate.AtEnd, Text = "", Parent = compact })
        local hit = new("TextButton", { Text = "", Size = UDim2.fromScale(1, 1), BackgroundTransparency = 1, ZIndex = 12, Parent = root })
        local full = new("CanvasGroup", { Size = UDim2.fromScale(1, 1), BackgroundTransparency = 1, GroupTransparency = 1, Visible = false, Parent = clip })
        local grab = new("TextButton", { Text = "", AnchorPoint = Vector2.new(0.5, 0), Position = UDim2.new(0.5, 0, 0, 4), Size = UDim2.fromOffset(70, 16), BackgroundTransparency = 1, Parent = full })
        local bar = new("Frame", { AnchorPoint = Vector2.new(0.5, 0.5), Position = UDim2.fromScale(0.5, 0.5), Size = UDim2.fromOffset(34, 4), BackgroundColor3 = WHITE, BackgroundTransparency = 0.7, BorderSizePixel = 0, Parent = grab })
        round(bar, 1)
        local list = new("Frame", { Position = UDim2.fromOffset(18, 52), Size = UDim2.new(1, -36, 0, 0), AutomaticSize = Enum.AutomaticSize.Y, BackgroundTransparency = 1, Parent = full })
        new("UIListLayout", { Padding = UDim.new(0, 8), SortOrder = Enum.SortOrder.LayoutOrder, Parent = list })
        local rows = {}
        for i, r in ipairs({ { "Main", "ĐANG LÀM" }, { "Sub", "CHI TIẾT" } }) do
            local isMain = i == 1
            local f = new("Frame", { Size = UDim2.new(1, 0, 0, 0), AutomaticSize = Enum.AutomaticSize.Y, BackgroundColor3 = WHITE, BackgroundTransparency = isMain and 0.9 or 0.95, BorderSizePixel = 0, LayoutOrder = i, Parent = list })
            round(f, 14)
            local inner = new("Frame", { Size = UDim2.new(1, 0, 0, 0), AutomaticSize = Enum.AutomaticSize.Y, BackgroundTransparency = 1, BorderSizePixel = 0, Parent = f })
            new("UIPadding", { PaddingLeft = UDim.new(0, 14), PaddingRight = UDim.new(0, 12), PaddingTop = UDim.new(0, 8), PaddingBottom = UDim.new(0, 9), Parent = inner })
            new("UIListLayout", { Padding = UDim.new(0, 2), SortOrder = Enum.SortOrder.LayoutOrder, Parent = inner })
            if isMain then
                rows.Accent = new("Frame", { Position = UDim2.fromOffset(5, 10), Size = UDim2.fromOffset(3, 28), BackgroundColor3 = Color3.fromRGB(110, 180, 255), BorderSizePixel = 0, Parent = f })
                round(rows.Accent, 2)
            end
            new("TextLabel", { Size = UDim2.new(1, 0, 0, 12), BackgroundTransparency = 1, Font = BOLD, TextSize = 9, TextColor3 = SUB, TextXAlignment = Enum.TextXAlignment.Left, Text = r[2], LayoutOrder = 1, Parent = inner })
            rows[r[1]] = new("TextLabel", { Size = UDim2.new(1, 0, 0, 0), AutomaticSize = Enum.AutomaticSize.Y, BackgroundTransparency = 1, Font = isMain and BOLD or MED, TextSize = isMain and 15 or 12, TextColor3 = isMain and WHITE or Color3.fromRGB(190, 196, 215), TextWrapped = true, RichText = true, TextXAlignment = Enum.TextXAlignment.Left, TextYAlignment = Enum.TextYAlignment.Top, Text = "-", LayoutOrder = 2, Parent = inner })
        end
        do
            local f = new("Frame", { Size = UDim2.new(1, 0, 0, 34), BackgroundColor3 = WHITE, BackgroundTransparency = 0.95, BorderSizePixel = 0, LayoutOrder = 3, Parent = list })
            round(f, 14)
            rows.Quick = new("TextLabel", { Size = UDim2.new(1, -20, 1, 0), Position = UDim2.fromOffset(10, 0), BackgroundTransparency = 1, Font = MED, TextSize = 12, TextColor3 = Color3.fromRGB(190, 196, 215), RichText = true, TextXAlignment = Enum.TextXAlignment.Center, TextTruncate = Enum.TextTruncate.AtEnd, Text = "", Parent = f })
        end
        local DISCORD = "discord.gg/BQaR7NfgQ"
        do
            local f = new("Frame", { Size = UDim2.new(1, 0, 0, 0), AutomaticSize = Enum.AutomaticSize.Y, BackgroundTransparency = 1, LayoutOrder = 99, Parent = list })
            new("UIListLayout", { Padding = UDim.new(0, 1), SortOrder = Enum.SortOrder.LayoutOrder, Parent = f })
            new("TextLabel", { Size = UDim2.new(1, 0, 0, 12), BackgroundTransparency = 1, Font = MED, TextSize = 10, TextColor3 = SUB, TextXAlignment = Enum.TextXAlignment.Left, Text = "DISCORD", LayoutOrder = 1, Parent = f })
            local d = new("TextButton", { Text = DISCORD, Size = UDim2.new(1, 0, 0, 18), BackgroundTransparency = 1, Font = MED, TextSize = 13, TextColor3 = Color3.fromRGB(0, 150, 255), TextXAlignment = Enum.TextXAlignment.Left, LayoutOrder = 2, Parent = f })
            d.MouseButton1Click:Connect(function()
                pcall(function() (setclipboard or toclipboard)(DISCORD) end)
                d.Text = "Copied!"
                task.delay(1.2, function() d.Text = DISCORD end)
            end)
        end
        local TL, TR = Enum.TextXAlignment.Left, Enum.TextXAlignment.Right
        local GLASS, GREEN, RED = Color3.fromRGB(26, 28, 40), Color3.fromRGB(60, 200, 110), Color3.fromRGB(255, 70, 70)
        local BTN, PW, PH = 40, math.min(470, vp.X - 28), math.min(540, vp.Y - 60)
        local panelOpen, pTk = false, 0
        local ITEMS = {
            { "Godhuman", { Image = "rbxassetid://118058864367599", RectOffset = Vector2.new(305, 1), RectSize = Vector2.new(150, 150) } },
            { "Cursed Dual Katana", { Image = "rbxassetid://71600490378919", RectOffset = Vector2.new(153, 305), RectSize = Vector2.new(150, 150) } },
            { "Skull Guitar", { Image = "rbxassetid://115308324665471", RectOffset = Vector2.new(457, 609), RectSize = Vector2.new(150, 150) } },
            { "Mirror Fractal", { Image = "rbxassetid://114364018523801", RectOffset = Vector2.new(305, 305), RectSize = Vector2.new(150, 150) } },
            { "Valkyrie Helm", { Image = "rbxassetid://75835781329866", RectOffset = Vector2.new(305, 1), RectSize = Vector2.new(150, 150) } },
        }
        local function try(fn, default)
            local ok, v = pcall(fn)
            if ok and v ~= nil then return v end
            return default
        end
        local function fmtNum(n)
            n = tonumber(n)
            if not n then return "-" end
            local r = tostring(math.floor(n)):reverse():gsub("(%d%d%d)", "%1,")
            return (r:reverse():gsub("^,", ""))
        end
        local function norm(s) return (tostring(s):lower():gsub("[%s_]", "")) end
        local spriteMap
        local function getIcon(name)
            if not spriteMap then
                local m = {}
                local setId = setthreadidentity or setidentity or set_thread_identity
                local getId = getthreadidentity or getidentity or get_thread_identity
                local old = getId and getId()
                if setId and old then pcall(setId, 2) end
                pcall(function()
                    for _, d in pairs(require(game.ReplicatedStorage.ItemConfig).dumpItems()) do
                        local ix, dp = d.Index, d.Display
                        if ix and dp and dp.Sprite then
                            m[norm((tostring(ix.DebugLabel or ""):gsub("%s*%[.-%]%s*$", "")))] = dp.Sprite
                            if dp.Name then m[norm((tostring(dp.Name):gsub("%s*%[.-%]%s*$", "")))] = dp.Sprite end
                        end
                    end
                end)
                if setId and old then pcall(setId, old) end
                if next(m) == nil then return nil end
                spriteMap = m
            end
            return spriteMap[norm(name)]
        end
        local btn = new("TextButton", { Name = "StatsBtn", AnchorPoint = Vector2.new(0.5, 0), Position = UDim2.new(0.5, 0, 0, 64), Size = UDim2.fromOffset(92, 28), BackgroundColor3 = Color3.new(0, 0, 0), BackgroundTransparency = 0.1, Text = "One UI", Font = BOLD, TextSize = 12, TextColor3 = WHITE, AutoButtonColor = false, ZIndex = 30, Parent = gui })
        round(btn, 14)
        new("UIStroke", { Color = WHITE, Transparency = 0.75, Parent = btn })
        local panel = new("Frame", { AnchorPoint = Vector2.new(0.5, 0.5), Position = UDim2.new(0.5, 0, 0, 78), Size = UDim2.fromOffset(92, 28), BackgroundColor3 = Color3.new(0, 0, 0), BackgroundTransparency = 0.1, BorderSizePixel = 0, Visible = false, ZIndex = 25, Parent = gui })
        local pCorner = round(panel, 14)
        new("UIStroke", { Color = WHITE, Transparency = 0.78, Parent = panel })
        local pc = new("CanvasGroup", { Size = UDim2.fromScale(1, 1), BackgroundTransparency = 1, GroupTransparency = 1, ZIndex = 26, Parent = panel })
        round(pc, 28)
        new("ImageLabel", { Size = UDim2.fromScale(1, 1), BackgroundTransparency = 1, Image = "rbxassetid://108295407404904", ImageTransparency = 0.45, ScaleType = Enum.ScaleType.Crop, ZIndex = 0, Parent = pc })
        new("Frame", { Size = UDim2.fromScale(1, 1), BackgroundColor3 = Color3.fromRGB(10, 12, 22), BackgroundTransparency = 0.38, BorderSizePixel = 0, ZIndex = 0, Parent = pc })
        local lw = math.floor((PW - 36) * 0.42)
        local rw = PW - 36 - lw
        local cardHost
        local function card(x, y, w, h, title)
            local c = new("Frame", { Position = UDim2.new(x[1], x[2], y[1], y[2]), Size = UDim2.new(w[1], w[2], h[1], h[2]), BackgroundColor3 = WHITE, BackgroundTransparency = 0.92, BorderSizePixel = 0, Parent = cardHost or pc })
            round(c, 16)
            new("UIStroke", { Color = WHITE, Transparency = 0.9, Parent = c })
            new("TextLabel", { Position = UDim2.fromOffset(12, 7), Size = UDim2.new(1, -24, 0, 14), BackgroundTransparency = 1, Font = BOLD, TextSize = 10, TextColor3 = SUB, TextXAlignment = TL, Text = title:upper(), Parent = c })
            return c
        end
        local function scroller(parent)
            local s = new("ScrollingFrame", { Position = UDim2.fromOffset(8, 26), Size = UDim2.new(1, -16, 1, -32), BackgroundTransparency = 1, BorderSizePixel = 0, ScrollBarThickness = 2, CanvasSize = UDim2.new(), AutomaticCanvasSize = Enum.AutomaticSize.Y, Parent = parent })
            new("UIListLayout", { Padding = UDim.new(0, 6), SortOrder = Enum.SortOrder.LayoutOrder, Parent = s })
            return s
        end
        local function mkRow(parent, name, right, color, icon, order)
            local r = new("Frame", { Size = UDim2.new(1, 0, 0, 34), BackgroundColor3 = color or WHITE, BackgroundTransparency = color and 0.5 or 0.92, BorderSizePixel = 0, LayoutOrder = order, Parent = parent })
            round(r, 10)
            local im = new("ImageLabel", { Position = UDim2.fromOffset(6, 5), Size = UDim2.fromOffset(24, 24), BackgroundTransparency = 1, ScaleType = Enum.ScaleType.Fit, Parent = r })
            if type(icon) == "table" and type(icon.Image) == "string" then
                im.Image = icon.Image
                im.ImageRectOffset = icon.RectOffset or icon.ImageRectOffset or Vector2.zero
                im.ImageRectSize = icon.RectSize or icon.ImageRectSize or Vector2.zero
            end
            new("TextLabel", { Position = UDim2.fromOffset(38, 0), Size = UDim2.new(1, right and -88 or -46, 1, 0), BackgroundTransparency = 1, Font = MED, TextSize = 12, TextColor3 = WHITE, TextXAlignment = TL, TextTruncate = Enum.TextTruncate.AtEnd, Text = name, Parent = r })
            if right then
                new("TextLabel", { Name = "Tag", AnchorPoint = Vector2.new(1, 0), Position = UDim2.new(1, -8, 0, 0), Size = UDim2.fromOffset(44, 34), BackgroundTransparency = 1, Font = BOLD, TextSize = 11, TextColor3 = Color3.fromRGB(215, 220, 235), TextXAlignment = TR, Text = tostring(right), Parent = r })
            end
            return r
        end
        local PAD, GAP = 14, 8
        local innerW = PW - PAD * 2
        local HDR_H = 54
        local hdr = card({ 0, PAD }, { 0, PAD }, { 0, innerW }, { 0, HDR_H }, "")
        new("TextLabel", { Position = UDim2.fromOffset(14, 6), Size = UDim2.new(1, -28, 0, 14), BackgroundTransparency = 1, Font = BOLD, TextSize = 11, TextColor3 = Color3.fromRGB(110, 180, 255), TextXAlignment = TL, Text = "Yeager Hub Kaitun", Parent = hdr })
        local hdrLeft = new("TextLabel", { Position = UDim2.fromOffset(14, 16), Size = UDim2.new(0.6, 0, 1, -16), BackgroundTransparency = 1, Font = BOLD, TextSize = 15, TextColor3 = WHITE, TextXAlignment = TL, Text = "Sea 1", Parent = hdr })
        local hdrRight = new("TextLabel", { AnchorPoint = Vector2.new(1, 0), Position = UDim2.new(1, -14, 0, 16), Size = UDim2.new(0.4, 0, 1, -16), BackgroundTransparency = 1, Font = MED, TextSize = 12, TextColor3 = SUB, TextXAlignment = TR, Text = "", Parent = hdr })
        local tiles = {}
        local tileW = math.floor((innerW - GAP * 2) / 3)
        for i, nm in ipairs({ "Level", "Beli", "Fragments" }) do
            local t = card({ 0, PAD + (i - 1) * (tileW + GAP) }, { 0, PAD + HDR_H + GAP }, { 0, tileW }, { 0, 62 }, nm)
            tiles[nm] = new("TextLabel", { Position = UDim2.fromOffset(12, 24), Size = UDim2.new(1, -20, 0, 30), BackgroundTransparency = 1, Font = BOLD, TextSize = 20, TextColor3 = WHITE, TextXAlignment = TL, TextTruncate = Enum.TextTruncate.AtEnd, Text = "-", Parent = t })
        end
        local colTop = PAD + HDR_H + GAP + 62 + GAP
        local colH = PH - colTop - PAD
        local lw = math.floor((innerW - GAP) * 0.44)
        local rw = innerW - GAP - lw
        local itemCard = card({ 0, PAD }, { 0, colTop }, { 0, lw }, { 0, colH }, "Key items")
        local itemBox = scroller(itemCard)
        local itemRows = {}
        for i, it in ipairs(ITEMS) do itemRows[i] = mkRow(itemBox, it[1], "Chưa", RED, it[2], i) end
        local halfH = math.floor((colH - GAP) / 2)
        local meleeBox = scroller(card({ 0, PAD + lw + GAP }, { 0, colTop }, { 0, rw }, { 0, halfH }, "Melee mastery"))
        local swordBox = scroller(card({ 0, PAD + lw + GAP }, { 0, colTop + halfH + GAP }, { 0, rw }, { 0, colH - halfH - GAP }, "Swords"))
        local sigM, sigS = "", ""
        local function fill(box, list, sig, old)
            if sig == old then return old end
            for _, c in ipairs(box:GetChildren()) do if c:IsA("Frame") then c:Destroy() end end
            for i, e in ipairs(list) do
                local r = mkRow(box, e[1], e[2], nil, getIcon(e[1]), i)
                local m = tonumber(e[2])
                if m then
                    local tr = new("Frame", { Position = UDim2.new(0, 38, 1, -7), Size = UDim2.new(1, -92, 0, 3), BackgroundColor3 = WHITE, BackgroundTransparency = 0.82, BorderSizePixel = 0, Parent = r })
                    round(tr, 2)
                    local fl = new("Frame", { Size = UDim2.fromScale(math.clamp(m / 600, 0.02, 1), 1), BackgroundColor3 = m >= 600 and GREEN or Color3.fromRGB(110, 180, 255), BorderSizePixel = 0, Parent = tr })
                    round(fl, 2)
                end
            end
            return sig
        end
        local function refreshStats()
            local pd = try(function() return ScriptStorage.PlayerData end, {})
            local bp = try(function() return ScriptStorage.Backpack end, {})
            local ml = try(function() return ScriptStorage.Melees end, {})
            local owned = {}
            for n in pairs(bp) do owned[norm(n)] = true end
            for n in pairs(ml) do owned[norm(n)] = true end
            for i, it in ipairs(ITEMS) do
                local has = owned[norm(it[1])]
                local c = has and GREEN or RED
                if itemRows[i].BackgroundColor3 ~= c then tw(itemRows[i], { BackgroundColor3 = c }, 0.3) end
                local tag = itemRows[i]:FindFirstChild("Tag")
                if tag then tag.Text = has and "Có" or "Chưa" end
            end
            tiles.Level.Text = fmtNum(pd.Level)
            tiles.Beli.Text = fmtNum(pd.Beli)
            tiles.Fragments.Text = fmtNum(pd.Fragments)
            hdrLeft.Text = "Sea " .. tostring(try(function() return SeaIndex end, "?")) .. "  ·  " .. tostring(try(function() return game.Players.LocalPlayer.Data.Race.Value end, "?")) .. " V" .. tostring(pd.RaceLevel or 1)
            local el = os.time() - (timeee or os.time())
            hdrRight.Text = string.format("%02d:%02d:%02d", math.floor(el / 3600), math.floor(el / 60) % 60, el % 60)
            local ms, ss = {}, {}
            for n, lv in pairs(ml) do ms[#ms + 1] = { tostring(n), lv } end
            for n, e in pairs(bp) do
                if type(e) == "table" and e.Type == "Sword" then ss[#ss + 1] = { tostring(n), e.Mastery } end
            end
            if not spriteMap then getIcon("") end
            local function by(a, b) return a[1] < b[1] end
            table.sort(ms, by); table.sort(ss, by)
            local function sg(l) local t = {} for _, e in ipairs(l) do t[#t + 1] = e[1] .. (e[2] or "") end return table.concat(t, "|") .. (spriteMap and "#" or "") end
            sigM = fill(meleeBox, ms, sg(ms), sigM)
            sigS = fill(swordBox, ss, sg(ss), sigS)
        end
        local function setPanel(v)
            if panelOpen == v then return end
            panelOpen = v
            pTk = pTk + 1
            local tk = pTk
            btn.Text = v and "Close UI" or "One UI"
            if v then
                refreshStats()
                panel.Visible = true
                tw(panel, { Size = UDim2.fromOffset(PW, PH), Position = UDim2.fromScale(0.5, 0.5), BackgroundColor3 = GLASS, BackgroundTransparency = 0.28 }, 0.6)
                tw(pCorner, { CornerRadius = UDim.new(0, 28) }, 0.6)
                task.delay(0.22, function() if pTk == tk then tw(pc, { GroupTransparency = 0 }, 0.35) end end)
            else
                tw(pc, { GroupTransparency = 1 }, 0.15)
                tw(panel, { Size = UDim2.fromOffset(92, 28), Position = UDim2.new(0.5, 0, 0, 78), BackgroundColor3 = Color3.new(0, 0, 0), BackgroundTransparency = 0.1 }, 0.5, Enum.EasingStyle.Quint, Enum.EasingDirection.InOut)
                tw(pCorner, { CornerRadius = UDim.new(0, 14) }, 0.5)
                task.delay(0.55, function() if pTk == tk then panel.Visible = false end end)
            end
        end
        btn.MouseButton1Click:Connect(function() setPanel(not panelOpen) end)
        local function expandedH()
            return math.clamp(list.AbsoluteSize.Y + 66, 110, vp.Y - 40)
        end
        local function resize()
            local w, h = compactW, 46
            if not shown then w, h = 36, 36
            elseif expanded then w, h = math.min(380, vp.X - 24), expandedH() end
            tw(root, { Size = UDim2.fromOffset(w, h) }, 0.5, Back)
        end
        local function expand(v)
            if expanded == v or not shown then return end
            expanded = v
            blocker.Visible, hit.Visible = v, not v
            btn.Visible = not v
            tw(corner, { CornerRadius = UDim.new(0, v and 28 or 23) }, 0.5)
            tw(clipCorner, { CornerRadius = UDim.new(0, v and 28 or 23) }, 0.5)
            if v then
                tw(compact, { GroupTransparency = 1 }, 0.15)
                list.Position = UDim2.fromOffset(18, 64)
                task.delay(0.12, function()
                    if expanded then
                        compact.Visible, full.Visible = false, true
                        tw(full, { GroupTransparency = 0 }, 0.3)
                        tw(list, { Position = UDim2.fromOffset(18, 52) }, 0.45, Back)
                        task.wait()
                        resize()
                    end
                end)
                resize()
            else
                tw(full, { GroupTransparency = 1 }, 0.15)
                resize()
                task.delay(0.15, function()
                    if not expanded then
                        full.Visible, compact.Visible = false, true
                        tw(compact, { GroupTransparency = 0 }, 0.3)
                    end
                end)
            end
        end
        hit.MouseButton1Click:Connect(function()
            if shown then expand(true) else ToggleUI(true) end
        end)
        grab.MouseButton1Click:Connect(function() expand(false) end)
        blocker.MouseButton1Click:Connect(function() expand(false) end)
        hit.MouseEnter:Connect(function() tw(scale, { Scale = 1.06 }, 0.25, Back) end)
        hit.MouseLeave:Connect(function() tw(scale, { Scale = 1 }, 0.25) end)
        local function notify(text, dur)
            token = token + 1
            local tk = token
            override = text
            task.delay(dur or 2.8, function()
                if token == tk then override = nil end
            end)
        end
        local function refresh()
            local main, sub, status = clean(stripTask(T.Task1)), clean(stripTask(T.Task2)), clean(T.MainTextLabel)
            local cur = override or main or status or "Starting..."
            local pdS = try(function() return ScriptStorage.PlayerData end, {})
            local subCur = (not override) and sub or nil
            if not subCur or subCur == "" then
                subCur = "Lv " .. fmtNum(pdS.Level) .. "  ·  $" .. fmtNum(pdS.Beli)
            end
            if subCur ~= subTxt.Text then
                subTxt.Text = subCur
                if shown and not expanded then
                    local nw = math.clamp(math.max(#cur * 7.4, #subCur * 5.6) + 90, 200, maxW)
                    if math.abs(nw - compactW) > 6 then compactW = nw; resize() end
                end
            end
            if cur ~= txt.Text then
                txt.Text = cur
                txt.TextTransparency = 0.7
                tw(txt, { TextTransparency = 0 }, 0.3)
                txt.TextColor3 = override and Color3.fromRGB(255, 228, 130) or WHITE
                compactW = math.clamp(math.max(#cur * 7.4, #subCur * 5.6) + 90, 200, maxW)
                if shown and not expanded then
                    resize()
                    tw(scale, { Scale = 1.07 }, 0.12)
                    task.delay(0.12, function() tw(scale, { Scale = 1 }, 0.4, Back) end)
                end
                local c = colorFor(main or cur)
                if c ~= lastC then
                    lastC = c
                    tw(dot, { BackgroundColor3 = c }, 0.3)
                    tw(halo, { BackgroundColor3 = c }, 0.3)
                    for _, st in ipairs(rings) do tw(st, { Color = c }, 0.3) end
                end
            end
            local vals = { Main = main, Sub = sub }
            for _, k in ipairs({ "Main", "Sub" }) do
                local v = vals[k] or "-"
                if rows[k].Text ~= v then rows[k].Text = v end
            end
            if rows.Accent and lastC then rows.Accent.BackgroundColor3 = lastC end
            if expanded and rows.Quick then
                local el = os.time() - (timeee or os.time())
                local function chip(k, v) return '<font color="rgb(135,142,165)">' .. k .. '</font> <b><font color="rgb(255,255,255)">' .. v .. '</font></b>' end
                rows.Quick.Text = chip("Lv", fmtNum(pdS.Level)) .. "    " .. chip("Beli", fmtNum(pdS.Beli)) .. "    " .. chip("Frag", fmtNum(pdS.Fragments)) .. "    " .. chip("Time", string.format("%02d:%02d:%02d", math.floor(el / 3600), math.floor(el / 60) % 60, el % 60))
            end
            if expanded then
                if panelOpen then refreshStats() end
                local h = expandedH()
                if math.abs(h - lastH) > 3 then
                    lastH = h
                    resize()
                end
            end
        end
        function SetText(key, text)
            T[key] = tostring(text or "")
        end
        function ToggleUI(v)
            if v == nil then shown = not shown else shown = v and true or false end
            if not shown then
                expand(false)
                tw(txt, { TextTransparency = 1 }, 0.15)
                setDim(0)
            else
                tw(txt, { TextTransparency = 0 }, 0.3)
                setDim(ISLAND_DIM)
            end
            resize()
        end
        W.SetText = SetText
        W.ToggleUI = ToggleUI
        W.Instances = {}
        W.RegisterForBlur = function() end
        W.BlurManager = { SetIntensity = function(_, c) setDim(c) end, RegisterUI = function() end }
        W.ToggleInterface = function(v) gui.Enabled = not v end
        W.Notify = notify
        task.spawn(function()
            while gui.Parent do
                local ok, err = pcall(refresh)
                if not ok then warn("[Island] " .. tostring(err)) end
                task.wait(0.25)
            end
        end)
        local function islandAlert(a, h)
            if not ISLAND_SHOW_ALERT then return end
            pcall(function()
                local t = plain(a ~= nil and tostring(a) or "")
                if h ~= nil and tostring(h) ~= "" then t = t .. (t ~= "" and ": " or "") .. plain(h) end
                if t ~= "" then notify(t) end
            end)
        end
        pcall(function() getgenv().alert = islandAlert end)
        alert = islandAlert
        do
            root.Visible, halo.Visible, btn.Visible = false, false, false
            local cx, cy = vp.X / 2, vp.Y / 2
            local BLACK, INK = Color3.new(0, 0, 0), Color3.fromRGB(240, 244, 255)
            local ov = new("Frame", { Size = UDim2.fromScale(1, 1), BackgroundColor3 = BLACK, BackgroundTransparency = 0.78, BorderSizePixel = 0, ZIndex = 100, Parent = gui })
            local introBlur = new("BlurEffect", { Size = 0, Parent = game:GetService("Lighting") })
            tw(introBlur, { Size = 22 }, 0.6)
            local wrap = new("CanvasGroup", { Size = UDim2.fromScale(1, 1), BackgroundTransparency = 1, ZIndex = 101, Parent = ov })
            local function dotAt(parent, x, y, s, col)
                local d = new("Frame", { AnchorPoint = Vector2.new(0.5, 0.5), Position = UDim2.fromOffset(x, y), Size = UDim2.fromOffset(s, s), BackgroundColor3 = col, BorderSizePixel = 0, ZIndex = 102, Parent = parent })
                round(d, 1)
                return d
            end
            local function bez(a, b, c, t) return a * (1 - t) ^ 2 + b * 2 * (1 - t) * t + c * t * t end
            local function ease(t) return 1 - (1 - t) ^ 3 end
            local RS = game:GetService("RunService")
            local PTS = { 0,264,4,261,8,259,13,256,17,253,21,250,25,248,29,245,33,242,38,239,42,236,46,234,50,231,54,228,58,225,62,222,66,219,70,216,75,214,79,211,83,208,86,204,88,200,90,195,91,190,91,185,92,180,92,175,92,170,92,165,92,160,92,155,92,150,92,145,92,140,92,135,92,130,92,125,91,120,91,115,91,110,91,105,91,100,90,95,90,90,90,85,90,80,89,75,89,70,88,65,88,60,87,55,87,50,87,45,87,40,87,35,88,30,89,25,90,20,92,16,93,11,96,7,100,3,104,2,109,2,114,2,119,3,124,5,128,7,133,10,137,13,140,16,143,20,146,24,148,29,149,34,150,39,151,44,152,49,152,54,153,59,153,63,154,68,154,73,154,78,154,83,154,88,154,93,153,98,152,103,151,108,150,113,149,118,147,123,145,127,143,132,141,136,139,141,136,145,134,149,131,154,129,158,126,162,123,166,120,170,117,174,114,178,110,181,106,185,102,188,98,191,95,194,91,198,89,202,87,207,85,211,83,216,82,221,81,226,80,231,79,236,78,240,77,245,76,250,76,255,75,260,75,265,75,270,76,265,76,260,77,255,78,250,79,245,80,240,81,235,82,230,83,225,84,220,85,216,86,211,88,206,89,201,92,197,95,193,98,189,102,186,106,183,110,180,114,178,119,176,124,175,129,174,134,174,139,173,144,173,149,173,154,174,159,174,164,174,169,174,174,174,179,175,183,177,186,181,188,185,190,190,191,195,193,200,194,205,195,209,196,214,198,219,199,224,200,229,201,234,202,239,204,243,205,248,207,253,210,257,213,261,216,264,221,267,225,269,230,270,235,270,240,270,245,269,250,267,254,265,258,262,262,258,265,255,268,251,270,246,273,242,275,237,276,233,277,228,277,223,278,218,278,213,279,208,279,203,281,198,282,193,284,188,286,184,288,179,290,175,293,171,296,167,300,163,304,160,308,158,313,158,318,160,322,162,326,165,329,170,330,174,331,179,331,184,330,189,329,194,326,198,323,202,320,206,315,208,311,210,306,210,301,211,296,211,291,212,286,213,281,216,279,220,278,225,278,230,279,235,280,239,282,244,284,249,287,252,291,256,296,258,300,260,305,262,310,263,315,264,320,265,325,266,330,266,334,266,339,265,344,264,349,262,353,260,358,257,362,254,366,251,370,248,373,245,377,241,380,238,384,234,388,231,391,227,395,224,399,221,403,217,406,214,408,209,410,205,412,200,413,195,413,190,413,185,413,180,414,175,414,170,414,165,414,160,414,155,415,150,415,145,415,140,416,135,416,130,416,125,417,120,417,115,417,110,417,105,417,100,417,95,417,90,417,85,417,80,417,75,417,70,417,65,417,60,417,55,417,50,418,45,418,40,419,35,419,30,420,25,421,20,422,16,424,11,426,7,430,3,434,1,439,0,444,0,449,2,453,5,456,9,458,13,459,18,459,23,460,28,460,33,460,38,460,43,459,48,459,53,459,58,458,63,457,68,456,73,455,78,454,83,453,87,452,92,450,97,448,102,447,106,445,111,442,115,439,119,435,123,432,127,429,131,427,135,426,140,425,145,424,150,423,155,422,160,422,165,421,170,421,175,421,180,420,185,420,190,420,195,420,200,420,205,420,210,420,215,421,220,421,225,422,230,423,234,424,239,426,244,428,249,429,253,432,258,434,262,438,266,442,268,447,270,452,270,457,269,461,267,466,265,470,262,474,259,478,256,482,253,486,250,489,246,492,242,495,238,497,234,500,229,502,225,504,220,506,215,507,211,509,206,510,201,511,196,512,191,512,186,513,181,513,176,514,171,514,166,514,161,514,156,514,151,514,146,514,141,513,136,513,131,513,126,512,121,512,116,512,111,511,106,511,101,510,96,510,91,510,86,510,81,510,76,509,71,509,66,509,61,509,56,509,51,509,46,510,41,510,36,511,31,512,27,512,22,514,17,515,12,517,7,520,3,524,1,529,0,534,0,539,1,544,3,547,6,548,11,549,16,549,21,549,26,549,31,549,36,548,41,548,46,548,51,547,56,547,61,546,66,545,71,544,76,543,81,542,86,541,91,539,95,537,100,534,104,531,107,527,111,524,114,520,118,518,123,517,128,517,133,516,138,516,143,516,148,516,153,516,158,517,163,517,168,517,173,517,178,517,183,517,188,517,193,518,198,518,203,518,208,519,213,519,218,520,222,521,227,522,232,523,237,524,242,525,247,527,252,529,256,531,260,535,264,539,267,544,269,549,270,553,270,558,270,563,269,568,267,573,265,577,263,582,261,586,259,590,256,594,252,597,249,600,244,602,240,603,235,605,230,607,226,609,221,611,217,613,212,616,208,618,203,621,199,624,196,629,193,633,191,638,189,643,188,648,187,653,186,658,186,663,185,668,185,673,186,677,187,682,190,684,194,686,198,688,203,689,208,690,213,690,218,690,223,690,228,688,233,687,237,685,242,682,246,679,250,676,254,672,257,668,260,663,262,658,263,653,264,649,265,644,264,639,263,634,262,629,260,625,257,621,254,618,250,614,247,611,243,608,239,607,234,606,229,605,224,606,219,607,214,610,210,613,206,617,203,621,200,625,197,629,195,634,192,638,190,643,188,648,187,653,186,658,186,662,187,667,188,672,189,677,190,682,190,687,190,692,189,697,188,702,187,707,186,712,185,716,184,721,182,726,181,731,180,736,178,741,177,745,175,750,174,755,172,759,170,764,169 }
            local k = math.min(340, vp.X * 0.6) / 764
            local ox, oy = cx - 764 * k / 2, cy - 270 * k / 2
            task.spawn(function()
                local dots = {}
                for i = 1, #PTS, 2 do
                    local d = dotAt(wrap, ox + PTS[i] * k, oy + PTS[i + 1] * k, 3.5, INK)
                    d.Visible = false
                    dots[#dots + 1] = d
                end
                for i, d in ipairs(dots) do
                    d.Visible = true
                    if i % 8 == 0 then task.wait(0.03) end
                end
                task.wait(1.4)
                tw(wrap, { GroupTransparency = 1 }, 0.5)
                task.wait(0.6)
                wrap:Destroy()
                local function worm(p0, p1, p2, dur)
                    local n, ws = 16, {}
                    for i = 1, n do ws[i] = dotAt(ov, -50, -50, 5, BLACK) end
                    local t0 = os.clock()
                    while true do
                        local t = (os.clock() - t0) / dur
                        if t >= 1 then break end
                        local h = ease(t) * 1.3
                        for i = 1, n do
                            local u = math.clamp(h - (i - 1) * 0.022, 0, 1)
                            local pos = bez(p0, p1, p2, u)
                            ws[i].Position = UDim2.fromOffset(pos.X, pos.Y)
                            ws[i].Visible = h - (i - 1) * 0.022 >= 0
                        end
                        RS.RenderStepped:Wait()
                    end
                    for _, w in ipairs(ws) do w:Destroy() end
                end
                local c0 = Vector2.new(cx, cy)
                task.spawn(function() worm(Vector2.new(cx - 230, cy - 190), Vector2.new(cx - 60, cy - 90), c0, 0.8) end)
                worm(Vector2.new(cx + 210, cy - 190), Vector2.new(cx + 90, cy + 10), c0, 0.8)
                local ring = new("Frame", { AnchorPoint = Vector2.new(0.5, 0.5), Position = UDim2.fromOffset(cx, cy), Size = UDim2.fromOffset(8, 8), BackgroundColor3 = BLACK, BackgroundTransparency = 1, BorderSizePixel = 0, ZIndex = 102, Parent = ov })
                round(ring, 1)
                local rs = new("UIStroke", { Color = BLACK, Thickness = 3.5, Parent = ring })
                tw(ring, { Size = UDim2.fromOffset(52, 52) }, 0.3)
                task.wait(0.35)
                tw(ring, { Size = UDim2.fromOffset(22, 22), BackgroundTransparency = 0 }, 0.35)
                task.wait(0.45)
                ring:Destroy()
                local d1 = dotAt(ov, cx, cy, 22, BLACK)
                local d2 = dotAt(ov, cx, cy, 22, BLACK)
                tw(d1, { Position = UDim2.fromOffset(cx - 16, cy), Size = UDim2.fromOffset(20, 20) }, 0.3)
                tw(d2, { Position = UDim2.fromOffset(cx + 16, cy), Size = UDim2.fromOffset(15, 15) }, 0.3)
                task.wait(0.7)
                local trail = new("Frame", { AnchorPoint = Vector2.new(0.5, 1), Position = UDim2.fromOffset(cx - 16, cy), Size = UDim2.fromOffset(4, 0), BackgroundColor3 = BLACK, BorderSizePixel = 0, ZIndex = 101, Parent = ov })
                round(trail, 1)
                local sx, sy, tx, ty, dur = cx - 16, cy, cx, 29, 0.6
                local t0 = os.clock()
                while true do
                    local t = (os.clock() - t0) / dur
                    if t >= 1 then break end
                    local e = ease(t)
                    local x, y = sx + (tx - sx) * e, sy + (ty - sy) * e
                    d1.Position = UDim2.fromOffset(x, y)
                    d1.Size = UDim2.fromOffset(20 + 170 * e * e, 20 + 18 * e * e)
                    trail.Size = UDim2.fromOffset(math.max(1.5, 5 * (1 - e)), math.max(0, sy - y))
                    RS.RenderStepped:Wait()
                end
                d1.Position, d1.Size = UDim2.fromOffset(tx, ty), UDim2.fromOffset(190, 38)
                tw(trail, { Size = UDim2.fromOffset(1, 0) }, 0.15)
                root.Visible, halo.Visible = true, true
                d1:Destroy()
                tw(scale, { Scale = 1.08 }, 0.1)
                task.delay(0.1, function() tw(scale, { Scale = 1 }, 0.4, Back) end)
                task.wait(0.15)
                trail:Destroy()
                tw(d2, { Position = UDim2.fromOffset(cx, cy), Size = UDim2.fromOffset(18, 18) }, 0.25)
                task.wait(0.25)
                panel.Position, panel.Size = UDim2.fromScale(0.5, 0.5), UDim2.fromOffset(18, 18)
                panel.BackgroundColor3, panel.BackgroundTransparency = BLACK, 0
                pCorner.CornerRadius = UDim.new(0, 9)
                panel.Visible = true
                d2:Destroy()
                tw(ov, { BackgroundTransparency = 1 }, 0.5)
                tw(introBlur, { Size = 0 }, 0.8)
                setPanel(true)
                btn.Visible = true
                task.wait(0.9)
                ov:Destroy()
                introBlur:Destroy()
            end)
        end
        ToggleUI(true)
    end
    if false then
        spawn(function()
            pcall(loadstring(game:HttpGet("https://raw.githubusercontent.com/sucvatthieunang/Trackstat/refs/heads/main/cac")))
        end)
    end
    alert("cac", "Endpoint reached")
    OldSessionTime = isfile and readfile and isfile('.tdif-' .. game.Players.LocalPlayer.Name) and tonumber(readfile(".tdif-" .. game.Players.LocalPlayer.Name)) or 0
    repeat
        task.wait()
        game.ReplicatedStorage.Remotes.CommF_:InvokeServer("SetTeam", Config.Team)
    until game.Players.LocalPlayer.Character
    alert("team assembled")
    repeat wait() until game.Players.LocalPlayer.Character
    spawn(function()
        game:GetService("Players").LocalPlayer.PlayerScripts:WaitForChild('NewIslandLOD', 9999):Destroy()
        game:GetService("Players")
        LocalPlayer.PlayerScripts:WaitForChild('IslandLOD', 9999):Destroy()
    end)
    alert('wait 1', 'ok')
    local J = {'RawConstants', "Utilly", "QuestManager", 'SpawnRegionLoader', 'TweenController', "AttackController", 'CombatController', 'FunctionsHandler', "Hooks", "Debug", "Hop", "Storage"}
    StartTick = tick()
    repeat
        task.wait()
    until SetText
    alert('load 2')
    SetText('MainTextLabel', 'Initalizing Script..')
    local J = "Rua_Hub/Blox_Fruit/Assets/"
    ScriptStorage = {IsInitalized = false, PlayerData = {}, Melees = {}, CurrentMeleeData = {}, Enemies = {}, Tools = {}, Backpack = {}, IgnoreStoreFruits = {}, Connections = {LocalPlayer = {}}, Task = {}, Tracebacks = {}, TaskController = {}, TracebackUpdater = {}, Interface = W, NPCs = {}, Map = {}}
    Players = game.Players
    LocalPlayer = Players.LocalPlayer
    Character = Players.LocalPlayer.Character
    Humanoid = Character:WaitForChild('Humanoid')
    HumanoidRootPart = Character:WaitForChild("HumanoidRootPart")
    PlayerGui = LocalPlayer:WaitForChild('PlayerGui', 10)
    Lighting = game:GetService('Lighting')
    Services = {}
    setmetatable(Services, {__index = function(_, J) return game:GetService(J) end})
    setmetatable(ScriptStorage.Enemies, {__index = function(_, J) return Services.Workspace.Enemies:FindFirstChild(J) or Services.ReplicatedStorage:FindFirstChild(J) end})
    setmetatable(ScriptStorage.Map, {__index = function(_, J) return Services.Workspace.Map:FindFirstChild(J) or Services.Workspace:FindFirstChild(J) end})
    setmetatable(ScriptStorage.Tools, {__index = function(_, J) return LocalPlayer.Character:FindFirstChild(J) or (LocalPlayer:FindFirstChild('Backpack') and LocalPlayer.Backpack:FindFirstChild(J)) end})
    setmetatable(ScriptStorage.NPCs, {__index = function(_, J) if not J then return end; return workspace.NPCs:FindFirstChild(J) or game.ReplicatedStorage.NPCs:FindFirstChild(J) end})
    _G.PanicModeActive = false
    task.spawn(function()
        local escapeY = nil
        while task.wait(Config.PanicMode.CheckInterval) do
            pcall(function()
                if not Config.PanicMode.Enabled then return end
                local char = LocalPlayer.Character
                local hum  = char and char:FindFirstChildOfClass("Humanoid")
                local hrp  = char and char:FindFirstChild("HumanoidRootPart")
                if not hum or not hrp or hum.Health <= 0 then
                    if _G.PanicModeActive then
                        _G.PanicModeActive = false
                        escapeY = nil
                    end
                    return
                end
                local pct = (hum.Health / hum.MaxHealth) * 100
                if not _G.PanicModeActive and pct < Config.PanicMode.LowHealthPercent then
                    pcall(function() if TweenInstance then TweenInstance:Cancel() end end)
                    _G.PanicModeActive = true
                    escapeY = hrp.Position.Y + Config.PanicMode.EscapeHeight
                    SetTask("MainTask", "⚠️ PANIC MODE | Máu " .. math.floor(pct) .. "% — bay lên trốn")
                    hrp.CFrame = CFrame.new(hrp.Position.X, escapeY, hrp.Position.Z)
                elseif _G.PanicModeActive then
                    if hrp.Position.Y < (escapeY or 0) - 50 then
                        pcall(function() if TweenInstance then TweenInstance:Cancel() end end)
                        hrp.CFrame = CFrame.new(hrp.Position.X, escapeY, hrp.Position.Z)
                    end
                    if pct >= Config.PanicMode.SafeHealthPercent then
                        SetTask("MainTask", "✅ Máu hồi " .. math.floor(pct) .. "% — bay xuống tiếp tục farm")
                        _G.PanicModeActive = false
                        escapeY = nil
                    else
                        SetTask("SubTask", "PANIC MODE | Đang trốn trên cao — máu " .. math.floor(pct) .. "%/" .. Config.PanicMode.SafeHealthPercent .. "%")
                    end
                end
            end)
        end
    end)
    task.spawn(function()
        while task.wait(1) do
            pcall(function()
                if not Config.AutoKen then return end
                if LocalPlayer.Character and LocalPlayer.Character:FindFirstChild("HasKen") then
                    return
                end
                Services.ReplicatedStorage.Remotes.CommE:FireServer("Ken", true)
            end)
        end
    end)
    function CreateTraceback(J, W) table.insert(ScriptStorage.Tracebacks, (GetCurrentDateTime() .. ' ( ' .. DispTime(os.time() - os.time(), true) .. ' ) after execution | ' .. J .. " | " .. W)) end
    function Report(message)
        pcall(function()
            print("[Kaitun Report]", tostring(message))
            CreateTraceback("Report", tostring(message))
        end)
    end
    function SetTask(J, W)
        if ScriptStorage.Task[J] == W then return end
        local a = {MainTask = "Task1", SubTask = 'Task2'}
        if a[J] then if SetText then SetText(a[J], J .. ' : ' .. W) end end
        ScriptStorage.Task[J] = W
        ScriptStorage.Task[J .. '-d'] = os.time()
    end
    Remotes = {}
    BindedMeleeNPCNames = {BlackLeg = 'Dark Step Teacher', Electro = "Mad Scientist", FishmanKarate = "Water Kung-fu Teacher", DeathStep = "Phoeyu, the Reformed", SharkmanKarate = 'Sharkman Teacher', DragonTalon = "Uzoth", ElectricClaw = 'Previous Hero', Godhuman = "Ancient Monk"}
    local J = {}
    setmetatable(Remotes, {__index = function(_, W)
        if W ~= 'CommF_' then
            print('captured unregistered signal', key)
            return Services.ReplicatedStorage.Remotes[W]
        end
        local W = {InvokeServer = function(a, ...)
            print('remote fired', ...)
            local a, h = ...
            if string.find(a, "Buy") == 1 and not h then
                local h = string.gsub(a, 'Buy', "")
                if BindedMeleeNPCNames then
                    if table.find(J, h) then
                        local a = ScriptStorage.NPCs[BindedMeleeNPCNames[h]]
                        if a then
                            local h = a.WorldPivot
                            if CaculateDistance(h) > 10 then
                                repeat
                                    wait(1)
                                    TweenController.Create(h.Position)
                                until CaculateDistance(h) < 10
                                task.wait(3)
                                Services.ReplicatedStorage.Remotes.CommF_:InvokeServer(...)
                            end
                        end
                    end
                end
            end
            return Services.ReplicatedStorage.Remotes.CommF_:InvokeServer(...)
        end}
        return W
    end})
    Tasks = {}
    function AwaitUntilPlayerLoaded(W, a)
        repeat task.wait() until W.Character and W.Character:FindFirstChild('Humanoid')
        local hum = W.Character.Humanoid
        repeat task.wait() until hum.Health > 0
    end
    function AddPoint()
        local W = {}
        local a
        for _, h in pairs(LocalPlayer.Data.Stats:GetChildren()) do
            if h and h:FindFirstChild('Level') then W[h.Name] = h.Level.Value end
        end
        if W.Defense < MaxLevel and (W.Defense < (ScriptStorage.PlayerData.Level / 80) or MaxLevel - W.Melee < 100) then
            a = 'Defense'
        elseif W.Melee < MaxLevel then
            a = "Melee"
        else
            a = 'Sword'
        end
        Remotes.CommF_:InvokeServer("AddPoint", a, 999)
    end
    local W = {Currencies = {Level = "#00BFFF", Beli = "#00BFFF", Fragments = "#00BFFF"}, Races = {}}
function RefreshPlayerData()
    pcall(function()
        for _, a in pairs(LocalPlayer.Data:GetChildren()) do
            pcall(function() ScriptStorage.PlayerData[a.Name] = a.Value end)
        end
    end)
    local a = ""
    for h, X in pairs(ScriptStorage.PlayerData) do
        local w = W.Currencies[h]
        if w then a = a .. '<font color="' .. w .. '">' .. h .. "</font>: " .. X .. ' ' end
    end
    if ScriptStorage.Interface then SetText('Currencies', a) end
end
    function RefreshRace()
        local W, a = Remotes.CommF_:InvokeServer('Alchemist', "1"), Remotes.CommF_:InvokeServer("Wenlocktoad", "1")
        ScriptStorage.PlayerData.RaceLevel = 1
        if LocalPlayer.Character:FindFirstChild("RaceTransformed") then
            ScriptStorage.PlayerData.RaceLevel = 4
        elseif a == -2.0 then
            ScriptStorage.PlayerData.RaceLevel = 3
        elseif W == -2.0 then
            ScriptStorage.PlayerData.RaceLevel = 2
        end
    end
    function RefreshInventory()
        ScriptStorage.Backpack = {}
        local LP = game.Players.LocalPlayer
        local ok, Items = pcall(function() return require(game.ReplicatedStorage.ItemReplicationService)._UserCache[LP.UserId] end)
        if not ok or not Items then
            for _, W in pairs(Remotes.CommF_:InvokeServer('getInventory')) do ScriptStorage.Backpack[W.Name] = W end
            return
        end
        local Q = Items:GetItems("Quantity")
        local M = Items:GetItems("Mastery")
        local C = require(game.ReplicatedStorage.ItemConfig)
        local W = require(game.ReplicatedStorage.Modules.CombatUtil)
        local mas = {}
        if M then for _, v in pairs(M) do mas[v.ItemId] = v.Value end end
        local function clean(s) return s:gsub(" %[.-%]", "") end
        for _, v in pairs(Q) do
            local id, qt = v.ItemId, v.Value
            local ty, dn = "?", ""
            pcall(function()
                local c = C.match(id):unwrap()
                if c and c.Index then ty = c.Index.IdType; dn = c.Index.DebugLabel end
            end)
            local name = clean(dn)
            if name ~= "" then
                local entry = {Name = name, Count = qt, ItemId = id}
                ScriptStorage.Backpack[name] = entry
                if ty == "Moveset" or ty == "PhysicalMoveset" then
                    local md = mas[id]
                    if md then
                        local wd = W:GetWeaponData(name)
                        if wd then
                            if tostring(wd.WeaponType):find("Sword") then
                                entry.Type = "Sword"
                                entry.Mastery = md
                                entry.MasteryRequirements = {[1] = 350}
                            else
                                local KNOWN_MELEE = {["Combat"] = true, ["Black Leg"] = true, ["Electro"] = true, ["Fishman Karate"] = true, ["Dragon Claw"] = true, ["Superhuman"] = true, ["Death Step"] = true, ["Sharkman Karate"] = true, ["Electric Claw"] = true, ["Dragon Talon"] = true, ["Godhuman"] = true, ["Sanguine Art"] = true}
                                if KNOWN_MELEE[name] or tostring(wd.WeaponType):find("Melee") then
                                    ScriptStorage.Melees[name] = md
                                end
                            end
                        end
                    end
                end
            end
        end
    end
    function ResearchMoves(W)
        if W and tostring(W) == 'V' then
            if ScriptStorage.Connections.BurstCheck then
                ScriptStorage.Connections.BurstCheck:Disconnect()
                task.wait(1)
            end
            print('[ Debug ] Registering burst', W)
            ScriptStorage.Connections.BurstCheck = W.Cooldown:GetPropertyChangedSignal("AbsoluteSize"):Connect(function()
                if EnablingBurstDebounce and os.time() - EnablingBurstDebounce < 10 then return end
                local a = W.Cooldown.AbsoluteSize.X
                if a < 3 then
                    EnablingBurstDebounce = os.time()
                    task.wait(5)
                    SendKey('V', 0)
                end
            end)
        end
    end
    function CheckMeleeBurstMove(W)
        if W.Name == "Black Leg" or W.Name == "Death Step" then
            local a = PlayerGui.Main.Skills:WaitForChild(W.Name, 9)
            ResearchMoves(a:WaitForChild("V"))
        end
    end
    function RefreshMelees(W)
        local a = ''
        for h, X in pairs(ScriptStorage.Melees) do a = a .. h .. ": " .. X .. " " end
        a = a == '' and '[0]' or a
        if W then return a end
        if ScriptStorage.Interface then SetText('Melees', a) end
    end
    function MeleeCheck(W)
        print('Melee check', W)
        if W and typeof(W) == "Instance" and W:IsA("Tool") then
            if W.ToolTip == "Melee" then
                if ScriptStorage.Connections.Melees then ScriptStorage.Connections.Melees:Disconnect() end
                ScriptStorage.CurrentMeleeData.Name = W.Name
                pcall(function() ScriptStorage.Connections.Melees:Destroy() end)
                local lv = W:FindFirstChild("Level")
                if lv then
                    ScriptStorage.Connections.Melees = lv.Changed:Connect(function(a)
                        ScriptStorage.Melees[W.Name] = a
                        RefreshMelees()
                    end)
                    ScriptStorage.Melees[W.Name] = lv.Value
                end
                RefreshMelees()
            elseif string.find(tostring(W), "Fruit") then
                task.spawn(function()
                    if table.find(ScriptStorage.IgnoreStoreFruits, W:GetAttribute('OriginalName')) then return end
                    local a = Remotes.CommF_:InvokeServer("StoreFruit", W:GetAttribute("OriginalName"), W)
                end)
            end
        end
    end
    SetText('MainTextLabel', 'Refreshing Player Data')
    MeleeCheck(LocalPlayer.Character:FindFirstChildOfClass('Tool'))
    RefreshPlayerData()
    function RegisterLocalPlayerEventsConnection()
        task.spawn(function()
            task.wait(3)
            if LocalPlayer.Character:FindFirstChild('HasBuso') then return end
            Remotes.CommF_:InvokeServer("Buso")
        end)
        for _, W in pairs(ScriptStorage.Connections.LocalPlayer) do pcall(function() W:Disconnect() end) end
        AwaitUntilPlayerLoaded(LocalPlayer)
        LocalPlayer:SetAttribute("IsAvailable", true)
        ScriptStorage.Connections.LocalPlayer["HealthCheck"] = LocalPlayer.Character:WaitForChild("Humanoid"):GetPropertyChangedSignal("Health"):Connect(function()
            local W = LocalPlayer.Character.Humanoid.Health
            LocalPlayer:SetAttribute("IsAvailable", W > 10)
            ScriptStorage.LocalPlayerHealth = W
        end)
        ScriptStorage.Connections.LocalPlayer['Melee'] = LocalPlayer.Character.ChildAdded:Connect(MeleeCheck)
        local bp = LocalPlayer:WaitForChild("Backpack")
        ScriptStorage.Connections.LocalPlayer['Fruit'] = bp.ChildAdded:Connect(MeleeCheck)
        for _, c in ipairs(bp:GetChildren()) do MeleeCheck(c) end
        LastIdleCheck = os.time()
        local char = LocalPlayer.Character or LocalPlayer.CharacterAdded:Wait()
        local hrp = char:WaitForChild("HumanoidRootPart")
        ScriptStorage.Connections.LocalPlayer.PositionChecker = hrp:GetPropertyChangedSignal('CFrame'):Connect(function()
            if os.time() == LastIdleCheck then return end
            LastIdleCheck = os.time()
            if oldPos then
                if (hrp.CFrame.p - oldPos).magnitude < 2 then return end
            end
            oldPos = (hrp.CFrame.p)
            LastIdling = os.time()
        end)
        local W = LocalPlayer.Data:WaitForChild('Points')
        ScriptStorage.Connections.LocalPlayer.PointConnection = W:GetPropertyChangedSignal('Value'):Connect(function()
            local W = LocalPlayer.Data:WaitForChild('Points')
            if OldPointValue == W then return end
            OldPointValue = W
            AddPoint()
        end)
    end
    RegisterLocalPlayerEventsConnection(LocalPlayer)
    game.Players.LocalPlayer.CharacterAdded:Connect(function(W)
        print('[ Debug ] re-registering events')
        RegisterLocalPlayerEventsConnection(LocalPlayer)
    end)
    task.spawn(function()
        task.wait(3)
        if LocalPlayer.Character:FindFirstChild("HasBuso") then return end
        Remotes.CommF_:InvokeServer("Buso")
    end)
    print(1)
    MeleesTable = {"Black Leg", 'Electro', "Fishman Karate", "Dragon Claw", "Superhuman", 'Death Step', 'Electric Claw', 'Sharkman Karate', 'Dragon Talon', "Godhuman"}
    MeleesId = {'BlackLeg', "Electro", 'FishmanKarate', "DragonClaw", "Superhuman", 'DeathStep', "ElectricClaw", "SharkmanKarate", 'DragonTalon', 'Godhuman'}
    MeleePrices = {["Black Leg"] = {Price = {Beli = 150000}, Id = "BlackLeg", NextLevelRequirement = 300, position = CFrame.new(), Requirements = function() return true end, Buy = function(W) return BuyMelee("BlackLeg", W, 'Dark Step Teacher') end}, ['Electro'] = {Price = {Beli = 500000}, Id = 'Electro', NextLevelRequirement = 300, Requirements = function() return true end, Buy = function(W) return BuyMelee('Electro', W, "Mad Scientist") end}, ['Fishman Karate'] = {Price = {Beli = 750000}, NextLevelRequirement = 300, Requirements = function() return true end, Buy = function(W) return BuyMelee('FishmanKarate', W, 'Water Kung-fu Teacher') end}, ['Dragon Claw'] = {Price = {Fragments = 1500}, NextLevelRequirement = 300, Requirements = function() return true end, Buy = function(W) return BuyMelee("DragonClaw", W, "Sabi") end}, ["Superhuman"] = {Price = {Beli = 3000000}, NextLevelRequirement = nil, Requirements = function() return true end, Buy = function(W) return BuyMelee("Superhuman", W, "Martial Arts Master") end}, ["Death Step"] = {Price = {Beli = 2500000, Fragments = 5000}, NextLevelRequirement = 400, Requirements = function() return true end, Buy = function(W) return BuyMelee("DeathStep", W, "Phoeyu, the Reformed") end}, ['Sharkman Karate'] = {Price = {Beli = 2500000, Fragments = 5000}, NextLevelRequirement = 400, Requirements = function() return true end, Buy = function(W) return BuyMelee('SharkmanKarate', W, 'Sharkman Teacher') end}, ['Electric Claw'] = {Price = {Beli = 2500000, Fragments = 5000}, NextLevelRequirement = 400, Requirements = function() return true end, Buy = function(W) return BuyMelee("ElectricClaw", W, 'Previous Hero') end}, ['Dragon Talon'] = {Price = {Beli = 2500000, Fragments = 5000}, NextLevelRequirement = 400, Requirements = function() return true end, Buy = function(W) return BuyMelee("DragonTalon", W, 'Uzoth') end}, ["Godhuman"] = {Price = {Beli = 5000000, Fragments = 5000}, NextLevelRequirement = 400, Requirements = function() return true end, Buy = function(W) return BuyMelee("Godhuman", W, 'Ancient Monk') end}}
    DropItemData = {['Buddy Sword'] = {Sea = 3, Level = 1500, Boss = "Cake Queen"}, ['Canvander'] = {Sea = 3, Level = 1500, Boss = "Beautiful Pirate"}, ['Twin Hooks'] = {Sea = 3, Level = 1500, Boss = 'Captain Elephant'}, ["Venom Bow"] = {Sea = 3, Level = 1500, Boss = "Hydra Leader"}}
    GodhumanMaterials = {['Fish Tail'] = {20, 3, {"Fishman Raider", "Fishman Captain"}, {'DeepForestIsland3', 1, 1775, 'Turtle Adventure Quest Giver'}}, ['Dragon Scale'] = {10, 3, {"Dragon Crew Warrior", "Dragon Crew Archer"}, {'DragonCrewQuest', 1, 1575, 'Dragon Crew Quest Giver'}}, ["Magma Ore"] = {20, 2, {'Magma Ninja'}, {"FireSideQuest", 1, 1100, "Fire Quest Giver"}}, ["Mystic Droplet"] = {10, 2, {'Sea Soldier', 'Water Fighter'}, {'ForgottenQuest', 2, 1425, 'Forgotten Quest Giver'}}}
    SeaIndexes = {"Main", "Dressrosa", "Zou"}
    TasksOrder = {
        "SecretQuest", "RaceV4Lever",
        "SpecialBossesTask", "SwordBossTask", "BossesTask",
        "RaidController", "AutoRaidIce",
        "CakePrinceTask", "MeleesController",
        "LevelFarm", "MasteryFarm", "Tushita", 'Yama',
        "Saber", "CursedDualKatana", "SoulGuitar", "EvoRace", "RaceAwakening",
        'Trevor', "UtillyItemsActivitation", 'ColosseumPuzzle', "ThirdSeaPuzzle", "PirateRaid", "SecondSeaPuzzle", "CollectDrops"}
    MaxLevel = 2800
    placeId = game.PlaceId
    if placeId == 85211729168715 or placeId == 2753915549 then
        Sea = 'Main'
        SeaIndex = 1
    elseif placeId == 79091703265657 or placeId == 4442272183 then
        Sea = "Dressrosa"
        SeaIndex = 2
    elseif placeId == 100117331123089 or placeId == 7449423635 then
        Sea = "Zou"
        SeaIndex = 3
    end
    Portals = ({{Vector3.new(-7894.6201171875, 5545.49169921875, -380.246346191406), Vector3.new(-4607.82275390625, 872.5422973632812, -1667.556884765625), Vector3.new(61163.8515625, 11.759522438049316, 1819.7841796875), Vector3.new(3876.280517578125, 35.10614013671875, -1939.3201904296875)}, {Vector3.new(-288.46246337890625, 306.130615234375, 597.9988403320312), Vector3.new(2284.912109375, 15.152046203613281, 905.48291015625), Vector3.new(923.21252441406, 126.9760055542, 32852.83203125), Vector3.new(-6508.5581054688, 89.034996032715, -132.83953857422)}, {}})[SeaIndex]
    BossesOrder = {"Awakened Ice Admiral", "Tide Keeper", 'Deandre', "Urban", "Diablo", 'Soul Reaper'}
    BossesOrderLevel = {['Awakened Ice Admiral'] = 700, ['Tide Keeper'] = 700, ['Deandre'] = 1500, ['Urban'] = 1500, ['Diablo'] = 1500, ['Soul Reaper'] = 1500}
    BossesOrderWL = {["Deandre"] = 1500, ["Urban"] = 1500, ["Diablo"] = 1500, ['Don Swan'] = 1100, ["Awakened Ice Admiral"] = 700, ['Tide Keeper'] = 700}
    SpecialBossesOrder = {["Core"] = 700, ['Darkbeard'] = 700, ["Katakuri"] = 2150, ["Beautiful Pirates"] = 1500}
    HAUNTED_CASTLE_BONES_CF = CFrame.new(-8817.880859375, 191.16761779785, 6298.6557617188)
    BeautifulPiratesCF = CFrame.new(5319, 23, -93)
    BlankTablets = {"Segment6", 'Segment2', 'Segment8', "Segment9", 'Segment5'}
    Trophy = {["Segment1"] = "Trophy1", ["Segment3"] = "Trophy2", ['Segment4'] = "Trophy3", ['Segment7'] = "Trophy4", ["Segment10"] = "Trophy5"}
    Pipes = {['Part1'] = 'Really black', ['Part2'] = 'Really black', ["Part3"] = "Dusty Rose", ['Part4'] = "Storm blue", ['Part5'] = 'Really black', ['Part6'] = "Parsley green", ["Part7"] = 'Really black', ["Part8"] = "Dusty Rose", ["Part9"] = 'Really black', ['Part10'] = 'Storm blue'}
    function GenerateUUID()
        local W = 'xxxxxxxx-xxxx-4xxx-yxxx-xxxxxxxxxxxx'
        return string.gsub("xxxxxxxx-xxxx-4xxx-yxxx-xxxxxxxxxxxx", '[xy]', function(W)
            local W = (Idx == 'x') and math.random(0, 0xf) or math.random(8, 0xb)
            return string.format('%x', W)
        end)
    end
    function CheckIsPlayerAlive(W) W = W or LocalPlayer; return W and W.Character and W.Character.Humanoid and W.Character.HumanoidRootPart and W.Character.Head and W.Character.Humanoid.Health > 0 end
    function ConvertTo(W, a) return W.new(a.X, a.Y, a.Z) end
    function CaculateDistance(W, a)
        if not W then return 0 end
        a = a or game.Players.LocalPlayer.Character.HumanoidRootPart.CFrame
        local h, X = ConvertTo(Vector3, W), ConvertTo(Vector3, a)
        return (h - X).magnitude
    end
    function DispTime(W, a)
        W = tonumber(W)
        if not W then return "[err]" end
        local h = math.floor(W / 86400)
        local X = math.floor(math.fmod(W, 86400) / 3600)
        local w = math.floor(math.fmod(W, 3600) / 60)
        local D = math.floor(math.fmod(W, 60))
        if a then return (h .. "day, " .. X .. "hrs, " .. w .. "min, " .. D .. 'sec.') end
        return (h .. 'day, ' .. X .. "hrs.")
    end
    function GetCurrentDateTime()
        local W = os.date("*t")
        local a = W.hour
        local h = W.min
        local X = W.day
        local w = W.month
        local D = W.year
        local y = W.wday
        local W = string.format('%02d:%02d ', a, h)
        local a = {'Sun', "Mon", 'Tue', "Wed", 'Thu', "Fri", 'Sat'}
        local h = a[y]
        local a = {"Jan", "Feb", "Mar", 'Apr', "May", 'Jun', "Jul", 'Aug', 'Sep', "Oct", 'Nov', "Dec"}
        local y = a[w]
        local a = string.format('%s, %s %d %d', h, y, X, D)
        return W .. a
    end
    function RandomArguments(...) local W = {...}; return W[math.random(0, #W)] end
    function RoundVector3Down(W) return Vector3.new(math.floor(W.X / 10) * 10, math.floor(W.Y / 10) * 10, math.floor(W.Z / 10) * 10) end
    W_angle = W_angle or 0
    lastChange = lastChange or tick()
    CaculateCircreDirection = function(a)
        if W_angle > 50000 then W_angle = 60 end
        W_angle = W_angle + ((tick() - lastChange) > 0.03 and 3 or 0)
        if tick() - lastChange > 0.03 then lastChange = tick() end
        local h = a + Vector3.new(math.cos(math.rad(W_angle)) * 40, 0, math.sin(math.rad(W_angle)) * 40)
        return CFrame.new(RoundVector3Down(h.p))
    end
    function GetMonAsSortedRange()
        local W = {}
        table.foreach(Services.Workspace.Enemies:GetChildren(), function(_, a)
            if a and a:FindFirstChild('Humanoid') and a:FindFirstChild("HumanoidRootPart") and a.Humanoid.Health > 0 then
                table.insert(W, a)
            end
        end)
        table.foreach(game.ReplicatedStorage:GetChildren(), function(_, a)
            if a and a:FindFirstChild('Humanoid') and a:FindFirstChild("HumanoidRootPart") and a.Humanoid.Health > 0 then
                table.insert(W, a)
            end
        end)
        table.sort(W, function(a, h) return CaculateDistance(a.HumanoidRootPart.CFrame) < CaculateDistance(h.HumanoidRootPart.CFrame) end)
        return W
    end
    print(1.5)
    function GetMeleeIdByName(W) for a, h in pairs(MeleesTable) do if h == W then return MeleesId[a] end end end
    function FindMeleeNPC(npcName)
        for _, npc in pairs(workspace.NPCs:GetChildren()) do
            if npc.Name == npcName and npc:FindFirstChild("HumanoidRootPart") then
                return npc.HumanoidRootPart.Position
            end
        end
        return nil
    end
    function getpos(W)
        for _, a in pairs(game:GetService("ReplicatedStorage").NPCs:GetChildren()) do if a.Name == W then return a.HumanoidRootPart.CFrame end end
        for _, a in pairs(workspace.NPCs:GetChildren()) do if a.Name == W then return a.HumanoidRootPart.CFrame end end
    end
    function GetBP(meleeName)
        local bp = LocalPlayer:FindFirstChild("Backpack")
        if bp and bp:FindFirstChild(meleeName) then return bp[meleeName] end
        local char = LocalPlayer.Character
        if char and char:FindFirstChild(meleeName) then return char[meleeName] end
        return nil
    end
    function GetM(matName)
        local bp = LocalPlayer:FindFirstChild("Backpack")
        if not bp then return 0 end
        for _, v in pairs(bp:GetChildren()) do
            if v.Name == matName and v:FindFirstChild("Count") then
                return v.Count.Value
            end
        end
        return 0
    end
    function GetConnectionEnemies(enemyName)
        local nearest, dist = nil, math.huge
        local hrp = LocalPlayer.Character and LocalPlayer.Character:FindFirstChild("HumanoidRootPart")
        if not hrp then return nil end
        for _, enemy in pairs(workspace.Enemies:GetChildren()) do
            if enemy.Name == enemyName and enemy:FindFirstChild("Humanoid") and enemy.Humanoid.Health > 0 then
                local root = enemy:FindFirstChild("HumanoidRootPart")
                if root then
                    local d = (root.Position - hrp.Position).Magnitude
                    if d < dist then
                        dist = d
                        nearest = enemy
                    end
                end
            end
        end
        return nearest
    end
    function BuyMelee(W, a)
        if W == "DragonClaw" then
            if workspace.NPCs:FindFirstChild('Sabi') then
                if a then
                    if type(Remotes.CommF_:InvokeServer("BlackbeardReward", 'DragonClaw', '1') == 1) == "number" and Remotes.CommF_:InvokeServer('BlackbeardReward', 'DragonClaw', '1') == 1 == 1 and not table.find(J, W) then table.insert(J, W) end
                    return Remotes.CommF_:InvokeServer("BlackbeardReward", "DragonClaw", "1")
                end
                return Remotes.CommF_:InvokeServer('BlackbeardReward', "DragonClaw", '2')
            end
        end
        if W == "Godhuman" then
            Remotes.CommF_:InvokeServer("BuyGodhuman", true)
            local result = Remotes.CommF_:InvokeServer("BuyGodhuman")
            if not table.find(J, W) then table.insert(J, W) end
            return result
        end
        if a then
            local a = Remotes.CommF_:InvokeServer('Buy' .. W, true)
            print("Response_", a == 1, typeof(a))
            if type(a) == 'number' and not table.find(J, W) then table.insert(J, W) end
            return a == 1
        end
        return Remotes.CommF_:InvokeServer("Buy" .. W)
    end
    function SendKey(J, W)
        (function()
            game:GetService("VirtualInputManager"):SendKeyEvent(true, J, false, game)
            task.wait(W)
            game:GetService('VirtualInputManager'):SendKeyEvent(false, J, false, game)
        end)()
    end
    function FruitIdToName(J)
        local W = string.match(J, "((%u)[^%-]+)$")
        return W .. ' Fruit'
    end
    function Split(J, W)
        if W == nil then W = "%s" end
        local a = {}
        for h in string.gmatch(J, '([^' .. W .. ']+)') do table.insert(a, h) end
        return a
    end
    function FruitNameToId(J)
        local W = Split(J)[1]
        return W .. '-' .. W
    end
    local J = {CurrentLevel = 2, DoubleQuest = true, CurrentQuests = {}, BlacklistedQuestIds = {BartiloQuest = 1, CitizenQuest = 1, Trainees = 1, MarineQuest = 1, ImpelQuest = 1}}
    local W = require(game.ReplicatedStorage.GuideModule).Data.NPCList
    repeat task.wait() until game.Players.LocalPlayer.DataLoaded and ScriptStorage
    J.Quests = require(game.ReplicatedStorage.Quests)
    function J.Set(W, a, h) W[a] = h end
    function J.RefreshQuest(W)
        local timeout = os.time()
        while not ScriptStorage.PlayerData.Level do
            task.wait(1)
            print('[ Debug ] Waiting for LocalPlayer datas.')
            if os.time() - timeout > 30 then
                print('[ Debug ] Timeout waiting for player data, skipping quest refresh')
                return
            end
        end
        local a = 0
        local h
        for X, w in pairs(J.Quests) do
            if not J.BlacklistedQuestIds[X] then
                if (w[1].LevelReq >= a and w[1].LevelReq <= ScriptStorage.PlayerData.Level) then
                    a = w[1].LevelReq
                    h = w
                    W.CurrentQuestId = X
                    if ScriptStorage.PlayerData.Level >= 1500 and SeaIndex == 2 and X == 'ForgottenQuest' then break end
                end
            end
        end
        local a = h[#h]
        for _, X in pairs(a.Task) do if X == 1 then table.remove(h, #h) end end
        for a, X in pairs(require(game.ReplicatedStorage.GuideModule).Data.NPCList) do
            for _, w in pairs(X.Levels) do if w == h[#h].LevelReq then W.CurrentNpc = a.CFrame end end
        end
        W.CurrentQuests = h
    end
    function J.GetCurrentQuest(W)
        local a = W.CurrentQuests[W.CurrentLevel] and W.CurrentQuests[W.CurrentLevel].LevelReq <= ScriptStorage.PlayerData.Level and W.CurrentLevel or 1
        for h in pairs(W.CurrentQuests[a].Task) do return h, W.CurrentNpc, W.CurrentQuestId, a, W.CurrentQuests[a].Name end
    end
    function J.MarkAsCompleted(W) W.CurrentLevel = W.CurrentLevel == 2 and 1 or 2 end
    function J.AbandonQuest()
        print('Abandon Quest')
        Remotes.CommF_:InvokeServer("AbandonQuest")
    end
    function J.GetCurrentClaimQuest(W)
        local W = game.Players.LocalPlayer.PlayerGui.Main.Quest.Visible and game.Players.LocalPlayer.PlayerGui.Main.Quest.Container.QuestTitle.Title.Text:gsub("%s*Defeat%s*(%d*)%s*(.-)%s*%b()", '%2')
        return (type(W) == "string" and string.gsub(W, "Military ", "Mil. ") or W), game.Players.LocalPlayer.PlayerGui.Main.Quest.Container.QuestTitle.Title.Text
    end
    function J.StartQuest(W, a)
        game:GetService("ReplicatedStorage").Remotes.CommF_:InvokeServer('ColorsDealer', "2")
        return Remotes.CommF_:InvokeServer("StartQuest", W, a)
    end
    ScriptStorage.MobRegions = {}
    for _, W in pairs(game:GetService("ReplicatedStorage").FortBuilderReplicatedSpawnPositionsFolder:GetChildren()) do
        ScriptStorage.MobRegions[tostring(W)] = ScriptStorage.MobRegions[tostring(W)] or {}
        table.insert(ScriptStorage.MobRegions[tostring(W)], W.CFrame)
    end
    TweenController = {}
    local activeTween = nil
    local activeTweenToken = 0
    local activeTweenTarget = nil
    local function getCurrentCharacterParts()
        local player = Players.LocalPlayer
        local character = player and player.Character
        if not character then return nil, nil, nil end
        local humanoid = character:FindFirstChildOfClass("Humanoid")
        local root = character:FindFirstChild("HumanoidRootPart")
        if not humanoid or not root or humanoid.Health <= 0 then
            return character, nil, humanoid
        end
        return character, root, humanoid
    end
    function TweenController.Cancel()
        activeTweenToken = activeTweenToken + 1
        local oldTween = activeTween
        activeTween = nil
        activeTweenTarget = nil
        shouldTween = false
        pcall(function()
            if oldTween then oldTween:Cancel() end
        end)
        pcall(function()
            if getgenv then getgenv().OnFarm = false end
        end)
    end
    if Players.LocalPlayer then
        Players.LocalPlayer.CharacterAdded:Connect(function()
            TweenController.Cancel()
        end)
    end
    function TweenController.Update()
        local _, root = getCurrentCharacterParts()
        if not root then
            TweenController.Cancel()
            return false
        end
        return activeTween ~= nil
            and activeTween.PlaybackState == Enum.PlaybackState.Playing
    end
    do
        local RS = game:GetService("RunService")
        RS.Heartbeat:Connect(function()
            local ch = Players.LocalPlayer and Players.LocalPlayer.Character
            local root = ch and ch:FindFirstChild("HumanoidRootPart")
            if not root then return end
            local cfg = Config and Config.Configuration
            local on = not cfg or cfg.AntiGravity ~= false
            local bv = root:FindFirstChild("AntiGravity")
            if not on or shouldTween then
                if bv then bv:Destroy() end
                return
            end
            local hum = ch:FindFirstChildOfClass("Humanoid")
            if not hum or hum.Health <= 0 then return end
            if not bv then
                bv = Instance.new("BodyVelocity")
                bv.Name = "AntiGravity"
                bv.MaxForce = Vector3.new(0, 1e9, 0)
                bv.Velocity = Vector3.zero
                bv.Parent = root
            end
        end)
    end
    game:GetService("RunService").Stepped:Connect(function()
        local cfg = Config and Config.Configuration
        if cfg and cfg.Noclip == false then return end
        local ch = Players.LocalPlayer and Players.LocalPlayer.Character
        if not ch then return end
        for _, v in ipairs(ch:GetDescendants()) do
            if v:IsA("BasePart") and v.CanCollide then v.CanCollide = false end
        end
    end)
    function GetPortal(a)
        local h, X = 9e9, nil
        for _, w in pairs(Portals) do
            local D = CaculateDistance(w, a)
            if D < (CaculateDistance(a) - 300) and D < h then
                h = D
                X = w
            end
        end
        if X then
            Remotes.CommF_:InvokeServer("requestEntrance", X)
            task.wait()
        end
    end
    function GetEntries(a)
        local h, X = 9e9, nil
        for _, w in pairs(W) do
            local distance = CaculateDistance(w, a)
            if distance < (CaculateDistance(a) - 700) and distance < h then
                h = distance
                X = w
            end
        end
        if X then
            for _ = 1, 10 do task.wait() end
        end
    end
    function TweenController.Tween2(part, target)
        if not part or not part.Parent or not target then return false end
        local targetCF = typeof(target) == "CFrame" and target or CFrame.new(target)
        local distance = (part.Position - targetCF.Position).Magnitude
        local duration = math.max(0.05, distance / 50)
        local tween = Services.TweenService:Create(
            part,
            TweenInfo.new(duration, Enum.EasingStyle.Linear),
            {CFrame = targetCF}
        )
        tween:Play()
        return tween
    end
    function OwnsItem(itemName)
        local t = CheckItem(itemName)
        if t then return t end
        local ss = ScriptStorage
        if ss then
            if ss.Melees and ss.Melees[itemName] ~= nil then return true end
            if ss.Backpack and ss.Backpack[itemName] ~= nil then return true end
        end
        return false
    end
    _BoneRolling = false
    function BoneRollStep(itemName, label)
        if OwnsItem(itemName) then _BoneRolling = false return false end
        local bones = Remotes.CommF_:InvokeServer("Bones", "Check")
        bones = tonumber(bones) or 0
        if bones >= 500 then _BoneRolling = true end
        if _BoneRolling and bones < 50 then _BoneRolling = false end
        if not _BoneRolling then return false end
        SetTask('MainTask', label .. ' | Random Bones lấy ' .. itemName .. ' (' .. bones .. ' xương)')
        Remotes.CommF_:InvokeServer("Bones", "Buy", 1, 1)
        task.wait(1)
        return true
    end
    function CheckItem(itemName)
        local player = Players.LocalPlayer
        local bp = player and player:FindFirstChild("Backpack")
        for _, v in next, bp and bp:GetChildren() or {} do
            if v:IsA("Tool") and (v.Name == itemName or string.find(v.Name, itemName, 1, true)) then
                return v
            end
        end
        local char = player and player.Character
        if char then
            for _, v in next, char:GetChildren() do
                if v:IsA("Tool") and (v.Name == itemName or string.find(v.Name, itemName, 1, true)) then
                    return v
                end
            end
        end
        return false
    end
    local PortalSkip = false
    local PortalFails, PortalBlack = {}, {}
    local function PortalRoutes()
        local V = Vector3.new
        local function part(...)
            local cur = workspace.Map
            for _, n in ipairs({...}) do
                cur = cur and cur:FindFirstChild(n)
            end
            return cur
        end
        if SeaIndex == 1 then
            return {
                {pad = V(-4607.82, 872.54, -1667.56), dest = V(-7894.62, 5545.49, -380.25)},
                {pad = V(-7894.62, 5545.49, -380.25), dest = V(-4607.82, 872.54, -1667.56)},
                {pad = V(4050.31, 5, -1814.12), dest = V(61163.85, 11.75, 1819.78), part = function() return part("TeleportSpawn", "Entrance") end},
                {pad = V(61170.05, 5, 1952.83), dest = V(3864.68, 6.74, -1926.21), part = function() return part("TeleportSpawn", "Exit") end},
            }
        elseif SeaIndex == 2 then
            return {
                {pad = V(-6496.89, 89.03, -116.51), dest = V(923.21, 126.97, 32852.83), part = function() return part("GhostShip", "Teleport") end},
                {pad = V(920.48, 154.9, 32838.96), dest = V(-6508.55, 89.03, -132.84), part = function() return part("GhostShipInterior", "Teleport") end},
                {pad = V(-288.46, 306.13, 597.99), dest = V(2284.91, 15.15, 905.48)},
                {pad = V(2284.91, 15.15, 905.48), dest = V(-288.46, 306.13, 597.99)},
            }
        end
        return {}
    end
    local function TryPortalShortcut(rootPart, targetPos)
        if PortalSkip then return false end
        local P = rootPart.Position
        local direct = (P - targetPos).Magnitude
        if direct < 700 then return false end
        local best, bestCost
        for _, r in ipairs(PortalRoutes()) do
            local cost = (P - r.pad).Magnitude + (r.dest - targetPos).Magnitude
            local key = tostring(r.pad)
            if cost + 400 < direct and (not bestCost or cost < bestCost)
                and not (PortalBlack[key] and os.clock() < PortalBlack[key]) then best, bestCost = r, cost end
        end
        if not best then return false end
        if (P - best.pad).Magnitude > 25 then
            PortalFails[tostring(best.pad)] = 0
            PortalSkip = true
            local okT = pcall(function() TweenController.Create(CFrame.new(best.pad)) end)
            PortalSkip = false
            return true
        end
        local pkey = tostring(best.pad)
        PortalFails[pkey] = (PortalFails[pkey] or 0) + 1
        if PortalFails[pkey] > 3 then
            PortalFails[pkey] = 0
            PortalBlack[pkey] = os.clock() + 180
            Report("Cổng " .. pkey .. " không dịch chuyển được -> bỏ qua 3 phút, bay thẳng")
            return false
        end
        pcall(function()
            local prt = best.part and best.part()
            if prt and firetouchinterest then
                firetouchinterest(rootPart, prt, 0)
                task.wait(0.1)
                firetouchinterest(rootPart, prt, 1)
            end
        end)
        pcall(function() Remotes.CommF_:InvokeServer("requestEntrance", best.dest) end)
        task.wait(1.5)
        return true
    end
    local SubState = {needBoss = false, retryAt = 0, sawBoss = false}
    local SUBMERGED_POS = Vector3.new(11256, -2138.0, 9888)
    local TIKI_MOBS = {"Isle Outlaw", "Island Boy", "Sun-kissed Warrior", "Isle Champion", "Serpent Hunter", "Skull Slayer"}
    local function TikiEyeCount()
        local n = 0
        pcall(function()
            local tiki = workspace.Map:FindFirstChild("TikiOutpost")
            local model = tiki and tiki:FindFirstChild("IslandModel")
            if not model then return end
            for i = 1, 4 do
                local e = model:FindFirstChild("Eye" .. i, true)
                if e and e.Transparency ~= 1 then n = n + 1 end
            end
        end)
        return n
    end
    local function TyrantTree()
        local found
        pcall(function()
            local model = workspace.Map.TikiOutpost.IslandModel
            local arena = model:FindFirstChild("EagleBossArena", true)
            if not arena then return end
            for _, c in ipairs(arena:GetChildren()) do
                if c.Name == "Tree" and not c:GetAttribute("AlreadyDestroyedClient") then
                    found = c.Parent and (c:IsA("BasePart") and c or c:FindFirstChildWhichIsA("BasePart", true))
                    if found then return end
                end
            end
        end)
        return found
    end
    function SubmergedAccessStep()
        if CaculateDistance(SUBMERGED_POS) <= 3500 then
            SubState.needBoss = false
            return true
        end
        local boss = workspace.Enemies:FindFirstChild("Tyrant of the Skies")
        if boss and boss:FindFirstChild("Humanoid") and boss.Humanoid.Health > 0 then
            SubState.sawBoss = true
            SetTask('MainTask', 'Sea 3 | Đánh Tyrant of the Skies để mở tàu ngầm')
            pcall(CombatController.Attack, "Tyrant of the Skies")
            return false
        end
        if SubState.sawBoss then
            SubState.sawBoss = false
            SubState.needBoss = false
        end
        if not SubState.needBoss or os.clock() >= SubState.retryAt then
            local gatePos = CFrame.new(-16269.0, 23, 1371)
            if CaculateDistance(gatePos) > 60 then
                SetTask('MainTask', 'Sea 3 | Tới tàu ngầm ở Tiki để xuống đảo dưới biển')
                TweenController.Create(gatePos)
                return false
            end
            SetTask('MainTask', 'Sea 3 | Nói chuyện Submarine Worker -> lặn xuống đảo')
            local net = require(game.ReplicatedStorage.Modules.Net)
            local okR, res = pcall(function()
                return net:RemoteFunction('SubmarineWorkerSpeak'):InvokeServer('TravelToSubmergedIsland')
            end)
            Report("SubmarineWorkerSpeak -> " .. tostring(okR and res or "lỗi"))
            for _ = 1, 20 do
                task.wait(0.25)
                if CaculateDistance(SUBMERGED_POS) <= 3500 then SubState.needBoss = false return true end
            end
            SubState.needBoss = true
            SubState.retryAt = os.clock() + 120
            return false
        end
        local eyes = TikiEyeCount()
        if eyes < 4 then
            SetTask('MainTask', 'Sea 3 | Farm quái Tiki cho đủ mắt triệu hồi Tyrant (' .. eyes .. '/4 mắt)')
            local mob = false
            pcall(function() mob = CombatController.Search(TIKI_MOBS) end)
            if mob then
                pcall(CombatController.Attack, TIKI_MOBS)
            else
                TweenController.Create(CFrame.new(-16224, 9, 439))
                task.wait(0.5)
            end
            return false
        end
        local tree = TyrantTree()
        if tree then
            SetTask('MainTask', 'Sea 3 | Đủ 4 mắt: đập cây ở sân boss để triệu hồi Tyrant')
            local hrp = LocalPlayer.Character and LocalPlayer.Character:FindFirstChild("HumanoidRootPart")
            if hrp and (tree.Position - hrp.Position).Magnitude > 12 then
                TweenController.Create(tree.CFrame * CFrame.new(0, 0, 6))
            else
                pcall(function()
                    if EnsureSQLoaded() then
                        local api = _G.__SQ_API
                        if api and api.EquipHiddenWeapon then api.EquipHiddenWeapon("Melee") end
                        api.HitHiddenPart(tree)
                    end
                end)
            end
            task.wait(0.1)
            return false
        end
        SetTask('MainTask', 'Sea 3 | Chờ Tyrant of the Skies xuất hiện...')
        task.wait(1)
        return false
    end
    function TweenController.Create(target)
        if not target or TweenDebounce then return false end
        local targetCF
        local ok, converted = pcall(function()
            return typeof(target) == "CFrame" and target or ConvertTo(CFrame, target)
        end)
        if not ok or typeof(converted) ~= "CFrame" then return false end
        targetCF = CFrame.new(converted.Position)
        local character, root, humanoid = getCurrentCharacterParts()
        if not root then return false end
        if TryPortalShortcut(root, targetCF.Position) then return true end
        if activeTween
            and activeTween.PlaybackState == Enum.PlaybackState.Playing
            and activeTweenTarget
            and (activeTweenTarget.Position - targetCF.Position).Magnitude < 8 then
            return true
        end
        TweenController.Cancel()
        activeTweenToken = activeTweenToken + 1
        local myToken = activeTweenToken
        if CaculateDistance(targetCF) > 500 then
            if SeaIndex ~= 3 then
                pcall(function() GetPortal(targetCF) end)
            end
        end
        local SUBMERGED = Vector3.new(11256, -2138.0, 9888)
        if SeaIndex == 3
            and CaculateDistance(SUBMERGED, targetCF) < 3500
            and CaculateDistance(SUBMERGED) > 3500 then
            pcall(SubmergedAccessStep)
            return false
        end
        character, root, humanoid = getCurrentCharacterParts()
        if not root then return false end
        local distance = (root.Position - targetCF.Position).Magnitude
        if distance <= 5 then
            root.CFrame = targetCF
            return true
        end
        local speed = 160
        local ARRIVE_DIST = 6
        local prevAutoRotate = humanoid and humanoid.AutoRotate
        pcall(function() if humanoid then humanoid.AutoRotate = false end end)
        pcall(function() if humanoid then humanoid:ChangeState(Enum.HumanoidStateType.Physics) end end)
        local fakeTween = { PlaybackState = Enum.PlaybackState.Playing }
        local completedEvent = Instance.new("BindableEvent")
        fakeTween.Completed = completedEvent.Event
        local function finishTween(state)
            if fakeTween.PlaybackState ~= Enum.PlaybackState.Playing then return end
            fakeTween.PlaybackState = state
            pcall(function() if humanoid then humanoid.AutoRotate = prevAutoRotate end end)
            pcall(function() if humanoid and humanoid.Health > 0 then humanoid:ChangeState(Enum.HumanoidStateType.Running) end end)
            completedEvent:Fire(state)
        end
        function fakeTween:Cancel()
            finishTween(Enum.PlaybackState.Cancelled)
        end
        activeTween = fakeTween
        activeTweenTarget = targetCF
        shouldTween = true
        pcall(function()
            if getgenv then getgenv().OnFarm = true end
        end)
        fakeTween.Completed:Connect(function(playbackState)
            if myToken ~= activeTweenToken then return end
            if activeTween ~= fakeTween then return end
            activeTween = nil
            activeTweenTarget = nil
            shouldTween = false
            pcall(function()
                if getgenv then getgenv().OnFarm = false end
            end)
        end)
        task.spawn(function()
            while myToken == activeTweenToken
                and activeTween == fakeTween
                and fakeTween.PlaybackState == Enum.PlaybackState.Playing do
                local currentCharacter, currentRoot = getCurrentCharacterParts()
                if currentCharacter ~= character or currentRoot ~= root then
                    TweenController.Cancel()
                    break
                end
                task.wait(0.15)
            end
        end)
        task.spawn(function()
            local RS = game:GetService("RunService")
            local t0 = os.clock()
            local pos = root.Position
            local maxDuration = math.max(2, distance / speed * 3) + 5
            while fakeTween.PlaybackState == Enum.PlaybackState.Playing do
                if myToken ~= activeTweenToken or not root.Parent then
                    finishTween(Enum.PlaybackState.Cancelled)
                    return
                end
                local diff = targetCF.Position - pos
                local dist = diff.Magnitude
                if dist <= ARRIVE_DIST then
                    pcall(function() root.CFrame = targetCF end)
                    finishTween(Enum.PlaybackState.Completed)
                    return
                end
                if os.clock() - t0 > maxDuration then
                    pcall(function() root.CFrame = targetCF end)
                    finishTween(Enum.PlaybackState.Completed)
                    return
                end
                local dt = RS.Heartbeat:Wait()
                local step = math.min(dist, speed * dt)
                pos = pos + diff.Unit * step
                pcall(function()
                    root.CFrame = CFrame.new(pos) * root.CFrame.Rotation
                    root.AssemblyLinearVelocity = Vector3.zero
                    root.AssemblyAngularVelocity = Vector3.zero
                end)
            end
        end)
        return true
    end
    local W = {}
    local a = game:GetService('Players')
    local h = game:GetService("RunService")
    local h = game:GetService('ReplicatedStorage')
    local X = game:GetService("Workspace")
    local X = game:GetService("VirtualInputManager")
    local X = a.LocalPlayer
    local X = h:WaitForChild('Modules')
    local w = X:WaitForChild("Net")
    local X = w:WaitForChild("RE/RegisterAttack")
    local X = w:WaitForChild('RE/RegisterHit')
    local X = w:WaitForChild('RE/ShootGunEvent')
    local X = h:WaitForChild("Remotes"):WaitForChild('Validator2')
    local h = game.ReplicatedStorage.Modules
    local X = h.Net
    local _, h = X:WaitForChild("RE/RegisterHit"), X:WaitForChild('RE/RegisterAttack')
    local h = {}
    function GetAllBladeHits()
        bladehits = {}
        for _, X in pairs(workspace.Enemies:GetChildren()) do
            if X:FindFirstChild('Humanoid') and X:FindFirstChild('HumanoidRootPart') and X.Humanoid.Health > 0 and (X.HumanoidRootPart.Position - game.Players.LocalPlayer.Character.HumanoidRootPart.Position).Magnitude <= 65 then
                table.insert(bladehits, X)
            end
        end
        return bladehits
    end
    function Getplayerhit()
        bladehits = {}
        for _, X in pairs(workspace.Characters:GetChildren()) do
            if X.Name ~= game.Players.LocalPlayer.Name and X:FindFirstChild('Humanoid') and X:FindFirstChild('HumanoidRootPart') and X.Humanoid.Health > 0 and (X.HumanoidRootPart.Position - game.Players.LocalPlayer.Character.HumanoidRootPart.Position).Magnitude <= 65 then
                table.insert(bladehits, X)
            end
        end
        return bladehits
    end
    local X = (Services.ReplicatedStorage.Modules.Net)
    local w = require(X):RemoteEvent("RegisterAttack", true)
    local D = require(X):RemoteEvent("RegisterHit", true)
    function h:Attack()
        local X = {}
        for _, y in pairs(GetAllBladeHits()) do table.insert(X, y) end
        for _, y in pairs(Getplayerhit()) do table.insert(X, y) end
        if #X == 0 then return end
        local y = {[1] = nil, [2] = {}, [4] = "078da5141"}
        for _, L in pairs(X) do
            w:FireServer(0)
            if not y[1] then y[1] = L.Head end
            table.insert(y[2], {[1] = L, [2] = L.HumanoidRootPart})
            table.insert(y[2], L)
        end
        D:FireServer(unpack(y))
    end
    task.spawn(function()
        while task.wait(.06) do if _G.FastAttack == os.time() then pcall(function() h:Attack() end) end end
    end)
function W.Attack(target) pcall(function() _G.FastAttack = os.time() end) end
    task.spawn(function()
        local combo = 0
        while true do
            local F = Config and Config.Farm
            task.wait((F and tonumber(F.FruitFastDelay)) or 0.07)
            if _G.FastAttack == os.time() and not (F and F.FruitFastAttack == false) then
                pcall(function()
                    local lp = game.Players.LocalPlayer
                    local char = lp.Character
                    local root = char and char:FindFirstChild("HumanoidRootPart")
                    if not root then return end
                    local tool
                    for _, t in ipairs(char:GetChildren()) do
                        if t:IsA("Tool") and t.ToolTip == "Blox Fruit" then tool = t break end
                    end
                    local remote = tool and tool:FindFirstChild("LeftClickRemote")
                    if not remote then return end
                    local best, bd
                    for _, e in ipairs(workspace.Enemies:GetChildren()) do
                        local eh, er = e:FindFirstChild("Humanoid"), e:FindFirstChild("HumanoidRootPart")
                        if eh and er and eh.Health > 0 then
                            local d = (er.Position - root.Position).Magnitude
                            if d <= 120 and (not bd or d < bd) then best, bd = er, d end
                        end
                    end
                    if not best then return end
                    combo = combo % 3 + 1
                    local dir = (best.Position - root.Position)
                    if dir.Magnitude < 0.1 then dir = Vector3.new(0, 0, 1) end
                    remote:FireServer(dir.Unit, combo)
                    remote:FireServer(dir.Unit, 1)
                end)
            end
        end
    end)
    CombatController = {GRAB = false, GRAB_DISTANCE = SeaIndex == 1 and 250 or 350, MAX_ATTACK_DURATION = 2, MAX_ATTACK_DURATION_2 = 60, LEVITATE_TIME = 0, CurrentIndex = 1}
    getgenv().BringMonster = getgenv().BringMonster or false
    if Config and Config.BringMobs == nil then Config.BringMobs = true end
    PosMon = PosMon or nil
    Mon = Mon or nil
    BringEnemy = function()
        pcall(function()
            if not Config.BringMobs then return end
            if not PosMon then return end
            local _char = LocalPlayer.Character
            if not _char then return end
            local _root = _char:FindFirstChild("HumanoidRootPart")
            if not _root then return end
            local tgt = MonResult
            local tgtHrp = tgt and tgt.Parent and tgt:FindFirstChild("HumanoidRootPart")
            local tgtHum = tgt and tgt:FindFirstChildOfClass("Humanoid")
            if not tgtHrp or not tgtHum or tgtHum.Health <= 0 then return end
            local targetCF = tgtHrp.CFrame
            local pinCF     = targetCF
            local maxPull   = 20
            local pulled    = 0
            local bringRange = 300
            local targetName = (Mon and Mon ~= "") and Mon or nil
            local function LockMob(v, hrp, hum)
                hrp.CFrame     = pinCF
                hrp.CanCollide = false
                local head = v:FindFirstChild("Head")
                if head then
                    head.CFrame     = pinCF * CFrame.new(0, 2, 0)
                    head.CanCollide = false
                end
                hum.WalkSpeed  = 0
                hum.JumpPower  = 0
                hum.AutoRotate = false
                local anim = hum:FindFirstChildOfClass("Animator")
                if anim then anim:Destroy() end
                for _, t in ipairs(v:GetChildren()) do
                    if t:IsA("Script") or t:IsA("LocalScript") then
                        t.Disabled = true
                    end
                end
                if hrp:FindFirstChild("_Lock") then
                    hrp._Lock.Velocity = Vector3.new(0, 0, 0)
                    hrp._Lock.MaxForce = Vector3.new(1e9, 1e9, 1e9)
                else
                    local bv    = Instance.new("BodyVelocity")
                    bv.Name     = "_Lock"
                    bv.MaxForce = Vector3.new(1e9, 1e9, 1e9)
                    bv.Velocity = Vector3.new(0, 0, 0)
                    bv.Parent   = hrp
                end
                pcall(function() sethiddenproperty(LocalPlayer, "SimulationRadius", math.huge) end)
                hum:ChangeState(11)
            end
            local enemyFolder = workspace:FindFirstChild("Enemies")
            if enemyFolder then
                do local __brk1 = false for _, v in ipairs(enemyFolder:GetChildren()) do repeat
                    if pulled >= maxPull then __brk1 = true break end
                    if targetName and v.Name ~= targetName then break end
                    if v == tgt then break end
                    local hrp = v:FindFirstChild("HumanoidRootPart")
                    local hum = v:FindFirstChild("Humanoid")
                    if not hrp or not hum or hum.Health <= 0 then break end
                    if (hrp.Position - _root.Position).Magnitude > bringRange then break end
                    LockMob(v, hrp, hum)
                    pulled = pulled + 1
                 until true if __brk1 then break end end end
            end
        end)
    end
    task.spawn(function()
        while task.wait(0.05) do
            BringEnemy()
        end
    end)
    LastFound = os.time()
    function CombatController.Grab(mobName)
        pcall(sethiddenproperty, game.Players.LocalPlayer, 'SimulationRadius', math.huge)
        if not CombatController.GRAB or GrabDebounce == os.time() then return end
        GrabDebounce = os.time()
        if not MonResult or not MonResult:FindFirstChild('HumanoidRootPart') then return end
        local targetPos = MonResult.HumanoidRootPart.Position
        local AreaMob = false
        for _, enemy in pairs(Services.Workspace.Enemies:GetChildren()) do
            if enemy ~= MonResult and enemy.Name == mobName then
                local hum = enemy:FindFirstChildOfClass("Humanoid")
                local root = enemy:FindFirstChild("HumanoidRootPart")
                if hum and root and hum.Health > 0 then
                    local dist = (root.Position - targetPos).Magnitude
                    if dist <= 3000 then
                        local bv = root:FindFirstChild('FarmingVelocity')
                        if not bv then
                            bv = Instance.new('BodyVelocity')
                            bv.Name = 'FarmingVelocity'
                            bv.MaxForce = Vector3.new(1e9, 1e9, 1e9)
                            bv.Velocity = Vector3.zero
                            bv.Parent = root
                        end
                        if dist <= 10 then
                            AreaMob = true
                        end
                        if not AreaMob and (not isnetworkowner or pcall(isnetworkowner, root)) then
                            root.CFrame = MonResult.HumanoidRootPart.CFrame
                        end
                        enemy:SetAttribute('IsGrabbed', true)
                    end
                end
            end
        end
    end
    function Sort1(entity) return entity and entity:FindFirstChild("HumanoidRootPart") and math.floor(CaculateDistance(entity.HumanoidRootPart.CFrame)) end
    function CombatController.Search(names)
        local candidates = {}
        local anyFound = false
        for _, entity in pairs(GetMonAsSortedRange()) do
            if table.find(names, entity.Name) and entity:FindFirstChild("Humanoid") and entity.Humanoid.Health > 0 then
                if (entity:GetAttribute('FailureCount') or 0) < 3 then
                    anyFound = true
                    table.insert(candidates, entity)
                end
            end
        end
        table.sort(candidates, function(entity, other) return Sort1(entity) < Sort1(other) end)
        if anyFound then
            local best = candidates[1]
            return best
        end
        for _, npcName in pairs(names) do
            local npc = game.ReplicatedStorage:FindFirstChild(npcName)
            if npc then return npc end
        end
    end
    function CombatController.Attack(h, X, w, D)
        if ScriptStorage.Tools["Sweet Chalice"] and getsenv(game.ReplicatedStorage.GuideModule)["_G"]['InCombat'] then
            pcall(function() if TweenInstance then TweenInstance:Cancel() end end)
            return
        end
        sethiddenproperty(game.Players.LocalPlayer, 'SimulationRadius', math.huge)
        h = type(h) == "string" and {h} or (h or {})
        for y, L in pairs((h)) do
            local b = tostring(L)
            if b == 'Deandre' or b == "Urban" or b == "Diablo" and (os.time() - (LastFire12 or 0)) > 180 then
                LastFire12 = os.time()
                Remotes.CommF_:InvokeServer("EliteHunter")
            end
            if X then
                local b = GetMonAsSortedRange()[1]
                local C = b and b:FindFirstChild('HumanoidRootPart') and b.HumanoidRootPart.Position
                if C and CaculateDistance(C) < w then MonResult = b end
            else
                MonResult = CombatController.Search(h)
            end
            if MonResult then
                LastFound = os.time()
                local h, w = 0, os.time()
                SetTask('SubTask', '⚔️ Attacking ' .. tostring(MonResult.Name))
                local w, b = 0, os.time()
                while task.wait() do
                    if _G.Stop then return end
                    if ScriptStorage.Tools["Sweet Chalice"] and getsenv(game.ReplicatedStorage.GuideModule)["_G"]["InCombat"] then
                        pcall(function() if TweenInstance then TweenInstance:Cancel() end end)
                        return
                    end
                    local C = MonResult:FindFirstChild('Humanoid')
                    local p = MonResult:FindFirstChild('HumanoidRootPart')
                    if not C or C.Health <= 0 then
                        if MonResult.Name == "Don Swan" then Storage:Set("SwanDefeated", true) end
                        break
                    end
                    local AURA_RANGE = 60
                    local inAuraRange = CaculateDistance(p.Position) <= AURA_RANGE
                    local hoverPos = p.Position + Vector3.new(0, 12, 0)
                    if not inAuraRange or CaculateDistance(hoverPos) > 12 then
                        TweenController.Create(hoverPos)
                    end
                    if inAuraRange then
                        y = D and D()
                        CombatController.Grab(L or '')
                        if MonResult.Name ~= "Core" then
                            if ScriptStorage.PlayerData.Level > 100 and w >= CombatController.MAX_ATTACK_DURATION_2 and C.Health - C.MaxHealth == 0 then
                                SetTask('SubTask', 'Hop Server - Mob Health Unchanged ( ' .. C.Health .. ' / ' .. C.MaxHealth .. ')')
                                alert("stuck", "Mob health unchanged")
                                _G.Stop = true
                                game:GetService("ReplicatedStorage").__ServerBrowser:InvokeServer("teleport", game.JobId)
                            end
                            if h >= CombatController.MAX_ATTACK_DURATION and C.Health - C.MaxHealth == 0 then
                                h = 0
                                local D = MonResult:GetAttribute('OldPosition')
                                if D then
                                    MonResult:SetPrimaryPartCFrame(CFrame.new(D))
                                    MonResult:SetAttribute('IgnoreGrab', true)
                                    MonResult:SetAttribute('FailureCount', (MonResult:GetAttribute("FailureCount") or 0) + 1)
                                    alert('Failed to attack', "Returning to the old posiiton ( #" .. MonResult:GetAttribute("FailureCount") .. " )")
                                    MonResult.HumanoidRootPart.CFrame = (CFrame.new(D))
                                    task.wait()
                                    return
                                end
                            end
                        end
                        if (FarmFruitMastery or math.huge) - os.time() < 3 and math.floor(MonResult.Humanoid.Health / MonResult.Humanoid.MaxHealth * 100) < 30 and not FunctionsHandler.RaidController.Methods.GetCurrentRaidIsland:Call() then
                            TweenController.Create((p.CFrame) + Vector3.new(0, 25, 0))
                            FunctionsHandler.LocalPlayerController.Methods.EquipTool:Call('Blox Fruit')
                            LockAimPositionTo(MonResult.HumanoidRootPart.CFrame.p)
                            local D = {'Z', 'X', "C", 'V'}
                            local y = D[math.random(1, #D)]
                            SendKey(y, .31)
                        else
                            local masteryWp = MasteryPickWeapon and MasteryPickWeapon()
                            if masteryWp and CheckItem(masteryWp) then
                                FunctionsHandler.LocalPlayerController.Methods.EquipTool:Call(masteryWp)
                            elseif _G.SelectWeapon and CheckItem(_G.SelectWeapon) then
                                FunctionsHandler.LocalPlayerController.Methods.EquipTool:Call(_G.SelectWeapon)
                            else
                                FunctionsHandler.LocalPlayerController.Methods.EquipTool:Call(ScriptStorage.ForceToUseSword and 'Sword' or "Melee")
                            end
                        end
                        W:Attack(MonResult)
                        if os.time() ~= b then
                            b = os.time()
                            h = h + 1
                            w = w + 1
                        end
                        if h > 30 and MonResult.Name ~= "Core" then
                            alert("Take more than 30s to attack, canceling")
                            break
                        end
                    end
                end
            elseif not X then
                if (os.time() - LastFound) > 200 then
                    alert('MeyyHub', 'Error while farming, rejoin')
                    game:GetService("ReplicatedStorage").__ServerBrowser:InvokeServer("teleport", game.JobId)
                    return
                end
                local h = ScriptStorage.MobRegions[L]
                if not h then
                    local X = Services.Workspace.Enemies:FindFirstChild(L) or game.ReplicatedStorage:FindFirstChild(L)
                    h = X and {X:GetPrimaryPartCFrame().p}
                end
                if not h then
                    Report('[ Game data error ] Mob with name ' .. tostring(L) .. ' have no spawn region datas')
                    return
                end
                local X
                if not h[CombatController.CurrentIndex] then CombatController.CurrentIndex = 1 end
                X = h[CombatController.CurrentIndex]
                local _attackTime = os.time()
                TweenController.Create(X + Vector3.new(0, 35, 35))
                if CaculateDistance(X + Vector3.new(0, 35, 35)) < 15 then
                    CombatController.CurrentIndex = CombatController.CurrentIndex + 1
                    if CombatController.CurrentIndex > #h then CombatController.CurrentIndex = 1 end
                end
            end
        end
    end
    LevelFarmTTL = 0
    LastTravel = os.time()
    FunctionsHandler = {Initalized = false}
    print(3000)
    setmetatable(FunctionsHandler, {__index = function(h, X)
        QueryResult = rawget(h, X)
        if not QueryResult then
            return {
                Register = function(w)
                    if w == false then return end
                    Result = {CacheListener = {}, RealCache = {}, Methods = {}, Constants = {}, Events = {}, Initalized = true}
                    function Result.RegisterMethod(w, D, y)
                        w.Methods[D] = {Name = D, Callback = y, Call = function(w, ...) return w.Callback(...) end, Events = {}}
                        return true
                    end
                    setmetatable(Result.Constants, {__newindex = function() assert(false, 'cannot change constant value!') end})
                    if h.Constants[Key] then
                        function Result.SaveConstant(_, _, w) return assert(false, 'constant name was used before!') end
                        rawset(h.Constants, Key, Value)
                    end
                    function Result.Set(h, w, D)
                        h.CacheListener[w] = D
                        return D
                    end
                    function Result.Get(h, w) return h.Constants[w] or h.RealCache[w] end
                    function Result.AddVariableChangeListener(h, w, D) h.Events[w] = D end
                    Result.CacheListener.__parent = Result
                    setmetatable(Result.CacheListener, {__newindex = function(h, w, D)
                        _ = h.__parent.Events[w] and h.__parent.Events[w](w, D)
                        h.__parent.RealCache[w] = D
                    end})
                    FunctionsHandler[X] = Result
                end, Initalized = false
            }
        end
        return QueryResult
    end})
    function FunctionsHandler.SynchorizeUntilModuleLoaded(h, X)
        local w = os.time()
        while not h.Initalized do
            task.wait()
            local h = os.time() - w
            assert(not (X and h > X), "timed out")
        end
    end
    function GetCurrentClaimQuest(h)
        local h = game.Players.LocalPlayer.PlayerGui.Main.Quest.Visible and game.Players.LocalPlayer.PlayerGui.Main.Quest.Container.QuestTitle.Title.Text:gsub("%s*Defeat%s*(%d*)%s*(.-)%s*%b()", "%2")
        return (type(h) == "string" and string.gsub(h, "Military ", "Mil. ") or h), game.Players.LocalPlayer.PlayerGui.Main.Quest.Container.QuestTitle.Title.Text
    end
    FunctionsHandler.LocalPlayerController.Register()
    FunctionsHandler.ExpRedeem:Register()
    FunctionsHandler.LevelFarm:Register()
    FunctionsHandler.Saber:Register()
    FunctionsHandler.Rengoku:Register()
    FunctionsHandler.Yama:Register()
    FunctionsHandler.Tushita:Register()
    FunctionsHandler.SpikeyTrident:Register()
    FunctionsHandler.SharkAchor:Register()
    FunctionsHandler.Pole:Register()
    FunctionsHandler.FoxLamp:Register()
    FunctionsHandler.DarkDagger:Register()
    FunctionsHandler.Canvander:Register()
    FunctionsHandler.BuddySword:Register()
    FunctionsHandler.HallowScythe:Register()
    FunctionsHandler.CursedDualKatana:Register()
    FunctionsHandler.AcidumRifle:Register()
    FunctionsHandler.Kabucha:Register()
    FunctionsHandler.VenomBow:Register()
    FunctionsHandler.SoulGuitar:Register()
    FunctionsHandler.DragonStorm:Register()
    FunctionsHandler.InsictV2:Register()
    FunctionsHandler.RainbowSaviour:Register()
    FunctionsHandler.DarkBladeV2:Register()
    FunctionsHandler.SecondSeaPuzzle:Register()
    FunctionsHandler.ColosseumPuzzle:Register()
    FunctionsHandler.Trevor:Register()
    FunctionsHandler.EvoRace:Register()
    FunctionsHandler.Wenlocktoad:Register()
    FunctionsHandler.DarkBladeV3:Register()
    FunctionsHandler.ThirdSeaPuzzle:Register()
    FunctionsHandler.DojoQuest:Register()
    FunctionsHandler.RaceAwakening:Register()
    FunctionsHandler.PirateRaid:Register()
    FunctionsHandler.SwordBossTask:Register()
    FunctionsHandler.MasteryFarm:Register()
    FunctionsHandler.CakePrinceTask:Register()
    FunctionsHandler.RaidController:Register()
    FunctionsHandler.AutoRaidIce:Register()
    FunctionsHandler.MeleesController:Register()
    FunctionsHandler.Superhuman:Register()
    FunctionsHandler.DeathStep:Register()
    FunctionsHandler.SharkmanKarate:Register()
    FunctionsHandler.ElectricClaw:Register()
    FunctionsHandler.DragonTalon:Register()
    FunctionsHandler.Godhuman:Register()
    FunctionsHandler.BossesTask:Register()
    FunctionsHandler.SpecialBossesTask:Register()
    FunctionsHandler.CollectDrops:Register()
    FunctionsHandler.CollectBerries:Register()
    FunctionsHandler.UtillyItemsActivitation:Register()
    local V1ToV2 = {
        ["Black Leg"]      = "Death Step",
        ["Electro"]        = "Electric Claw",
        ["Fishman Karate"] = "Sharkman Karate",
        ["Dragon Claw"]    = "Dragon Talon",
    }
    local MeleesActionable = true
    local MeleesRecheckAt = 0
    local ElectroAccepts, ElectroDelivered, FishmanNeedQuest = 0, false, false
    local FishmanSkipUntil, FishmanArrivedAt, FishmanQuestRan = 0, nil, false
    local ElectroWaitStart, ElectroSampleLogged = nil, false
    local MeleesPauseUntil = 0
    local EARLY_V1 = {
        {n = "Black Leg",      beli = 150000},
        {n = "Electro",        beli = 550000},
        {n = "Fishman Karate", beli = 750000},
        {n = "Dragon Claw",    frag = 1500},
        {n = "Superhuman",     beli = 3000000, needMastery = {"Dragon Claw", 300}},
    }
    local EARLY_V2 = {
        {n = "Death Step",      v1 = "Black Leg",      key = "Library Key"},
        {n = "Sharkman Karate", v1 = "Fishman Karate", key = "Water Key"},
        {n = "Electric Claw",   v1 = "Electro"},
        {n = "Dragon Talon",    v1 = "Dragon Claw",    fire = true},
    }
    local EARLY_V2_BELI, EARLY_V2_FRAG, EARLY_V2_LEVEL = 2500000, 5000, 400
    local function MeleeEarlyMode()
        return Config.Melee.BuyWhenEnoughBeli == true
            and (ScriptStorage.PlayerData.Level or 0) < (Config.Melee.StartAtLevel or 3000)
    end
    local EARLY_TEACH_SEAS = {
        ["Death Step"] = {2, 3}, ["Sharkman Karate"] = {2, 3},
        ["Electric Claw"] = {3}, ["Dragon Talon"] = {3},
    }
    local function EarlyReach(name)
        local t = EARLY_TEACH_SEAS[name]
        if not t then return true end
        for _, sn in ipairs(t) do if sn == SeaIndex then return true end end
        return false
    end
    local function SuperhumanReady()
        if (ScriptStorage.PlayerData.Level or 0) < 700 then return false end
        for _, n in ipairs({"Black Leg", "Electro", "Fishman Karate", "Dragon Claw"}) do
            if not OwnsItem(n) or (ScriptStorage.Melees[n] or 0) < 300 then return false end
        end
        return true
    end
    local function MeleeEarlyActionable()
        local beli = ScriptStorage.PlayerData.Beli or 0
        local frag = ScriptStorage.PlayerData.Fragments or 0
        local lv = ScriptStorage.PlayerData.Level or 0
        for _, m in ipairs(EARLY_V1) do
            if not OwnsItem(m.n) then
                local okMastery = true
                if m.needMastery then
                    okMastery = OwnsItem(m.needMastery[1]) and (ScriptStorage.Melees[m.needMastery[1]] or 0) >= m.needMastery[2]
                end
                if m.n == "Superhuman" and not SuperhumanReady() then okMastery = false end
                if okMastery and beli >= (m.beli or 0) and frag >= (m.frag or 0) then return true end
            end
        end
        if lv >= EARLY_V2_LEVEL then
            for _, m in ipairs(EARLY_V2) do
                if not OwnsItem(m.n) and OwnsItem(m.v1) and EarlyReach(m.n)
                    and (ScriptStorage.Melees[m.v1] or 0) >= (Config.Melee.RaidAtV1Mastery or 500) then
                    if m.key and not OwnsItem(m.key) then
                        if SeaIndex == 2 then return true end
                    elseif m.fire and not OwnsItem("Fire Essence") then
                        return true
                    end
                    if beli >= EARLY_V2_BELI and frag >= EARLY_V2_FRAG then return true end
                end
            end
        end
        return false
    end
    FunctionsHandler.MeleesController:RegisterMethod("Refresh", function()
        if not Config.Items.AutoFullyMelees or not Config.Melee.AutoBuy then return nil end
        if os.clock() < MeleesPauseUntil then return nil end
        if (ScriptStorage.PlayerData.Level or 0) < (Config.Melee.StartAtLevel or 3000) then
            if not MeleeEarlyMode() then return nil end
            if not MeleeEarlyActionable() then return nil end
            if not MeleesActionable and os.clock() < MeleesRecheckAt then return nil end
            return true
        end
        local allMelees = {"Black Leg", "Electro", "Fishman Karate", "Dragon Claw", "Superhuman", "Death Step", "Sharkman Karate", "Electric Claw", "Dragon Talon", "Godhuman"}
        local hasAll = true
        for _, name in ipairs(allMelees) do
            if not OwnsItem(name) then
                hasAll = false
                break
            end
        end
        if hasAll then
            SetTask('MainTask', 'Auto Full Melee | ✅ Đã có tất cả!')
            return nil
        end
        if not MeleesActionable and os.clock() < MeleesRecheckAt then return nil end
        return true
    end)
    FunctionsHandler.MeleesController:RegisterMethod("Start", function()
        if not Config.Items.AutoFullyMelees or not Config.Melee.AutoBuy then return end
        local early = MeleeEarlyMode()
        if (ScriptStorage.PlayerData.Level or 0) < (Config.Melee.StartAtLevel or 3000) and not early then return end
        MeleesActionable = true
        local V2_NAMES = {["Death Step"] = "Black Leg", ["Sharkman Karate"] = "Fishman Karate", ["Electric Claw"] = "Electro", ["Dragon Talon"] = "Dragon Claw"}
        local meleeList = {
            {name = "Black Leg", key = "BlackLeg", price = {Beli = 150000}, levelReq = 300},
            {name = "Electro", key = "Electro", price = {Beli = 550000}, levelReq = 300},
            {name = "Fishman Karate", key = "FishmanKarate", price = {Beli = 750000}, levelReq = 300},
            {name = "Dragon Claw", key = "DragonClaw", price = {Fragments = 1500}, levelReq = 300},
            {name = "Superhuman", key = "Superhuman", price = {Beli = 3000000}, levelReq = nil, needMastery = {item = "Dragon Claw", value = 300}},
            {name = "Death Step", key = "DeathStep", price = {Beli = 2500000, Fragments = 5000}, levelReq = 400, needKey = "Library Key"},
            {name = "Sharkman Karate", key = "SharkmanKarate", price = {Beli = 2500000, Fragments = 5000}, levelReq = 400, needKey = "Water Key"},
            {name = "Electric Claw", key = "ElectricClaw", price = {Beli = 2500000, Fragments = 5000}, levelReq = 400},
            {name = "Dragon Talon", key = "DragonTalon", price = {Beli = 2500000, Fragments = 5000}, levelReq = 400, needFireEssence = true},
            {name = "Godhuman", key = "Godhuman", price = {Beli = 5000000, Fragments = 5000}, levelReq = 400, needMaterials = true},
        }
        local MASTERY_GATE_MELEES = {
            {name = "Black Leg",       target = Config.Melee.RaidAtV1Mastery},
            {name = "Electro",         target = Config.Melee.RaidAtV1Mastery},
            {name = "Fishman Karate",  target = Config.Melee.RaidAtV1Mastery},
            {name = "Dragon Claw",     target = Config.Melee.RaidAtV1Mastery},
            {name = "Superhuman",      target = Config.Melee.RaidAtV1Mastery},
            {name = "Death Step",      target = Config.Melee.GodhumanAtV2Mastery},
            {name = "Sharkman Karate", target = Config.Melee.GodhumanAtV2Mastery},
            {name = "Electric Claw",   target = Config.Melee.GodhumanAtV2Mastery},
            {name = "Dragon Talon",    target = Config.Melee.GodhumanAtV2Mastery},
        }
        local function AllMeleesReady()
            for _, m in ipairs(MASTERY_GATE_MELEES) do
                if not OwnsItem(m.name) then return false, m.name .. " (chưa mua)" end
                local mst = ScriptStorage.Melees[m.name] or 0
                if mst < m.target then return false, m.name .. " (" .. mst .. "/" .. m.target .. ")" end
            end
            return true
        end
        local TeacherLocations = {
            ["Water Kung-fu Teacher"] = {
                [1] = CFrame.new(61586.96, 19.58, 987.59),
                [2] = CFrame.new(-4957.68, 35.94, -4665.6),
                [3] = CFrame.new(-5023.91, 371.02, -3191.46),
            },
            ["Mad Scientist"] = {
                [1] = CFrame.new(-5382.79, 12.55, -2148.82),
                [2] = CFrame.new(-4866.16, 33.92, -4767.11),
                [3] = CFrame.new(-4996.06, 313.21, -3201.83),
            },
            ["Dark Step Teacher"] = {
                [1] = CFrame.new(-983.62, 12.44, 3990.46),
                [2] = CFrame.new(-4752.44, 33.92, -4848.04),
                [3] = CFrame.new(-5045.61, 370.01, -3182.31),
            },
            ["Phoeyu, the Reformed"] = {
                [2] = CFrame.new(6356.47, 296.1, -6762.78),
                [3] = CFrame.new(-4999.24, 314.01, -3221.58),
            },
            ["Sharkman Teacher"] = {
                [2] = CFrame.new(-2599.63, 238.19, -10316),
                [3] = CFrame.new(-4971.21, 313.88, -3223.08),
            },
            ["Previous Hero"] = {
                [3] = CFrame.new(-10371.48, 330.76, -10131.42),
            },
            ["Uzoth"] = {
                [3] = CFrame.new(5661.89, 1210.87, 863.17),
            },
            ["Ancient Monk"] = {
                [3] = CFrame.new(-13774.1, 333.73, -9879.91),
            },
        }
        local MeleeTeacher = {
            ["Fishman Karate"]   = "Water Kung-fu Teacher",
            ["Dragon Claw"]      = "Sabi",
            ["Superhuman"]       = "Martial Arts Master",
            ["Electro"]          = "Mad Scientist",
            ["Black Leg"]        = "Dark Step Teacher",
            ["Death Step"]       = "Phoeyu, the Reformed",
            ["Sharkman Karate"]  = "Sharkman Teacher",
            ["Electric Claw"]    = "Previous Hero",
            ["Dragon Talon"]     = "Uzoth",
            ["Godhuman"]         = "Ancient Monk",
        }
        local NPCManagerMod
        pcall(function() NPCManagerMod = require(game:GetService("ReplicatedStorage"):WaitForChild("NPCManager", 2)) end)
        local function DetectTeacherNpc(npcName)
            local hrp = LocalPlayer.Character and LocalPlayer.Character:FindFirstChild("HumanoidRootPart")
            if not hrp then return nil end
            local best, bestD = nil, math.huge
            for _, folder in ipairs({workspace.NPCs, game:GetService("ReplicatedStorage").NPCs}) do
                for _, npc in ipairs(folder:GetChildren()) do
                    local root = npc:FindFirstChild("HumanoidRootPart")
                    if npc.Name == npcName and root
                        and (npc:GetAttribute("NPCLoaded") ~= false) and (npc:GetAttribute("NPCReady") ~= false) then
                        local d = (hrp.Position - root.Position).Magnitude
                        if d < bestD then best, bestD = npc, d end
                    end
                end
            end
            if not best and NPCManagerMod then
                pcall(function()
                    local r = NPCManagerMod.getNPCsByName(npcName)
                    if r and r[1] and r[1]._modelState then best = r[1]._modelState._instance end
                end)
            end
            return best
        end
        local DialogLogged = {}
        local function DialogClickGui(obj)
            local clicked = false
            if firesignal then
                for _, sig in ipairs({"Activated", "MouseButton1Click", "MouseButton1Down", "MouseButton1Up"}) do
                    pcall(function()
                        if obj[sig] then firesignal(obj[sig]); clicked = true end
                    end)
                end
            end
            if not clicked then
                pcall(function()
                    local vim = game:GetService("VirtualInputManager")
                    local inset = game:GetService("GuiService"):GetGuiInset()
                    local pos = obj.AbsolutePosition + obj.AbsoluteSize / 2 + inset
                    vim:SendMouseButtonEvent(pos.X, pos.Y, 0, true, game, 0)
                    task.wait(0.05)
                    vim:SendMouseButtonEvent(pos.X, pos.Y, 0, false, game, 0)
                end)
            end
        end
        local function DialogVisible(obj)
            local cur = obj
            while cur and cur ~= game do
                if cur:IsA("GuiObject") and not cur.Visible then return false end
                if cur:IsA("ScreenGui") and not cur.Enabled then return false end
                cur = cur.Parent
            end
            return true
        end
        local function DialogClick(patterns)
            local pg = LocalPlayer:FindFirstChild("PlayerGui")
            if not pg then return nil end
            local found = {}
            for _, d in ipairs(pg:GetDescendants()) do
                if (d:IsA("TextButton") or d:IsA("TextLabel")) and d.Text and d.Text ~= "" and DialogVisible(d) then
                    local lower = string.lower(d.Text)
                    if lower ~= "" and #lower < 60 then
                        table.insert(found, {obj = d, text = lower})
                    end
                end
            end
            local names = {}
            for _, f in ipairs(found) do
                if string.find(f.text, "talk") or string.find(f.text, "nevermind") or string.find(f.text, "buy")
                    or string.find(f.text, "learn") or string.find(f.text, "yes") or string.find(f.text, "$", 1, true) then
                    table.insert(names, f.text)
                end
            end
            local key = table.concat(names, "|")
            if key ~= "" and not DialogLogged[key] then
                DialogLogged[key] = true
                Report("Dialog options: " .. key)
            end
            for _, pat in ipairs(patterns) do
                for _, f in ipairs(found) do
                    if string.find(f.text, pat, 1, true)
                        and not string.find(f.text, "nevermind", 1, true) and f.text ~= "no" and f.text ~= "cancel" then
                        local target = f.obj
                        local cur = f.obj
                        while cur and cur ~= pg do
                            if cur:IsA("GuiButton") then target = cur break end
                            cur = cur.Parent
                        end
                        DialogClickGui(target)
                        return f.text
                    end
                end
            end
            return nil
        end
        local function DialogInteract(npcName)
            local npc = DetectTeacherNpc(npcName)
            if not npc then return end
            pcall(function()
                for _, d in ipairs(npc:GetDescendants()) do
                    if d:IsA("ProximityPrompt") then
                        if fireproximityprompt then fireproximityprompt(d) end
                    end
                end
            end)
            pcall(function() SendKey(Enum.KeyCode.E, 0.15) end)
        end
        local function DialogBuyFlow(melee)
            local teacher = MeleeTeacher[melee.name]
            if not teacher then return false end
            DialogInteract(teacher)
            task.wait(0.8)
            local buyPats = {"buy", "learn", "purchase", "confirm", "accept", "yes", "talk"}
            local clicked = {}
            for i = 1, 8 do
                if OwnsItem(melee.name) then return true end
                local c = DialogClick(buyPats)
                if c then table.insert(clicked, c) end
                task.wait(0.6)
            end
            if #clicked > 0 then Report("Dialog clicked: " .. table.concat(clicked, " > ")) end
            return OwnsItem(melee.name)
        end
        local function GoToTeacher(meleeName)
            local teacher = MeleeTeacher[meleeName]
            if not teacher then return true end
            local npc = DetectTeacherNpc(teacher)
            if npc and npc:FindFirstChild("HumanoidRootPart") then
                local root = npc.HumanoidRootPart
                if LocalPlayer:DistanceFromCharacter(root.Position) < 8 then return true end
                TweenController.Create(root.CFrame * CFrame.new(0, 4, 4))
                return LocalPlayer:DistanceFromCharacter(root.Position) < 8
            end
            local locs = TeacherLocations[teacher]
            if not locs then return true end
            local cf = locs[SeaIndex]
            if not cf then
                if SeaIndex ~= 3 and not early then
                    Remotes.CommF_:InvokeServer("TravelZou")
                    return false
                end
                return true
            end
            if CaculateDistance(cf) > 10 then
                TweenController.Create(cf)
                return false
            end
            return true
        end
        local function ElectroQuestStep()
            if ElectroDelivered then return false end
            local okS, state = pcall(function() return Remotes.CommF_:InvokeServer("ElectroQuestState") end)
            if not okS or state == nil then return false end
            if state == 4 then
                SetTask('MainTask', 'Auto Full Melee | Electro: giao Lightning Bolt cho Mad Scientist')
                if not GoToTeacher("Electro") then return true end
                local r = Remotes.CommF_:InvokeServer("DeliverLightningBolt")
                Report("DeliverLightningBolt -> " .. tostring(r))
                if r ~= 1 then pcall(function() Remotes.CommF_:InvokeServer("BuyElectro") end) end
                ElectroDelivered = true
                task.wait(1)
                return true
            end
            if state ~= 1 and state ~= 2 then
                if ElectroAccepts >= 4 then return false end
                SetTask('MainTask', 'Auto Full Melee | Electro: nhận quest Lightning Bolt (state=' .. tostring(state) .. ')')
                if not GoToTeacher("Electro") then return true end
                ElectroAccepts = ElectroAccepts + 1
                local r = Remotes.CommF_:InvokeServer("AcceptElectroQuest")
                Report("AcceptElectroQuest -> " .. tostring(r))
                task.wait(1)
                return true
            end
            if SeaIndex ~= 1 then return "skip" end
            if not EnsureSQLoaded() then return "skip" end
            local api = _G.__SQ_API
            local prevAuto = SQSettings["Auto Secret Quest"]
            SQSettings["Auto Secret Quest"] = true
            local hit = false
            pcall(function()
                local hrp = LocalPlayer.Character and LocalPlayer.Character:FindFirstChild("HumanoidRootPart")
                if not hrp then return end
                local CS = game:GetService("CollectionService")
                local best, bestD
                local sample = {}
                for _, part in ipairs(CS:GetTagged("M1HitRegistry")) do
                    if part:IsA("BasePart") and part:IsDescendantOf(workspace) then
                        local nm = string.lower(part:GetFullName())
                        if #sample < 6 then table.insert(sample, part.Name) end
                        if string.find(nm, "cloud", 1, true) or string.find(nm, "storm", 1, true)
                            or string.find(nm, "thunder", 1, true) or string.find(nm, "lightning", 1, true) then
                            local d = (part.Position - hrp.Position).Magnitude
                            if not bestD or d < bestD then best, bestD = part, d end
                        end
                    end
                end
                if not ElectroSampleLogged then
                    ElectroSampleLogged = true
                    Report("M1HitRegistry parts: " .. table.concat(sample, ", "))
                end
                if best then
                    SetTask('MainTask', 'Auto Full Melee | Electro: đập mây tích điện (' .. math.floor(bestD) .. ' studs)')
                    if bestD > 12 then
                        TweenController.Create(best.CFrame * CFrame.new(0, 0, 6))
                    end
                    if api and api.EquipHiddenWeapon then pcall(api.EquipHiddenWeapon, "Melee") end
                    if (best.Position - hrp.Position).Magnitude <= 14 then
                        pcall(api.HitHiddenPart, best)
                    end
                    hit = true
                end
            end)
            if hit then
                ElectroWaitStart = nil
                task.wait(0.15)
                return true
            end
            pcall(function()
                if api and api.GetChargedClouds then api.GetChargedClouds() end
                local clouds = api and api.GetChargedClouds and api.GetChargedClouds()
                if clouds and next(clouds) ~= nil then
                    SetTask('MainTask', 'Auto Full Melee | Electro: đập mây tích điện ở Skylands')
                    hit = api.HitChargedCloud() and true or false
                end
            end)
            if not hit then
                local maxWait = (Config.Melee and Config.Melee.ElectroWaitCloudSeconds) or 120
                ElectroWaitStart = ElectroWaitStart or tick()
                local left = maxWait - (tick() - ElectroWaitStart)
                if left > 0 then
                    SetTask('MainTask', 'Auto Full Melee | Electro: chờ mây tích điện ở Skylands (' .. math.ceil(left) .. 's)')
                    task.wait(0.5)
                    return true
                end
                ElectroWaitStart = nil
                MeleesPauseUntil = os.clock() + 300
                pcall(function() if api and api.HiddenRelease then api.HiddenRelease() end end)
                SQSettings["Auto Secret Quest"] = false
                return "skip"
            end
            ElectroWaitStart = nil
            task.wait(0.2)
            return true
        end
        local function FishmanQuestStep()
            if FishmanQuestRan then return false end
            if SeaIndex ~= 1 then return "skip" end
            if tick() < FishmanSkipUntil then return "skip" end
            if not EnsureSQLoaded() then return "skip" end
            local api = _G.__SQ_API
            local entry
            for _, q in pairs(api.GetHiddenQuests() or {}) do
                if type(q) == "table" and q.Name == "Fishman Karate" then entry = q break end
            end
            if not entry then return "skip" end
            local prevAuto = SQSettings["Auto Secret Quest"]
            SQSettings["Auto Secret Quest"] = true
            SetTask('MainTask', 'Auto Full Melee | Water Kung Fu: làm quest ở Underwater City')
            local moment = api.GetHiddenMoment("Fishman Karate")
            if not moment then
                local arrived = api.HiddenGoToIsland(entry.Island)
                if arrived then
                    FishmanArrivedAt = FishmanArrivedAt or tick()
                    if tick() - FishmanArrivedAt > 8 then
                        FishmanArrivedAt = nil
                        FishmanSkipUntil = tick() + 300
                        pcall(function() api.HiddenRelease() end)
                        SQSettings["Auto Secret Quest"] = prevAuto
                        return "skip"
                    end
                end
                return true
            end
            FishmanArrivedAt = nil
            local okR, msg = pcall(entry.Run, moment)
            Report("FishmanQuest -> " .. tostring(okR and msg or "lỗi"))
            if okR and type(msg) == "string" and string.find(msg, "Water Kung Fu Teacher", 1, true) then
                FishmanQuestRan = true
                pcall(function() api.HiddenRelease() end)
                SQSettings["Auto Secret Quest"] = prevAuto
                return false
            end
            task.wait(0.3)
            return true
        end
        for _, melee in ipairs(meleeList) do repeat
            if _G.Stop then return end
            local bp = OwnsItem(melee.name)
            if not bp then
                if early and melee.name == "Godhuman" then break end
                if early and not EarlyReach(melee.name) then break end
                if early and V2_NAMES[melee.name] then
                    local v1n = V2_NAMES[melee.name]
                    if (ScriptStorage.PlayerData.Level or 0) < EARLY_V2_LEVEL or not OwnsItem(v1n)
                        or (ScriptStorage.Melees[v1n] or 0) < (Config.Melee.RaidAtV1Mastery or 500) then
                        break
                    end
                end
                if melee.name == "Dragon Claw" and (ScriptStorage.PlayerData.Fragments or 0) < 1500 then
                    if early then break end
                    SetTask('MainTask', 'Auto Full Melee | Dragon Claw cần 1500 Fragments — đang farm Raid (' .. (ScriptStorage.PlayerData.Fragments or 0) .. '/1500)')
                    return
                end
                local canBuy = true
                for currency, amount in pairs(melee.price) do
                    local have = (currency == "Beli" and ScriptStorage.PlayerData.Beli) or
                                 (currency == "Fragments" and ScriptStorage.PlayerData.Fragments) or 0
                    if have < amount then canBuy = false end
                end
                if early and not canBuy and not V2_NAMES[melee.name] then break end
                if melee.needKey and not OwnsItem(melee.needKey) then
                    SetTask('MainTask', 'Auto Full Melee | Lấy ' .. melee.needKey .. ' cho ' .. melee.name)
                    if SeaIndex ~= 2 and early then break end
                    if SeaIndex ~= 2 then
                        SetTask('SubTask', 'Qua Sea 2 để lấy ' .. melee.needKey)
                        pcall(function() Remotes.CommF_:InvokeServer("TravelDressrosa") end)
                        task.wait(8)
                        return
                    end
                    if melee.needKey == "Library Key" then
                        local admiral = GetConnectionEnemies("Awakened Ice Admiral")
                        if admiral then
                            CombatController.Attack("Awakened Ice Admiral")
                        else
                            TweenController.Create(CFrame.new(5668.978, 28.52, -6483.352))
                        end
                    elseif melee.needKey == "Water Key" then
                        local tide = GetConnectionEnemies("Tide Keeper")
                        if tide then
                            CombatController.Attack("Tide Keeper")
                        else
                            TweenController.Create(CFrame.new(-3053.981, 237.19, -10145.039))
                        end
                    end
                    return
                end
                if melee.needMastery then
                    local preMastery = ScriptStorage.Melees[melee.needMastery.item] or 0
                    if not OwnsItem(melee.needMastery.item) or preMastery < melee.needMastery.value then
                        if early then break end
                        SetTask('MainTask', 'Auto Full Melee | Cần ' .. melee.needMastery.item .. ' đạt ' .. melee.needMastery.value .. ' mastery trước (hiện ' .. preMastery .. ') để mua ' .. melee.name)
                        return
                    end
                end
                if melee.name == "Superhuman" and not SuperhumanReady() then
                    if early then break end
                    SetTask('MainTask', 'Auto Full Melee | Superhuman cần lv700 + 300 mastery Black Leg/Electro/Fishman/Dragon Claw')
                    return
                end
                if melee.needFireEssence then
                    local hasFireEssence = OwnsItem("Fire Essence")
                    if hasFireEssence then
                        SetTask('MainTask', 'Auto Full Melee | Dùng Fire Essence mua Dragon Talon')
                        FunctionsHandler.LocalPlayerController.Methods.EquipTool:Call("Fire Essence")
                        task.wait(0.5)
                        Remotes.CommF_:InvokeServer("BuyDragonTalon", true)
                        Remotes.CommF_:InvokeServer("BuyDragonTalon")
                        return
                    end
                    if not OwnsItem(melee.name) then
                        local bonesCount = Remotes.CommF_:InvokeServer("Bones", "Check")
                        if BoneRollStep("Fire Essence", "Auto Full Melee") then return end
                        if not ScriptStorage.Enemies["Reborn Skeleton"] and not ScriptStorage.Enemies["Living Zombie"]
                            and not ScriptStorage.Enemies["Demonic Soul"] and not ScriptStorage.Enemies["Posessed Mummy"] then
                            SetTask('MainTask', 'Auto Full Melee | Di chuyển tới Haunted Castle farm Bones (' .. (bonesCount or 0) .. '/500)')
                            TweenController.Create(HAUNTED_CASTLE_BONES_CF)
                            return
                        end
                        SetTask('MainTask', 'Auto Full Melee | Farm Bones cho Fire Essence (' .. (bonesCount or 0) .. '/500)')
                        CombatController.Attack({'Reborn Skeleton', 'Living Zombie', 'Demonic Soul', 'Posessed Mummy'})
                        return
                    end
                end
                if melee.needMaterials then
                    local ready, reason = AllMeleesReady()
                    if not ready then
                        SetTask('MainTask', 'Auto Full Melee | Godhuman: chưa đủ điều kiện — ' .. (reason or "?"))
                        return
                    end
                    local materials = {
                        {name = "Dragon Scale", need = 10, sea = 3, mobs = {"Dragon Crew Warrior", "Dragon Crew Archer"}},
                        {name = "Fish Tail", need = 20, sea = 3, mobs = {"Fishman Raider", "Fishman Captain"}},
                        {name = "Mystic Droplet", need = 10, sea = 2, mobs = {"Sea Soldier", "Water Fighter"}},
                        {name = "Magma Ore", need = 20, sea = 2, mobs = {"Magma Ninja"}},
                    }
                    for _, mat in ipairs(materials) do
                        local count = ScriptStorage.Backpack[mat.name] and ScriptStorage.Backpack[mat.name].Count or 0
                        if count < mat.need then
                            if SeaIndex ~= mat.sea then
                                Remotes.CommF_:InvokeServer(mat.sea == 2 and "TravelDressrosa" or "TravelZou")
                                return
                            end
                            SetTask('MainTask', 'Auto Full Melee | Godhuman: farm ' .. mat.name .. ' (' .. count .. '/' .. mat.need .. ')')
                            CombatController.Attack(mat.mobs)
                            return
                        end
                    end
                end
                if canBuy then
                    if melee.name == "Electro" then
                        local eq = ElectroQuestStep()
                        if eq == "skip" then
                            MeleesPauseUntil = math.max(MeleesPauseUntil, os.clock() + 20)
                            break
                        elseif eq then
                            return
                        end
                    end
                    if melee.name == "Fishman Karate" and FishmanNeedQuest then
                        local fq = FishmanQuestStep()
                        if fq == "skip" then
                            MeleesPauseUntil = os.clock() + 30
                            break
                        elseif fq then
                            return
                        end
                    end
                    if not GoToTeacher(melee.name) then
                        SetTask('MainTask', 'Auto Full Melee | Di chuyển tới ' .. (MeleeTeacher[melee.name] or "?") .. ' để mua ' .. melee.name)
                        return
                    end
                    SetTask('MainTask', 'Auto Full Melee | Mua ' .. melee.name)
                    local okBuy, resBuy = pcall(function() return Remotes.CommF_:InvokeServer("Buy" .. melee.key) end)
                    Report("BuyMelee " .. melee.name .. " -> " .. tostring(resBuy))
                    task.wait(0.5)
                    if not OwnsItem(melee.name) then
                        pcall(DialogBuyFlow, melee)
                    end
                    if not OwnsItem(melee.name) then
                        BuyMelee(melee.key, true)
                        task.wait(0.3)
                        BuyMelee(melee.key)
                    end
                    local waitEnd = tick() + 5
                    repeat task.wait(0.3) until OwnsItem(melee.name) or tick() > waitEnd
                    if not OwnsItem(melee.name) and melee.name == "Fishman Karate" then FishmanNeedQuest = true end
                    if OwnsItem(melee.name) then
                        SetTask('MainTask', 'Auto Full Melee | ✅ Mua thành công ' .. melee.name)
                    else
                        SetTask('SubTask', 'Auto Full Melee | Đã gửi lệnh mua ' .. melee.name .. ' — kiểm tra lại vòng sau')
                    end
                    return
                else
                    if early then break end
                    SetTask('MainTask', 'Auto Full Melee | Cần farm tiền cho ' .. melee.name)
                    return
                end
            else
                local mastery = ScriptStorage.Melees[melee.name] or 0
                local v2Name = V1ToV2[melee.name]
                if Config.Melee.CheckMasteryAfterBuy and v2Name and not OwnsItem(v2Name) then
                    if mastery < Config.Melee.RaidAtV1Mastery then
                        SetTask('SubTask', melee.name .. ' đang train mastery (' .. mastery .. '/' .. Config.Melee.RaidAtV1Mastery .. ')')
                    else
                        local v2Data = MeleePrices[v2Name]
                        local needFrags = (v2Data and v2Data.Price and v2Data.Price.Fragments) or 5000
                        local needBeli  = (v2Data and v2Data.Price and v2Data.Price.Beli) or 2500000
                        local haveFrags = ScriptStorage.PlayerData.Fragments or 0
                        local haveBeli  = ScriptStorage.PlayerData.Beli or 0
                        if haveFrags < needFrags or haveBeli < needBeli then
                            SetTask('MainTask', string.format(
                                'Auto Full Melee | %s đạt %d mastery — chờ Raid farm Fragments cho %s (F:%d/%d, Beli:%d/%d)',
                                melee.name, mastery, v2Name, haveFrags, needFrags, haveBeli, needBeli
                            ))
                        end
                    end
                end
                local V2_TO_GODHUMAN = {["Death Step"]=true, ["Sharkman Karate"]=true, ["Electric Claw"]=true, ["Dragon Talon"]=true}
                if Config.Melee.CheckMasteryAfterBuy and V2_TO_GODHUMAN[melee.name] and not OwnsItem("Godhuman") then
                    if mastery < Config.Melee.GodhumanAtV2Mastery then
                        SetTask('SubTask', melee.name .. ' đang train mastery (' .. mastery .. '/' .. Config.Melee.GodhumanAtV2Mastery .. ')')
                    end
                end
                SetTask('SubTask', '✅ ' .. melee.name .. ' đã sẵn sàng')
            end
         until true end
        local trulyDone = true
        for _, nm in ipairs({"Black Leg", "Electro", "Fishman Karate", "Dragon Claw", "Superhuman", "Death Step", "Sharkman Karate", "Electric Claw", "Dragon Talon", "Godhuman"}) do
            if not OwnsItem(nm) then trulyDone = false break end
        end
        if trulyDone then
            SetTask('MainTask', 'Auto Full Melee | 🎉 Hoàn thành tất cả!')
        else
            MeleesActionable = false
            MeleesRecheckAt = os.clock() + 5
        end
    end)
    QuestController = {
        CurrentQuest = "",
        CurrentQuestName = "",
        QuestConnection = nil,
    }
    QuestController.Set = function(self, data)
        self.CurrentQuest = (function()
            for i, _ in next, data.Progress do
                return i
            end
        end)()
        self.CurrentQuestName = data.InternalQuestName
    end
    QuestController.Reset = function(self)
        self.CurrentQuest = ""
        self.CurrentQuestName = ""
    end
    local questConnectOk = pcall(function()
        QuestController.QuestConnection = Services.ReplicatedStorage.Remotes.QuestUpdate.OnClientEvent:Connect(function(a2, a3)
            if a2 and typeof(a2) == "table" then
                QuestController:Set(a2)
                return
            end
            QuestController:Reset()
        end)
    end)
    function HasActiveQuestEvent()
        return questConnectOk and QuestController.QuestConnection ~= nil
    end
    function GetActiveQuestName()
        if not HasActiveQuestEvent() then return nil end
        if QuestController.CurrentQuest == "" then return false end
        return QuestController.CurrentQuestName
    end
    local LevelFarmLockQ, LevelFarmLockAt = nil, 0
    local function ManualLevelLookup()
        local MyLevel = ScriptStorage.PlayerData.Level or 0
        local Mon, Qdata, Qname, NameMon = "", 0, "", ""
        local PosQ, PosM = nil, nil
        if SeaIndex == 1 then
            if MyLevel >= 1 and MyLevel <= 9 then
                Mon = "Bandit"; Qdata = 1; Qname = "BanditQuest1"; NameMon = "Bandit"
                PosQ = CFrame.new(1059.37195, 15.4495068, 1550.4231, 0.939700544, 0, -0.341998369, 0, 1, 0, 0.341998369, 0, 0.939700544)
                PosM = CFrame.new(1045.962646484375, 27.00250816345215, 1560.8203125)
            elseif MyLevel >= 10 and MyLevel <= 14 then
                Mon = "Monkey"; Qdata = 1; Qname = "JungleQuest"; NameMon = "Monkey"
                PosQ = CFrame.new(-1598.08911, 35.5501175, 153.377838, 0, 0, 1, 0, 1, 0, -1, 0, 0)
                PosM = CFrame.new(-1448.51806640625, 67.85301208496094, 11.46579647064209)
            elseif MyLevel >= 15 and MyLevel <= 29 then
                Mon = "Gorilla"; Qdata = 2; Qname = "JungleQuest"; NameMon = "Gorilla"
                PosQ = CFrame.new(-1598.08911, 35.5501175, 153.377838, 0, 0, 1, 0, 1, 0, -1, 0, 0)
                PosM = CFrame.new(-1129.8836669921875, 40.46354675296875, -525.4237060546875)
            elseif MyLevel >= 30 and MyLevel <= 39 then
                Mon = "Pirate"; Qdata = 1; Qname = "BuggyQuest1"; NameMon = "Pirate"
                PosQ = CFrame.new(-1141.07483, 4.10001802, 3831.5498, 0.965929627, 0, -0.258804798, 0, 1, 0, 0.258804798, 0, 0.965929627)
                PosM = CFrame.new(-1103.513427734375, 13.752052307128906, 3896.091064453125)
            elseif MyLevel >= 40 and MyLevel <= 59 then
                Mon = "Brute"; Qdata = 2; Qname = "BuggyQuest1"; NameMon = "Brute"
                PosQ = CFrame.new(-1141.07483, 4.10001802, 3831.5498, 0.965929627, 0, -0.258804798, 0, 1, 0, 0.258804798, 0, 0.965929627)
                PosM = CFrame.new(-1140.083740234375, 14.809885025024414, 4322.92138671875)
            elseif MyLevel >= 60 and MyLevel <= 74 then
                Mon = "Desert Bandit"; Qdata = 1; Qname = "DesertQuest"; NameMon = "Desert Bandit"
                PosQ = CFrame.new(894.488647, 5.14000702, 4392.43359, 0.819155693, 0, -0.573571265, 0, 1, 0, 0.573571265, 0, 0.819155693)
                PosM = CFrame.new(924.7998046875, 6.44867467880249, 4481.5859375)
            elseif MyLevel >= 75 and MyLevel <= 89 then
                Mon = "Desert Officer"; Qdata = 2; Qname = "DesertQuest"; NameMon = "Desert Officer"
                PosQ = CFrame.new(894.488647, 5.14000702, 4392.43359, 0.819155693, 0, -0.573571265, 0, 1, 0, 0.573571265, 0, 0.819155693)
                PosM = CFrame.new(1608.2822265625, 8.614224433898926, 4371.00732421875)
            elseif MyLevel >= 90 and MyLevel <= 99 then
                Mon = "Snow Bandit"; Qdata = 1; Qname = "SnowQuest"; NameMon = "Snow Bandit"
                PosQ = CFrame.new(1389.74451, 88.1519318, -1298.90796, -0.342042685, 0, 0.939684391, 0, 1, 0, -0.939684391, 0, -0.342042685)
                PosM = CFrame.new(1354.347900390625, 87.27277374267578, -1393.946533203125)
            elseif MyLevel >= 100 and MyLevel <= 119 then
                Mon = "Snowman"; Qdata = 2; Qname = "SnowQuest"; NameMon = "Snowman"
                PosQ = CFrame.new(1389.74451, 88.1519318, -1298.90796, -0.342042685, 0, 0.939684391, 0, 1, 0, -0.939684391, 0, -0.342042685)
                PosM = CFrame.new(1201.6412353515625, 144.57958984375, -1550.0670166015625)
            elseif MyLevel >= 120 and MyLevel <= 149 then
                Mon = "Chief Petty Officer"; Qdata = 1; Qname = "MarineQuest2"; NameMon = "Chief Petty Officer"
                PosQ = CFrame.new(-5039.58643, 27.3500385, 4324.68018, 0, 0, -1, 0, 1, 0, 1, 0, 0)
                PosM = CFrame.new(-4881.23095703125, 22.65204429626465, 4273.75244140625)
            elseif MyLevel >= 150 and MyLevel <= 174 then
                Mon = "Sky Bandit"; Qdata = 1; Qname = "SkyQuest"; NameMon = "Sky Bandit"
                PosQ = CFrame.new(-4839.53027, 716.368591, -2619.44165, 0.866007268, 0, 0.500031412, 0, 1, 0, -0.500031412, 0, 0.866007268)
                PosM = CFrame.new(-4953.20703125, 295.74420166015625, -2899.22900390625)
            elseif MyLevel >= 175 and MyLevel <= 189 then
                Mon = "Dark Master"; Qdata = 2; Qname = "SkyQuest"; NameMon = "Dark Master"
                PosQ = CFrame.new(-4839.53027, 716.368591, -2619.44165, 0.866007268, 0, 0.500031412, 0, 1, 0, -0.500031412, 0, 0.866007268)
                PosM = CFrame.new(-5259.8447265625, 391.3976745605469, -2229.035400390625)
            elseif MyLevel >= 190 and MyLevel <= 209 then
                Mon = "Prisoner"; Qdata = 1; Qname = "PrisonerQuest"; NameMon = "Prisoner"
                PosQ = CFrame.new(5308.93115, 1.65517521, 475.120514, -0.0894274712, 0, -0.995993316, 0, 1, 0, 0.995993316, 0, -0.0894274712)
                PosM = CFrame.new(5098.9736328125, -0.3204058110713959, 474.2373352050781)
            elseif MyLevel >= 210 and MyLevel <= 249 then
                Mon = "Dangerous Prisoner"; Qdata = 2; Qname = "PrisonerQuest"; NameMon = "Dangerous Prisoner"
                PosQ = CFrame.new(5308.93115, 1.65517521, 475.120514, -0.0894274712, 0, -0.995993316, 0, 1, 0, 0.995993316, 0, -0.0894274712)
                PosM = CFrame.new(5654.5634765625, 15.633401870727539, 866.2991943359375)
            elseif MyLevel >= 250 and MyLevel <= 274 then
                Mon = "Toga Warrior"; Qdata = 1; Qname = "ColosseumQuest"; NameMon = "Toga Warrior"
                PosQ = CFrame.new(-1580.04663, 6.35000277, -2986.47534, -0.515037298, 0, -0.857167721, 0, 1, 0, 0.857167721, 0, -0.515037298)
                PosM = CFrame.new(-1820.21484375, 51.68385696411133, -2740.6650390625)
            elseif MyLevel >= 275 and MyLevel <= 299 then
                Mon = "Gladiator"; Qdata = 2; Qname = "ColosseumQuest"; NameMon = "Gladiator"
                PosQ = CFrame.new(-1580.04663, 6.35000277, -2986.47534, -0.515037298, 0, -0.857167721, 0, 1, 0, 0.857167721, 0, -0.515037298)
                PosM = CFrame.new(-1292.838134765625, 56.380882263183594, -3339.031494140625)
            elseif MyLevel >= 300 and MyLevel <= 324 then
                Mon = "Military Soldier"; Qdata = 1; Qname = "MagmaQuest"; NameMon = "Military Soldier"
                PosQ = CFrame.new(-5313.37012, 10.9500084, 8515.29395, -0.499959469, 0, 0.866048813, 0, 1, 0, -0.866048813, 0, -0.499959469)
                PosM = CFrame.new(-5411.16455078125, 11.081554412841797, 8454.29296875)
            elseif MyLevel >= 325 and MyLevel <= 374 then
                Mon = "Military Spy"; Qdata = 2; Qname = "MagmaQuest"; NameMon = "Military Spy"
                PosQ = CFrame.new(-5313.37012, 10.9500084, 8515.29395, -0.499959469, 0, 0.866048813, 0, 1, 0, -0.866048813, 0, -0.499959469)
                PosM = CFrame.new(-5802.8681640625, 86.26241302490234, 8828.859375)
            elseif MyLevel >= 375 and MyLevel <= 399 then
                Mon = "Fishman Warrior"; Qdata = 1; Qname = "FishmanQuest"; NameMon = "Fishman Warrior"
                PosQ = CFrame.new(61122.65234375, 18.497442245483, 1569.3997802734)
                PosM = CFrame.new(60878.30078125, 18.482830047607422, 1543.7574462890625)
            elseif MyLevel >= 400 and MyLevel <= 449 then
                Mon = "Fishman Commando"; Qdata = 2; Qname = "FishmanQuest"; NameMon = "Fishman Commando"
                PosQ = CFrame.new(61122.65234375, 18.497442245483, 1569.3997802734)
                PosM = CFrame.new(61922.6328125, 18.482830047607422, 1493.934326171875)
            elseif MyLevel >= 450 and MyLevel <= 474 then
                Mon = "God's Guard"; Qdata = 1; Qname = "SkyExp1Quest"; NameMon = "God's Guard"
                PosQ = CFrame.new(-4721.88867, 843.874695, -1949.96643, 0.996191859, 0, -0.0871884301, 0, 1, 0, 0.0871884301, 0, 0.996191859)
                PosM = CFrame.new(-4710.04296875, 845.2769775390625, -1927.3079833984375)
            elseif MyLevel >= 475 and MyLevel <= 524 then
                Mon = "Shanda"; Qdata = 2; Qname = "SkyExp1Quest"; NameMon = "Shanda"
                PosQ = CFrame.new(-7859.09814, 5544.19043, -381.476196, -0.422592998, 0, 0.906319618, 0, 1, 0, -0.906319618, 0, -0.422592998)
                PosM = CFrame.new(-7678.48974609375, 5566.40380859375, -497.2156066894531)
            elseif MyLevel >= 525 and MyLevel <= 549 then
                Mon = "Royal Squad"; Qdata = 1; Qname = "SkyExp2Quest"; NameMon = "Royal Squad"
                PosQ = CFrame.new(-7906.81592, 5634.6626, -1411.99194, 0, 0, -1, 0, 1, 0, 1, 0, 0)
                PosM = CFrame.new(-7624.25244140625, 5658.13330078125, -1467.354248046875)
            elseif MyLevel >= 550 and MyLevel <= 624 then
                Mon = "Royal Soldier"; Qdata = 2; Qname = "SkyExp2Quest"; NameMon = "Royal Soldier"
                PosQ = CFrame.new(-7906.81592, 5634.6626, -1411.99194, 0, 0, -1, 0, 1, 0, 1, 0, 0)
                PosM = CFrame.new(-7836.75341796875, 5645.6640625, -1790.6236572265625)
            elseif MyLevel >= 625 and MyLevel <= 649 then
                Mon = "Galley Pirate"; Qdata = 1; Qname = "FountainQuest"; NameMon = "Galley Pirate"
                PosQ = CFrame.new(5259.81982, 37.3500175, 4050.0293, 0.087131381, 0, 0.996196866, 0, 1, 0, -0.996196866, 0, 0.087131381)
                PosM = CFrame.new(5551.02197265625, 78.90135192871094, 3930.412841796875)
            elseif MyLevel >= 650 then
                Mon = "Galley Captain"; Qdata = 2; Qname = "FountainQuest"; NameMon = "Galley Captain"
                PosQ = CFrame.new(5259.81982, 37.3500175, 4050.0293, 0.087131381, 0, 0.996196866, 0, 1, 0, -0.996196866, 0, 0.087131381)
                PosM = CFrame.new(5441.95166015625, 42.50205993652344, 4950.09375)
            end
        elseif SeaIndex == 2 then
            if MyLevel >= 700 and MyLevel <= 724 then
                Mon = "Raider"; Qdata = 1; Qname = "Area1Quest"; NameMon = "Raider"
                PosQ = CFrame.new(-429.543518, 71.7699966, 1836.18188, -0.22495985, 0, -0.974368095, 0, 1, 0, 0.974368095, 0, -0.22495985)
                PosM = CFrame.new(-728.3267211914062, 52.779319763183594, 2345.7705078125)
            elseif MyLevel >= 725 and MyLevel <= 774 then
                Mon = "Mercenary"; Qdata = 2; Qname = "Area1Quest"; NameMon = "Mercenary"
                PosQ = CFrame.new(-429.543518, 71.7699966, 1836.18188, -0.22495985, 0, -0.974368095, 0, 1, 0, 0.974368095, 0, -0.22495985)
                PosM = CFrame.new(-1004.3244018554688, 80.15886688232422, 1424.619384765625)
            elseif MyLevel >= 775 and MyLevel <= 799 then
                Mon = "Swan Pirate"; Qdata = 1; Qname = "Area2Quest"; NameMon = "Swan Pirate"
                PosQ = CFrame.new(638.43811, 71.769989, 918.282898, 0.139203906, 0, 0.99026376, 0, 1, 0, -0.99026376, 0, 0.139203906)
                PosM = CFrame.new(1068.664306640625, 137.61428833007812, 1322.1060791015625)
            elseif MyLevel >= 800 and MyLevel <= 874 then
                Mon = "Factory Staff"; Qdata = 2; Qname = "Area2Quest"; NameMon = "Factory Staff"
                PosQ = CFrame.new(632.698608, 73.1055908, 918.666321, -0.0319722369, 0, -0.999488771, 0, 1, 0, 0.999488771, 0, -0.0319722369)
                PosM = CFrame.new(73.07867431640625, 81.86344146728516, -27.470672607421875)
            elseif MyLevel >= 875 and MyLevel <= 899 then
                Mon = "Marine Lieutenant"; Qdata = 1; Qname = "MarineQuest3"; NameMon = "Marine Lieutenant"
                PosQ = CFrame.new(-2440.79639, 71.7140732, -3216.06812, 0.866007268, 0, 0.500031412, 0, 1, 0, -0.500031412, 0, 0.866007268)
                PosM = CFrame.new(-2821.372314453125, 75.89727783203125, -3070.089111328125)
            elseif MyLevel >= 900 and MyLevel <= 949 then
                Mon = "Marine Captain"; Qdata = 2; Qname = "MarineQuest3"; NameMon = "Marine Captain"
                PosQ = CFrame.new(-2440.79639, 71.7140732, -3216.06812, 0.866007268, 0, 0.500031412, 0, 1, 0, -0.500031412, 0, 0.866007268)
                PosM = CFrame.new(-1861.2310791015625, 80.17658233642578, -3254.697509765625)
            elseif MyLevel >= 950 and MyLevel <= 974 then
                Mon = "Zombie"; Qdata = 1; Qname = "ZombieQuest"; NameMon = "Zombie"
                PosQ = CFrame.new(-5497.06152, 47.5923004, -795.237061, -0.29242146, 0, -0.95628953, 0, 1, 0, 0.95628953, 0, -0.29242146)
                PosM = CFrame.new(-5657.77685546875, 78.96973419189453, -928.68701171875)
            elseif MyLevel >= 975 and MyLevel <= 999 then
                Mon = "Vampire"; Qdata = 2; Qname = "ZombieQuest"; NameMon = "Vampire"
                PosQ = CFrame.new(-5497.06152, 47.5923004, -795.237061, -0.29242146, 0, -0.95628953, 0, 1, 0, 0.95628953, 0, -0.29242146)
                PosM = CFrame.new(-6037.66796875, 32.18463897705078, -1340.6597900390625)
            elseif MyLevel >= 1000 and MyLevel <= 1049 then
                Mon = "Snow Trooper"; Qdata = 1; Qname = "SnowMountainQuest"; NameMon = "Snow Trooper"
                PosQ = CFrame.new(609.858826, 400.119904, -5372.25928, -0.374604106, 0, 0.92718488, 0, 1, 0, -0.92718488, 0, -0.374604106)
                PosM = CFrame.new(549.1473388671875, 427.3870544433594, -5563.69873046875)
            elseif MyLevel >= 1050 and MyLevel <= 1099 then
                Mon = "Winter Warrior"; Qdata = 2; Qname = "SnowMountainQuest"; NameMon = "Winter Warrior"
                PosQ = CFrame.new(609.858826, 400.119904, -5372.25928, -0.374604106, 0, 0.92718488, 0, 1, 0, -0.92718488, 0, -0.374604106)
                PosM = CFrame.new(1142.7451171875, 475.6398010253906, -5199.41650390625)
            elseif MyLevel >= 1100 and MyLevel <= 1124 then
                Mon = "Lab Subordinate"; Qdata = 1; Qname = "IceSideQuest"; NameMon = "Lab Subordinate"
                PosQ = CFrame.new(-6064.06885, 15.2422857, -4902.97852, 0.453972578, 0, -0.891015649, 0, 1, 0, 0.891015649, 0, 0.453972578)
                PosM = CFrame.new(-5707.4716796875, 15.951709747314453, -4513.39208984375)
            elseif MyLevel >= 1125 and MyLevel <= 1174 then
                Mon = "Horned Warrior"; Qdata = 2; Qname = "IceSideQuest"; NameMon = "Horned Warrior"
                PosQ = CFrame.new(-6064.06885, 15.2422857, -4902.97852, 0.453972578, 0, -0.891015649, 0, 1, 0, 0.891015649, 0, 0.453972578)
                PosM = CFrame.new(-6341.36669921875, 15.951770782470703, -5723.162109375)
            elseif MyLevel >= 1175 and MyLevel <= 1199 then
                Mon = "Magma Ninja"; Qdata = 1; Qname = "FireSideQuest"; NameMon = "Magma Ninja"
                PosQ = CFrame.new(-5428.03174, 15.0622921, -5299.43457, -0.882952213, 0, 0.469463557, 0, 1, 0, -0.469463557, 0, -0.882952213)
                PosM = CFrame.new(-5449.6728515625, 76.65874481201172, -5808.20068359375)
            elseif MyLevel >= 1200 and MyLevel <= 1249 then
                Mon = "Lava Pirate"; Qdata = 2; Qname = "FireSideQuest"; NameMon = "Lava Pirate"
                PosQ = CFrame.new(-5428.03174, 15.0622921, -5299.43457, -0.882952213, 0, 0.469463557, 0, 1, 0, -0.469463557, 0, -0.882952213)
                PosM = CFrame.new(-5213.33154296875, 49.73788070678711, -4701.451171875)
            elseif MyLevel >= 1250 and MyLevel <= 1274 then
                Mon = "Ship Deckhand"; Qdata = 1; Qname = "ShipQuest1"; NameMon = "Ship Deckhand"
                PosQ = CFrame.new(1037.80127, 125.092171, 32911.6016)
                PosM = CFrame.new(1212.0111083984375, 150.79205322265625, 33059.24609375)
            elseif MyLevel >= 1275 and MyLevel <= 1299 then
                Mon = "Ship Engineer"; Qdata = 2; Qname = "ShipQuest1"; NameMon = "Ship Engineer"
                PosQ = CFrame.new(1037.80127, 125.092171, 32911.6016)
                PosM = CFrame.new(919.4786376953125, 43.54401397705078, 32779.96875)
            elseif MyLevel >= 1300 and MyLevel <= 1324 then
                Mon = "Ship Steward"; Qdata = 1; Qname = "ShipQuest2"; NameMon = "Ship Steward"
                PosQ = CFrame.new(968.80957, 125.092171, 33244.125)
                PosM = CFrame.new(919.4385375976562, 129.55599975585938, 33436.03515625)
            elseif MyLevel >= 1325 and MyLevel <= 1349 then
                Mon = "Ship Officer"; Qdata = 2; Qname = "ShipQuest2"; NameMon = "Ship Officer"
                PosQ = CFrame.new(968.80957, 125.092171, 33244.125)
                PosM = CFrame.new(1036.0179443359375, 181.4390411376953, 33315.7265625)
            elseif MyLevel >= 1350 and MyLevel <= 1374 then
                Mon = "Arctic Warrior"; Qdata = 1; Qname = "FrostQuest"; NameMon = "Arctic Warrior"
                PosQ = CFrame.new(5667.6582, 26.7997818, -6486.08984, -0.933587909, 0, -0.358349502, 0, 1, 0, 0.358349502, 0, -0.933587909)
                PosM = CFrame.new(5966.24609375, 62.97002029418945, -6179.3828125)
            elseif MyLevel >= 1375 and MyLevel <= 1424 then
                Mon = "Snow Lurker"; Qdata = 2; Qname = "FrostQuest"; NameMon = "Snow Lurker"
                PosQ = CFrame.new(5667.6582, 26.7997818, -6486.08984, -0.933587909, 0, -0.358349502, 0, 1, 0, 0.358349502, 0, -0.933587909)
                PosM = CFrame.new(5407.07373046875, 69.19437408447266, -6880.88037109375)
            elseif MyLevel >= 1425 and MyLevel <= 1449 then
                Mon = "Sea Soldier"; Qdata = 1; Qname = "ForgottenQuest"; NameMon = "Sea Soldier"
                PosQ = CFrame.new(-3054.44458, 235.544281, -10142.8193, 0.990270376, 0, -0.13915664, 0, 1, 0, 0.13915664, 0, 0.990270376)
                PosM = CFrame.new(-3028.2236328125, 64.67451477050781, -9775.4267578125)
            elseif MyLevel >= 1450 then
                Mon = "Water Fighter"; Qdata = 2; Qname = "ForgottenQuest"; NameMon = "Water Fighter"
                PosQ = CFrame.new(-3054, 240, -10146)
                PosM = CFrame.new(-3291, 252, -10501)
            end
        elseif SeaIndex == 3 then
            if MyLevel >= 1500 and MyLevel <= 1524 then
                Mon = "Pirate Millionaire"; Qdata = 1; Qname = "PiratePortQuest"; NameMon = "Pirate Millionaire"
                PosQ = CFrame.new(-290.074677, 42.9034653, 5581.58984, 0.965929627, -0, -0.258804798, 0, 1, -0, 0.258804798, 0, 0.965929627)
                PosM = CFrame.new(-245.9963836669922, 47.30615234375, 5584.1005859375)
            elseif MyLevel >= 1525 and MyLevel <= 1574 then
                Mon = "Pistol Billionaire"; Qdata = 2; Qname = "PiratePortQuest"; NameMon = "Pistol Billionaire"
                PosQ = CFrame.new(-290.074677, 42.9034653, 5581.58984, 0.965929627, -0, -0.258804798, 0, 1, -0, 0.258804798, 0, 0.965929627)
                PosM = CFrame.new(-187.3301544189453, 86.23987579345703, 6013.513671875)
            elseif MyLevel >= 1575 and MyLevel <= 1599 then
                Mon = "Dragon Crew Warrior"; Qdata = 1; Qname = "DragonCrewQuest"; NameMon = "Dragon Crew Warrior"
                PosQ = CFrame.new(6738.96142578125, 127.81645965576172, -713.511474609375)
                PosM = CFrame.new(6920.71435546875, 56.15597152709961, -942.5044555664062)
            elseif MyLevel >= 1600 and MyLevel <= 1624 then
                Mon = "Dragon Crew Archer"; Qdata = 2; Qname = "DragonCrewQuest"; NameMon = "Dragon Crew Archer"
                PosQ = CFrame.new(6738.96142578125, 127.81645965576172, -713.511474609375)
                PosM = CFrame.new(6817.91259765625, 484.804443359375, 513.4141235351562)
            elseif MyLevel >= 1625 and MyLevel <= 1649 then
                Mon = "Hydra Enforcer"; Qdata = 1; Qname = "VenomCrewQuest"; NameMon = "Hydra Enforcer"
                PosQ = CFrame.new(5213.8740234375, 1004.5042724609375, 758.6944580078125)
                PosM = CFrame.new(4584.69287109375, 1002.6435546875, 705.7958984375)
            elseif MyLevel >= 1650 and MyLevel <= 1699 then
                Mon = "Venomous Assailant"; Qdata = 2; Qname = "VenomCrewQuest"; NameMon = "Venomous Assailant"
                PosQ = CFrame.new(5213.8740234375, 1004.5042724609375, 758.6944580078125)
                PosM = CFrame.new(4638.78564453125, 1078.94091796875, 881.8002319335938)
            elseif MyLevel >= 1700 and MyLevel <= 1724 then
                Mon = "Marine Commodore"; Qdata = 1; Qname = "MarineTreeIsland"; NameMon = "Marine Commodore"
                PosQ = CFrame.new(2180.54126, 27.8156815, -6741.5498, -0.965929747, 0, 0.258804798, 0, 1, 0, -0.258804798, 0, -0.965929747)
                PosM = CFrame.new(2286.0078125, 73.13391876220703, -7159.80908203125)
            elseif MyLevel >= 1725 and MyLevel <= 1774 then
                Mon = "Marine Rear Admiral"; Qdata = 2; Qname = "MarineTreeIsland"; NameMon = "Marine Rear Admiral"
                PosQ = CFrame.new(2179.98828125, 28.731239318848, -6740.0551757813)
                PosM = CFrame.new(3656.773681640625, 160.52406311035156, -7001.5986328125)
            elseif MyLevel >= 1775 and MyLevel <= 1799 then
                Mon = "Fishman Raider"; Qdata = 2; Qname = "DeepForestIsland3"; NameMon = "Fishman Raider"
                PosQ = CFrame.new(3142.67822, 108.42981, 7482.37988, 0.34205412, 0, 0.939680243, 0, 1, 0, -0.939680243, 0, 0.34205412)
                PosM = CFrame.new(-10407.5263671875, 331.76263427734375, -8368.5166015625)
            elseif MyLevel >= 1800 and MyLevel <= 1824 then
                Mon = "Fishman Captain"; Qdata = 1; Qname = "DeepForestIsland3"; NameMon = "Fishman Captain"
                PosQ = CFrame.new(-10581.6563, 330.872955, -8761.18652, -0.882952213, 0, 0.469463557, 0, 1, 0, -0.469463557, 0, -0.882952213)
                PosM = CFrame.new(-10994.701171875, 352.38140869140625, -9002.1103515625)
            elseif MyLevel >= 1825 and MyLevel <= 1849 then
                Mon = "Forest Pirate"; Qdata = 2; Qname = "DeepForestIsland"; NameMon = "Forest Pirate"
                PosQ = CFrame.new(-13234.04, 331.488495, -7625.40137, 0.707134247, -0, -0.707079291, 0, 1, -0, 0.707079291, 0, 0.707134247)
                PosM = CFrame.new(-13274.478515625, 332.3781433105469, -7769.58056640625)
            elseif MyLevel >= 1850 and MyLevel <= 1899 then
                Mon = "Forest Pirate"; Qdata = 1; Qname = "DeepForestIsland"; NameMon = "Forest Pirate"
                PosQ = CFrame.new(-13234.04, 331.488495, -7625.40137, 0.707134247, -0, -0.707079291, 0, 1, -0, 0.707079291, 0, 0.707134247)
                PosM = CFrame.new(-13680.607421875, 501.08154296875, -6991.189453125)
            elseif MyLevel >= 1900 and MyLevel <= 1924 then
                Mon = "Jungle Pirate"; Qdata = 2; Qname = "DeepForestIsland"; NameMon = "Jungle Pirate"
                PosQ = CFrame.new(-12680.3818, 389.971039, -9902.01953, -0.0871315002, 0, 0.996196866, 0, 1, 0, -0.996196866, 0, -0.0871315002)
                PosM = CFrame.new(-12256.16015625, 331.73828125, -10485.8369140625)
            elseif MyLevel >= 1925 and MyLevel <= 1974 then
                Mon = "Musketeer Pirate"; Qdata = 2; Qname = "DeepForestIsland2"; NameMon = "Musketeer Pirate"
                PosQ = CFrame.new(-12680.3818, 389.971039, -9902.01953, -0.0871315002, 0, 0.996196866, 0, 1, 0, -0.996196866, 0, -0.0871315002)
                PosM = CFrame.new(-13457.904296875, 391.545654296875, -9859.177734375)
            elseif MyLevel >= 1975 and MyLevel <= 1999 then
                Mon = "Reborn Skeleton"; Qdata = 1; Qname = "HauntedQuest1"; NameMon = "Reborn Skeleton"
                PosQ = CFrame.new(-9479.2168, 141.215088, 5566.09277, 0, 0, 1, 0, 1, -0, -1, 0, 0)
                PosM = CFrame.new(-8763.7236328125, 165.72299194335938, 6159.86181640625)
            elseif MyLevel >= 2000 and MyLevel <= 2024 then
                Mon = "Living Zombie"; Qdata = 2; Qname = "HauntedQuest1"; NameMon = "Living Zombie"
                PosQ = CFrame.new(-9479.2168, 141.215088, 5566.09277, 0, 0, 1, 0, 1, -0, -1, 0, 0)
                PosM = CFrame.new(-10144.1318359375, 138.62667846679688, 5838.0888671875)
            elseif MyLevel >= 2025 and MyLevel <= 2049 then
                Mon = "Demonic Soul"; Qdata = 1; Qname = "HauntedQuest2"; NameMon = "Demonic Soul"
                PosQ = CFrame.new(-9516.99316, 172.017181, 6078.46533, 0, 0, -1, 0, 1, 0, 1, 0, 0)
                PosM = CFrame.new(-9505.8720703125, 172.10482788085938, 6158.9931640625)
            elseif MyLevel >= 2050 and MyLevel <= 2074 then
                Mon = "Posessed Mummy"; Qdata = 2; Qname = "HauntedQuest2"; NameMon = "Posessed Mummy"
                PosQ = CFrame.new(-9516.99316, 172.017181, 6078.46533, 0, 0, -1, 0, 1, 0, 1, 0, 0)
                PosM = CFrame.new(-9582.0224609375, 6.251527309417725, 6205.478515625)
            elseif MyLevel >= 2075 and MyLevel <= 2099 then
                Mon = "Peanut Scout"; Qdata = 1; Qname = "NutsIslandQuest"; NameMon = "Peanut Scout"
                PosQ = CFrame.new(-2104.3908691406, 38.104167938232, -10194.21875, 0, 0, -1, 0, 1, 0, 1, 0, 0)
                PosM = CFrame.new(-2143.241943359375, 47.72198486328125, -10029.9951171875)
            elseif MyLevel >= 2100 and MyLevel <= 2124 then
                Mon = "Peanut President"; Qdata = 1; Qname = "NutsIslandQuest"; NameMon = "Peanut President"
                PosQ = CFrame.new(-2104.3908691406, 38.104167938232, -10194.21875, 0, 0, -1, 0, 1, 0, 1, 0, 0)
                PosM = CFrame.new(-1859.35400390625, 38.10316848754883, -10422.4296875)
            elseif MyLevel >= 2125 and MyLevel <= 2149 then
                Mon = "Ice Cream Chef"; Qdata = 1; Qname = "IceCreamIslandQuest"; NameMon = "Ice Cream Chef"
                PosQ = CFrame.new(-820.64825439453, 65.819526672363, -10965.795898438, 0, 0, -1, 0, 1, 0, 1, 0, 0)
                PosM = CFrame.new(-872.24658203125, 65.81957244873047, -10919.95703125)
            elseif MyLevel >= 2150 and MyLevel <= 2199 then
                Mon = "Ice Cream Commander"; Qdata = 2; Qname = "IceCreamIslandQuest"; NameMon = "Ice Cream Commander"
                PosQ = CFrame.new(-820.64825439453, 65.819526672363, -10965.795898438, 0, 0, -1, 0, 1, 0, 1, 0, 0)
                PosM = CFrame.new(-558.06103515625, 112.04895782470703, -11290.7744140625)
            elseif MyLevel >= 2200 and MyLevel <= 2224 then
                Mon = "Cookie Crafter"; Qdata = 1; Qname = "CakeQuest1"; NameMon = "Cookie Crafter"
                PosQ = CFrame.new(-2021.32007, 37.7982254, -12028.7295, 0.957576931, -8.80302053e-08, 0.288177818, 6.9301187e-08, 1, 7.51931211e-08, -0.288177818, -5.2032135e-08, 0.957576931)
                PosM = CFrame.new(-2374.13671875, 37.79826354980469, -12125.30859375)
            elseif MyLevel >= 2225 and MyLevel <= 2249 then
                Mon = "Cake Guard"; Qdata = 2; Qname = "CakeQuest1"; NameMon = "Cake Guard"
                PosQ = CFrame.new(-2021.32007, 37.7982254, -12028.7295, 0.957576931, -8.80302053e-08, 0.288177818, 6.9301187e-08, 1, 7.51931211e-08, -0.288177818, -5.2032135e-08, 0.957576931)
                PosM = CFrame.new(-1598.3070068359375, 43.773197174072266, -12244.5810546875)
            elseif MyLevel >= 2250 and MyLevel <= 2274 then
                Mon = "Baking Staff"; Qdata = 1; Qname = "CakeQuest2"; NameMon = "Baking Staff"
                PosQ = CFrame.new(-1927.91602, 37.7981339, -12842.5391, -0.96804446, 4.22142143e-08, 0.250778586, 4.74911062e-08, 1, 1.49904711e-08, -0.250778586, 2.64211941e-08, -0.96804446)
                PosM = CFrame.new(-1887.8099365234375, 77.6185073852539, -12998.3505859375)
            elseif MyLevel >= 2275 and MyLevel <= 2299 then
                Mon = "Head Baker"; Qdata = 2; Qname = "CakeQuest2"; NameMon = "Head Baker"
                PosQ = CFrame.new(-1927.91602, 37.7981339, -12842.5391, -0.96804446, 4.22142143e-08, 0.250778586, 4.74911062e-08, 1, 1.49904711e-08, -0.250778586, 2.64211941e-08, -0.96804446)
                PosM = CFrame.new(-2216.188232421875, 82.884521484375, -12869.2939453125)
            elseif MyLevel >= 2300 and MyLevel <= 2324 then
                Mon = "Cocoa Warrior"; Qdata = 1; Qname = "ChocQuest1"; NameMon = "Cocoa Warrior"
                PosQ = CFrame.new(233.22836303710938, 29.876001358032227, -12201.2333984375)
                PosM = CFrame.new(-21.55328369140625, 80.57499694824219, -12352.3876953125)
            elseif MyLevel >= 2325 and MyLevel <= 2349 then
                Mon = "Chocolate Bar Battler"; Qdata = 2; Qname = "ChocQuest1"; NameMon = "Chocolate Bar Battler"
                PosQ = CFrame.new(233.22836303710938, 29.876001358032227, -12201.2333984375)
                PosM = CFrame.new(582.590576171875, 77.18809509277344, -12463.162109375)
            elseif MyLevel >= 2350 and MyLevel <= 2374 then
                Mon = "Sweet Thief"; Qdata = 1; Qname = "ChocQuest2"; NameMon = "Sweet Thief"
                PosQ = CFrame.new(150.5066375732422, 30.693693161010742, -12774.5029296875)
                PosM = CFrame.new(165.1884765625, 76.05885314941406, -12600.8369140625)
            elseif MyLevel >= 2375 and MyLevel <= 2399 then
                Mon = "Candy Rebel"; Qdata = 2; Qname = "ChocQuest2"; NameMon = "Candy Rebel"
                PosQ = CFrame.new(150.5066375732422, 30.693693161010742, -12774.5029296875)
                PosM = CFrame.new(134.86563110351562, 77.2476806640625, -12876.5478515625)
            elseif MyLevel >= 2400 and MyLevel <= 2424 then
                Mon = "Candy Pirate"; Qdata = 1; Qname = "CandyQuest1"; NameMon = "Candy Pirate"
                PosQ = CFrame.new(-1150.0400390625, 20.378934860229492, -14446.3349609375)
                PosM = CFrame.new(-1310.5003662109375, 26.016523361206055, -14562.404296875)
            elseif MyLevel >= 2425 and MyLevel <= 2449 then
                Mon = "Snow Demon"; Qdata = 2; Qname = "CandyQuest1"; NameMon = "Snow Demon"
                PosQ = CFrame.new(-1150.0400390625, 20.378934860229492, -14446.3349609375)
                PosM = CFrame.new(-880.2006225585938, 71.24776458740234, -14538.609375)
            elseif MyLevel >= 2450 and MyLevel <= 2474 then
                Mon = "Isle Outlaw"; Qdata = 1; Qname = "TikiQuest1"; NameMon = "Isle Outlaw"
                PosQ = CFrame.new(-16547.748046875, 61.13533401489258, -173.41360473632812)
                PosM = CFrame.new(-16442.814453125, 116.13899993896484, -264.4637756347656)
            elseif MyLevel >= 2475 and MyLevel <= 2499 then
                Mon = "Island Boy"; Qdata = 2; Qname = "TikiQuest1"; NameMon = "Island Boy"
                PosQ = CFrame.new(-16547.748046875, 61.13533401489258, -173.41360473632812)
                PosM = CFrame.new(-16901.26171875, 84.06756591796875, -192.88906860351562)
            elseif MyLevel >= 2500 and MyLevel <= 2524 then
                Mon = "Sun-kissed Warrior"; Qdata = 1; Qname = "TikiQuest2"; NameMon = "Sun-kissed Warrior"
                PosQ = CFrame.new(-16539.078125, 55.68632888793945, 1051.5738525390625)
                local reg = ScriptStorage.MobRegions["Sun-kissed Warrior"]
                PosM = (reg and reg[1]) or CFrame.new(-16641.6796875, 235.7825469970703, 1031.282958984375)
            elseif MyLevel >= 2525 and MyLevel <= 2549 then
                Mon = "Isle Champion"; Qdata = 2; Qname = "TikiQuest2"; NameMon = "Isle Champion"
                PosQ = CFrame.new(-16539.078125, 55.68632888793945, 1051.5738525390625)
                PosM = CFrame.new(-16641.6796875, 235.7825469970703, 1031.282958984375)
            elseif MyLevel >= 2550 and MyLevel <= 2574 then
                Mon = "Serpent Hunter"; Qdata = 1; Qname = "TikiQuest3"; NameMon = "Serpent Hunter"
                PosQ = CFrame.new(-16665.1914, 104.596405, 1579.69434)
                local reg = ScriptStorage.MobRegions["Serpent Hunter"]
                PosM = (reg and reg[1]) or CFrame.new(-16887.7305, 113.074638, 1629.97778)
            elseif MyLevel >= 2575 and MyLevel <= 2599 then
                Mon = "Skull Slayer"; Qdata = 2; Qname = "TikiQuest3"; NameMon = "Skull Slayer"
                PosQ = CFrame.new(-16665.1914, 104.596405, 1579.69434, 0.951068401, -0, -0.308980465, 0, 1, -0, 0.308980465, 0, 0.951068401)
                PosM = CFrame.new(-16887.7305, 113.074638, 1629.97778, -0.559032857, 1.2313353e-08, -0.829145491, 1.05618814e-09, 1, 1.41385428e-08, 0.829145491, 7.02817626e-09, -0.559032857)
            elseif MyLevel >= 2600 and MyLevel <= 2624 then
                Mon = "Reef Bandit"; Qdata = 1; Qname = "SubmergedQuest1"; NameMon = "Reef Bandit"
                PosQ = CFrame.new(10778.875, -2087.72437, 9265.18359, 0.934615612, -9.33109447e-08, -0.355659455, 9.17655143e-08, 1, -2.12154276e-08, 0.355659455, -1.28090019e-08, 0.934615612)
                PosM = CFrame.new(11019.1318, -2146.06812, 9342.3916, -0.719955266, -1.74275385e-08, 0.69402045, 5.76556367e-08, 1, 8.49211546e-08, -0.69402045, 1.01153624e-07, -0.719955266)
            elseif MyLevel >= 2625 and MyLevel <= 2649 then
                Mon = "Coral Pirate"; Qdata = 2; Qname = "SubmergedQuest1"; NameMon = "Coral Pirate"
                PosQ = CFrame.new(10778.875, -2087.72437, 9265.18359, 0.934615612, -9.33109447e-08, -0.355659455, 9.17655143e-08, 1, -2.12154276e-08, 0.355659455, -1.28090019e-08, 0.934615612)
                PosM = CFrame.new(10808.6006, -2030.36145, 9364.2334, -0.775185347, -0.0359364748, 0.6307109, 0.0615428537, 0.989336014, 0.132010356, -0.628728986, 0.141148239, -0.764707148)
            elseif MyLevel >= 2650 and MyLevel <= 2674 then
                Mon = "Sea Chanter"; Qdata = 1; Qname = "SubmergedQuest2"; NameMon = "Sea Chanter"
                PosQ = CFrame.new(10880.6855, -2086.20044, 10032.624, -0.321384728, 9.87648434e-08, -0.946948707, 7.13271007e-08, 1, 8.00902953e-08, 0.946948707, -4.18033075e-08, -0.321384728)
                PosM = CFrame.new(10671.2715, -2057.59155, 10047.2588)
            elseif MyLevel >= 2675 and MyLevel <= 2699 then
                Mon = "Ocean Prophet"; Qdata = 2; Qname = "SubmergedQuest2"; NameMon = "Ocean Prophet"
                PosQ = CFrame.new(10880.6855, -2086.20044, 10032.624, -0.321384728, 9.87648434e-08, -0.946948707, 7.13271007e-08, 1, 8.00902953e-08, 0.946948707, -4.18033075e-08, -0.321384728)
                PosM = CFrame.new(11008.5195, -2007.72839, 10223.0791, -0.688615739, 2.33523378e-09, -0.725126445, 2.99292546e-09, 1, 3.78221315e-10, 0.725126445, -1.90980032e-09, -0.688615739)
            elseif MyLevel >= 2700 and MyLevel <= 2724 then
                Mon = "High Disciple"; Qdata = 1; Qname = "SubmergedQuest3"; NameMon = "High Disciple"
                PosQ = CFrame.new(9640.08789, -1992.44507, 9613.65234, -0.957327187, 4.11991223e-08, 0.289006323, 1.5775445e-08, 1, -9.02985846e-08, -0.289006323, -8.18860855e-08, -0.957327187)
                PosM = CFrame.new(9750.41602, -1966.93884, 9753.36035, -0.749824047, 5.57797613e-08, -0.661637306, 2.03500754e-08, 1, 6.1243199e-08, 0.661637306, 3.24572511e-08, -0.749824047)
            elseif MyLevel >= 2725 then
                Mon = "Grand Devotee"; Qdata = 2; Qname = "SubmergedQuest3"; NameMon = "Grand Devotee"
                PosQ = CFrame.new(9640.08789, -1992.44507, 9613.65234, -0.957327187, 4.11991223e-08, 0.289006323, 1.5775445e-08, 1, -9.02985846e-08, -0.289006323, -8.18860855e-08, -0.957327187)
                PosM = CFrame.new(9611.70508, -1993.47119, 9882.68848, -0.591375351, 4.14332426e-08, -0.806396425, 4.73774868e-08, 1, 1.66361875e-08, 0.806396425, -2.83668058e-08, -0.591375351)
            end
        end
        if Mon == "" or not PosM then return nil end
        return {Mon = Mon, Qdata = Qdata, Qname = Qname, NameMon = NameMon, PosQ = PosQ, PosM = PosM}
    end
    task.spawn(function()
        while true do
            pcall(function()
                local gg = {}
                for _, container in next, {LocalPlayer.Backpack, LocalPlayer.Character} do
                    if container then
                        for _, v in next, container:GetChildren() do
                            if v.Name:find("Fruit") and v:IsA("Tool") then
                                local ori = v:GetAttribute("OriginalName") or v.Name
                                if not table.find(ScriptStorage.IgnoreStoreFruits, v.Name)
                                and not table.find(ScriptStorage.IgnoreStoreFruits, ori) then
                                    table.insert(gg, {tool = v, ori = ori})
                                end
                            end
                        end
                    end
                end
                if #gg > 0 then
                    local sf = {}
                    local ok, inv = pcall(function()
                        return Remotes.CommF_:InvokeServer("getInventoryFruits")
                    end)
                    if ok and type(inv) == "table" then
                        for _, _v in pairs(inv) do
                            if type(_v) == "table" and _v.Name then
                                sf[_v.Name] = true
                            end
                        end
                    end
                    for _, v in pairs(gg) do
                        if not sf[v.ori] then
                            pcall(function()
                                Remotes.CommF_:InvokeServer("StoreFruit", v.ori, v.tool)
                            end)
                            sf[v.ori] = true
                        end
                    end
                end
            end)
            pcall(function()
                Remotes.CommF_:InvokeServer("Cousin", "DLCBoxData")
            end)
            task.wait(1)
        end
    end)
    task.spawn(function()
        while task.wait(30) do
            pcall(function()
                if not Config.Items.AutoRandomFruit then return end
                local ok, inventoryFruits = pcall(function()
                    return Remotes.CommF_:InvokeServer("getInventoryFruits")
                end)
                if not ok or type(inventoryFruits) ~= "table" then return end
                local names = {}
                for _, fruitData in pairs(inventoryFruits) do
                    if fruitData and fruitData.Name then
                        table.insert(names, fruitData.Name)
                    end
                end
                if #names == 0 then return end
                local picked = names[math.random(1, #names)]
                table.insert(ScriptStorage.IgnoreStoreFruits, picked)
                Remotes.CommF_:InvokeServer("LoadFruit", picked)
            end)
        end
    end)
    FunctionsHandler.LevelFarm:RegisterMethod("Refresh", function()
        if _G.SeaTransitionActive then return nil end
        local lv = tonumber(ScriptStorage.PlayerData.Level) or 0
        if lv >= MaxLevel then return nil end
        return 4
    end)
    local lastRemoteQuest = 0
    local QuestRestartedAt = 0
    local function TryRemoteQuest(Q)
        local cfg = Config and Config.Configuration
        if cfg and cfg.QuestFromAnywhere == false then return false end
        if CaculateDistance(Q.PosQ) <= 60 then return false end
        if os.clock() - lastRemoteQuest < 6 then return false end
        lastRemoteQuest = os.clock()
        pcall(function() J.StartQuest(Q.Qname, Q.Qdata) end)
        task.wait(0.5)
        local a = GetActiveQuestName()
        if a ~= nil then return a == Q.Qname end
        local c = GetCurrentClaimQuest()
        return c == Q.NameMon or c == (Q.NameMon .. "s")
    end
    task.spawn(function()
        while task.wait(1) do
            pcall(function()
                if Config.Farm and Config.Farm.TaskLock ~= false then return end
                if FunctionsHandler.MeleesController.Initalized
                    and FunctionsHandler.MeleesController.Methods.Refresh:Call(true) then
                    FunctionsHandler.MeleesController.Methods.Start:Call()
                end
            end)
        end
    end)
    local function QuestDone()
        local ok, done = pcall(function()
            local q = game.Players.LocalPlayer.PlayerGui.Main.Quest
            if not q.Visible then return false end
            local a, b = q.Container.QuestTitle.Title.Text:match("%((%d+)/(%d+)%)")
            return a ~= nil and tonumber(a) >= tonumber(b)
        end)
        return ok and done == true
    end
    FunctionsHandler.LevelFarm:RegisterMethod("Start", function(h)
        local currentLevel = ScriptStorage.PlayerData.Level or 0
        if currentLevel >= 700 and SeaIndex == 1 then return end
        if h == 2 then
            if SeaIndex == 1 then
                local loc = LocalPlayer:GetAttribute("CurrentLocation")
                if not loc or (loc ~= "Skylands" and loc ~= "Upper Skylands") then
                    TweenController.Create(CFrame.new(-7894, 5547, -380))
                    task.wait(1)
                    return
                end
            end
            SetTask("MainTask", "Level Farm | Shanda | Upper Skylands")
            local foundMob = false
            for _, folder in ipairs({workspace.Enemies, game.ReplicatedStorage}) do
                for _, v2 in ipairs(folder:GetChildren()) do
                    if v2.Name == "Shanda" and v2:IsA("Model") then
                        local hum = v2:FindFirstChildOfClass("Humanoid")
                        if hum and hum.Health > 0 then
                            foundMob = true
                            SetTask("SubTask", "⚔️ Attacking Shanda")
                            CombatController.Attack("Shanda")
                            break
                        end
                    end
                end
                if foundMob then break end
            end
            if not foundMob then
                local spawnFolder = game.ReplicatedStorage:FindFirstChild("FortBuilderReplicatedSpawnPositionsFolder")
                local n = spawnFolder and spawnFolder:FindFirstChild("Shanda")
                if n then
                    TweenController.Create(n:GetPivot() + Vector3.new(0, 25, 0))
                else
                    TweenController.Create(CFrame.new(-7783, 5576, -519))
                end
            end
        elseif h == 3 then
            if SeaIndex == 1 then
                local loc = LocalPlayer:GetAttribute("CurrentLocation")
                if not loc or (loc ~= "Skylands" and loc ~= "Upper Skylands") then
                    TweenController.Create(CFrame.new(-4650, 872, -1775))
                    task.wait(1.5)
                    return
                end
            end
            SetTask("MainTask", "Level Farm | God's Guard | Skylands")
            local foundMob = false
            for _, folder in ipairs({workspace.Enemies, game.ReplicatedStorage}) do
                for _, v2 in ipairs(folder:GetChildren()) do
                    if v2.Name == "God's Guard" and v2:IsA("Model") then
                        local hum = v2:FindFirstChildOfClass("Humanoid")
                        if hum and hum.Health > 0 then
                            foundMob = true
                            SetTask("SubTask", "⚔️ Attacking God's Guard")
                            CombatController.Attack("God's Guard")
                            break
                        end
                    end
                end
                if foundMob then break end
            end
            if not foundMob then
                local spawnFolder = game.ReplicatedStorage:FindFirstChild("FortBuilderReplicatedSpawnPositionsFolder")
                local n = spawnFolder and spawnFolder:FindFirstChild("God's Guard")
                if n then
                    TweenController.Create(n:GetPivot() + Vector3.new(0, 25, 0))
                end
            end
        else
            local Q = ManualLevelLookup()
            do
                local okLock = false
                if LevelFarmLockQ and os.clock() - LevelFarmLockAt < 180 then
                    local an = GetActiveQuestName()
                    if an and an == LevelFarmLockQ.Qname then okLock = true end
                end
                if okLock then
                    Q = LevelFarmLockQ
                else
                    LevelFarmLockQ = nil
                    local an = GetActiveQuestName()
                    if Q and an and an == Q.Qname then
                        LevelFarmLockQ, LevelFarmLockAt = Q, os.clock()
                    end
                end
            end
            if not Q then
                Report("LevelFarm: ManualLevelLookup không tìm được mốc (lv="
                    .. tostring(currentLevel) .. ", sea=" .. tostring(SeaIndex) .. ")")
                return
            end
            SetTask("SubTask", "📋 " .. Q.NameMon .. " | Quest: " .. Q.Mon)
            local activeQuestName = GetActiveQuestName()
            if activeQuestName ~= nil then
                if activeQuestName ~= false then
                    if activeQuestName ~= Q.Qname then return J.AbandonQuest() end
                else
                    if not Q.PosQ then return end
                    if TryRemoteQuest(Q) then return end
                    SetTask("SubTask", "Quest NPC cách " .. math.floor(CaculateDistance(Q.PosQ)) .. " studs")
                    TweenController.Create(Q.PosQ + Vector3.new(0, 5, 3))
                    SetTask("MainTask", "Level Farm | " .. Q.Mon .. " | Nhận Quest")
                    if CaculateDistance(Q.PosQ) > 10 then return end
                    task.wait(0.5)
                    LevelFarmTTL = 0
                    J.StartQuest(Q.Qname, Q.Qdata)
                    task.wait(0.3)
                end
            else
                CurrentClaimQuest1 = GetCurrentClaimQuest()
                if CurrentClaimQuest1 then
                    if CurrentClaimQuest1 ~= Q.NameMon and CurrentClaimQuest1 ~= (Q.NameMon .. "s") then
                        return J.AbandonQuest()
                    end
                else
                    if not Q.PosQ then return end
                    if TryRemoteQuest(Q) then return end
                    SetTask("SubTask", "Quest NPC cách " .. math.floor(CaculateDistance(Q.PosQ)) .. " studs")
                    TweenController.Create(Q.PosQ + Vector3.new(0, 5, 3))
                    SetTask("MainTask", "Level Farm | " .. Q.Mon .. " | Nhận Quest")
                    if CaculateDistance(Q.PosQ) > 10 then return end
                    task.wait(0.5)
                    LevelFarmTTL = 0
                    J.StartQuest(Q.Qname, Q.Qdata)
                    task.wait(0.3)
                end
            end
            local qd = math.huge
            pcall(function()
                local qp = typeof(Q.PosQ) == "CFrame" and Q.PosQ.Position or Q.PosQ
                local mp = typeof(Q.PosM) == "CFrame" and Q.PosM.Position or Q.PosM
                qd = (qp - mp).Magnitude
            end)
            local maxd = (Config and Config.Configuration and Config.Configuration.QuestReturnMaxDist) or 600
            if Q.PosQ and (qd <= maxd or qd == math.huge)
                and os.clock() - QuestRestartedAt > 5
                and QuestDone() then
                SetTask("MainTask", "Level Farm | " .. Q.Mon .. " | Xong quest, quay lại nhận")
                TweenController.Create(Q.PosQ + Vector3.new(0, 5, 3))
                if CaculateDistance(Q.PosQ) > 10 then return end
                task.wait(0.5)
                J.AbandonQuest()
                task.wait(0.3)
                LevelFarmTTL = 0
                J.StartQuest(Q.Qname, Q.Qdata)
                QuestRestartedAt = os.clock()
                LevelFarmLockQ = nil
                task.wait(0.3)
                return
            end
            if Q.PosM then
                PosMon = typeof(Q.PosM) == "CFrame" and Q.PosM.p or Q.PosM
                PosMonTime = os.clock()
            end
            Mon = Q.Mon
            PosMonActive, PosMonTime = true, os.clock()
            pcall(CombatController.Attack, Q.Mon)
            PosMonActive = false
        end
    end)
    FunctionsHandler.LocalPlayerController:RegisterMethod("EquipTool", function(h)
        if not Humanoid then return end
        local bp = LocalPlayer:FindFirstChild("Backpack")
        if not bp then return end
        for _, X in pairs(bp:GetChildren()) do
            if X:IsA('Tool') and X.Name ~= "Tool" and (X.Name == tostring(h) or X.ToolTip == h) then
                LocalPlayer.Character:WaitForChild('Humanoid'):EquipTool(X)
            end
        end
    end)
    FunctionsHandler.LocalPlayerController:RegisterMethod('ToggleAbilities', function(h, X)
        if h == 'Buso' then
            if LocalPlayer:HasTag('Buso') and not X or X then Remotes.CommF_:InvokeServer('Buso') end
        elseif h == "Observation" then
        end
    end)
    FunctionsHandler.LocalPlayerController:RegisterMethod('ConfigurationAbilitiesToggle', function()
        FunctionsHandler.LocalPlayerController.Methods.ToggleAbilities:Call('Buso', SCRIPT_CONFIG.BUSO)
        FunctionsHandler.LocalPlayerController.Methods.ToggleAbilities:Call('Observation', SCRIPT_CONFIG.OBSERVATION)
    end)
    print(3)
    FunctionsHandler.Saber:RegisterMethod('Refresh', function()
        if not Config.Items.Saber then return end
        if ScriptStorage.Backpack.Saber then return end
        if ScriptStorage.PlayerData.Level < 200 then return end
        local X = Remotes.CommF_:InvokeServer('ProQuestProgress')
        local h
        for _, w in pairs(X.Plates) do if w == false then h = 1 end end
        if not h then
            if not X.UsedTorch then h = 2
            elseif not X.UsedCup then h = 3
            elseif not X.TalkedSon then h = 4
            elseif not X.KilledMob then h = 5
            elseif not X.UsedRelic then h = 6
            elseif not X.KilledShanks and ScriptStorage.Enemies["Saber Expert"] then h = 7 end
        end
        FunctionsHandler.Saber:Set("CurrentProgressLevel", h)
        FunctionsHandler.Saber:Set('LastestRefreshSenque', os.time())
        return h
    end)
    FunctionsHandler.Saber:RegisterMethod('GetQuestplates', function()
        local h = FunctionsHandler.Saber:Get("QuestplatesCache")
        if h then return h end
        local h = Services.Workspace.Map.Jungle
        local X = {}
        table.foreach(h.QuestPlates:GetChildren(), function(h, w) h = w:FindFirstChild("Button") and table.insert(X, w) end)
        FunctionsHandler.Saber:Set('QuestplatesCache', X)
        return X
    end)
    FunctionsHandler.Saber:RegisterMethod('Start', function()
        local h, X = FunctionsHandler.Saber:Get("CurrentProgressLevel"), FunctionsHandler.Saber:Get('LastestRefreshSenque')
        if not h then
            FunctionsHandler.Saber.Methods.Refresh:Call()
            return FunctionsHandler.Saber.Methods.Start:Call()
        elseif h == 0 then
        elseif os.time() - X > 60 then
            FunctionsHandler.Saber.Methods.Refresh:Call()
            return FunctionsHandler.Saber.Methods.Start:Call()
        else
            if h == 1 then
                local X = FunctionsHandler.Saber.Methods.GetQuestplates:Call()
                for w, D in pairs(X) do
                    SetTask('MainTask', "Saber Quest | Quest Plates | Touching " .. w .. "/5")
                    while CaculateDistance(D.Button.CFrame) > 20 do
                        task.wait()
                        TweenController.Create(D.Button.CFrame)
                    end
                    task.wait(1)
                end
            elseif h == 2 then
                SetTask('MainTask', 'Saber Quest | Torch Puzzle | Using Torch')
                Remotes.CommF_:InvokeServer("ProQuestProgress", 'GetTorch')
                task.wait(1)
                Remotes.CommF_:InvokeServer('ProQuestProgress', "DestroyTorch")
            elseif h == 3 then
                SetTask('MainTask', "Saber Quest | Sick Man | Helping with Cup")
                Remotes.CommF_:InvokeServer('ProQuestProgress', "GetCup")
                if ScriptStorage.Tools.Cup then
                    FunctionsHandler.LocalPlayerController.Methods.EquipTool:Call('Cup')
                    task.wait(1)
                    Remotes.CommF_:InvokeServer("ProQuestProgress", 'FillCup', LocalPlayer.Character.Cup)
                end
                Remotes.CommF_:InvokeServer("ProQuestProgress", 'SickMan')
            elseif h == 4 then
                SetTask('MainTask', 'Saber Quest | Rich Son | Getting Information')
                Remotes.CommF_:InvokeServer('ProQuestProgress', 'RichSon')
            elseif h == 5 then
                SetTask("MainTask", "Saber Quest | Mob Leader | Defeating Boss")
                CombatController.Attack('Mob Leader')
            elseif h == 6 then
                SetTask("MainTask", 'Saber Quest | Relic | Placing at Location')
                Remotes.CommF_:InvokeServer('ProQuestProgress', 'RichSon')
                Remotes.CommF_:InvokeServer("ProQuestProgress", "PlaceRelic")
            elseif h == 7 then
                SetTask('MainTask', "Saber Quest | Saber Expert | Final Battle")
                CombatController.Attack("Saber Expert")
            end
        end
    end)
    Remotes.RefreshQuestPro.OnClientEvent:Connect(FunctionsHandler.Saber.Methods.Refresh.Callback)
    FunctionsHandler.SecondSeaPuzzle:RegisterMethod('Refresh', function()
        if ScriptStorage.PlayerData.Level < 700 or SeaIndex ~= 1 then return end
        if FunctionsHandler.SecondSeaPuzzle:Get('IsCompleted') then return end
        local k = Remotes.CommF_:InvokeServer('DressrosaQuestProgress')
        if not k.TalkedDetective then Result = 1
        elseif not k.KilledIceBoss then Result = 2
        else FunctionsHandler.SecondSeaPuzzle:Set("IsCompleted", true) end
        FunctionsHandler.SecondSeaPuzzle:Set("CurrentProgressLevel", Result)
        FunctionsHandler.SecondSeaPuzzle:Set('LastestRefreshSenque', os.time())
        return Result
    end)
    FunctionsHandler.SecondSeaPuzzle:RegisterMethod("Start", function()
        local k, h = FunctionsHandler.SecondSeaPuzzle:Get('CurrentProgressLevel'), FunctionsHandler.SecondSeaPuzzle:Get('LastestRefreshSenque')
        FunctionsHandler.SecondSeaPuzzle:Set('CurrentProgressLevel', nil)
        if not k then
            FunctionsHandler.SecondSeaPuzzle.Methods.Refresh:Call()
            return FunctionsHandler.SecondSeaPuzzle.Methods.Start:Call()
        elseif k == 1 then
            SetTask('SubTask', '🧩 Sea2: Talk to Detective')
            SetTask('MainTask', "Auto Second Sea - Talk To Detective")
            Remotes.CommF_:InvokeServer('DressrosaQuestProgress', 'Detective')
            Remotes.CommF_:InvokeServer("DressrosaQuestProgress", "Detective")
            task.wait(1)
            Remotes.CommF_:InvokeServer('DressrosaQuestProgress', 'UseKey')
        elseif k == 2 then
            SetTask('SubTask', '🧩 Sea2: Defeat Ice Admiral')
            Remotes.CommF_:InvokeServer("DressrosaQuestProgress", "Detective")
            Remotes.CommF_:InvokeServer('DressrosaQuestProgress', 'Detective')
            task.wait(1)
            Remotes.CommF_:InvokeServer('DressrosaQuestProgress', 'UseKey')
            SetTask("MainTask", "Auto Second Sea - Defeating Ice Admiral")
            CombatController.Attack("Ice Admiral")
            Remotes.CommF_:InvokeServer('TravelDressrosa')
        end
    end)
    FunctionsHandler.ColosseumPuzzle:RegisterMethod("Refresh", function()
        if SeaIndex ~= 2 then return end
        if ScriptStorage.PlayerData.Level < 850 or ScriptStorage.Backpack['Warrior Helmet'] then return end
        local k = Remotes.CommF_:InvokeServer("BartiloQuestProgress")
        if not k.KilledBandits then Result = 1
        elseif not k.KilledSpring then
            if ScriptStorage.Enemies.Jeremy then Result = 2 end
        elseif not k.DidPlates then Result = 3 end
        FunctionsHandler.ColosseumPuzzle:Set("CurrentProgressLevel", Result)
        FunctionsHandler.ColosseumPuzzle:Set("LastestRefreshSenque", os.time())
        return Result
    end)
    FunctionsHandler.ColosseumPuzzle:RegisterMethod('Start', function()
        local k, h = FunctionsHandler.ColosseumPuzzle:Get("CurrentProgressLevel"), FunctionsHandler.ColosseumPuzzle:Get("LastestRefreshSenque")
        FunctionsHandler.ColosseumPuzzle:Set("CurrentProgressLevel", nil)
        if not k then
            FunctionsHandler.ColosseumPuzzle.Methods.Refresh:Call()
            return FunctionsHandler.ColosseumPuzzle.Methods.Start:Call()
        elseif k == 1 then
            SetTask("MainTask", 'Auto Bartilo Quest - Defeating 50x Swan Pirate')
            local h, X = J:GetCurrentClaimQuest()
            if h then
                if not string.find(X, '50') then J.AbandonQuest()
                else CombatController.Attack("Swan Pirate") end
            else
                J.StartQuest('BartiloQuest', 1)
            end
        elseif k == 2 then
            SetTask('MainTask', "Auto Bartilo Quest - Defeating Jeremy")
            CombatController.Attack("Jeremy")
        elseif k == 3 then
            SetTask("MainTask", 'Auto Bartilo Quest - Doing Puzzle')
            if CaculateDistance(CFrame.new(-1837.46155, 44.2921753, 1656.1987, 0.999881566, -1.03885048e-22, -0.0153914848, 1.07805858e-22, 1, 2.53909284e-22, 0.0153914848, -2.55538502e-22, 0.999881566)) > 10 then
                alert("tween to")
                TweenController.Create(CFrame.new(-1837.46155, 44.2921753, 1656.1987, 0.999881566, -1.03885048e-22, -0.0153914848, 1.07805858e-22, 1, 2.53909284e-22, 0.0153914848, -2.55538502e-22, 0.999881566))
            else
                LocalPlayer = game.Players.LocalPlayer
                LocalPlayer.Character.HumanoidRootPart.CFrame = CFrame.new(-1836.0, 11, 1714)
                alert("1")
                task.wait(.5)
                LocalPlayer.Character.HumanoidRootPart.CFrame = CFrame.new(-1850.49329, 13.1789551, 1750.89685)
                alert('2')
                task.wait(1)
                LocalPlayer.Character.HumanoidRootPart.CFrame = CFrame.new(-1858.87305, 19.3777466, 1712.01807)
                alert("3")
                task.wait(1)
                LocalPlayer.Character.HumanoidRootPart.CFrame = CFrame.new(-1803.94324, 16.5789185, 1750.89685)
                task.wait(1)
                alert("4")
                LocalPlayer.Character.HumanoidRootPart.CFrame = CFrame.new(-1858.55835, 16.8604317, 1724.79541)
                task.wait(1)
                alert('5')
                LocalPlayer.Character.HumanoidRootPart.CFrame = CFrame.new(-1869.54224, 15.987854, 1681.00659)
                task.wait(1)
                alert("6")
                LocalPlayer.Character.HumanoidRootPart.CFrame = CFrame.new(-1800.0979, 16.4978027, 1684.52368)
                task.wait(1)
                alert("7")
                LocalPlayer.Character.HumanoidRootPart.CFrame = CFrame.new(-1819.26343, 14.795166, 1717.90625)
                task.wait(1)
                alert("8")
                LocalPlayer.Character.HumanoidRootPart.CFrame = CFrame.new(-1813.51843, 14.8604736, 1724.79541)
            end
        end
    end)
    FunctionsHandler.EvoRace:RegisterMethod("Refresh", function()
        if not Config.Items.RaceV2 then return end
        if SeaIndex ~= 2 then return end
        if getsenv(game.ReplicatedStorage.GuideModule)._G.ServerData.ExpBoost ~= 0 or ScriptStorage.PlayerData.Level < 900 or ScriptStorage.PlayerData.Beli < 1000000 or ScriptStorage.PlayerData.RaceLevel ~= 1 then return end
        return true
    end)
    FunctionsHandler.EvoRace:RegisterMethod('Start', function()
        Remotes.CommF_:InvokeServer('Alchemist', "1")
        Remotes.CommF_:InvokeServer('Alchemist', '2')
        for k = 1, 2, 1 do
            SetTask('SubTask', '🌈 Collecting Flower ' .. k .. ' for Race V2')
            local h = ScriptStorage.Tools["Flower " .. k]
            local X = Services.Workspace:FindFirstChild('Flower' .. k)
            if not h then
                if X and X.Transparency == 0 then
                    SetTask('MainTask', 'Auto Race V2 - Collecting Flower ' .. k)
                    local flowerTimeout = tick()
                    while not ScriptStorage.Tools["Flower " .. k] do
                        task.wait(0.1)
                        TweenController.Create(X.CFrame + Vector3.new(0, 1, 0))
                        pcall(function()
                            local cd = X:FindFirstChildOfClass("ClickDetector")
                                or X:FindFirstChild("ClickDetector", true)
                            if cd then fireclickdetector(cd) end
                        end)
                        pcall(function()
                            local hrp = LocalPlayer.Character
                                and LocalPlayer.Character:FindFirstChild("HumanoidRootPart")
                            if hrp then firetouchinterest(hrp, X, 0) end
                        end)
                        if tick() - flowerTimeout > 30 then break end
                    end
                end
            end
        end
        if not ScriptStorage.Tools['Flower 3'] then
            SetTask('SubTask', '🌈 Farming Swan Pirate for Flower 3')
            SetTask('MainTask', 'Auto Race V2 - Collecting Flower ' .. 3)
            CombatController.Attack('Swan Pirate')
        else
            SetTask('SubTask', '🌈 Race V2 completed, idling...')
            SetTask("MainTask", 'Auto Race V2 - Idling')
            if LocalPlayer.Character.HumanoidRootPart.CFrame.Y < 50000 then
                TweenController.Create(LocalPlayer.Character.HumanoidRootPart.CFrame + Vector3.new(0, 50, 0))
            end
            Remotes.CommF_:InvokeServer("Alchemist", "3")
            RefreshRace()
        end
    end)
    local _raceAwakenState = {
        humanStage = 0,
        minkChestsDone = 0,
    }
    local HUMAN_V3_WAIT_CF = {
        [0] = CFrame.new(2333.209228515625, 449.2427062988281, 699.5128784179688),
        [1] = CFrame.new(-1713.5589599609375, 198.99554443359375, -104.31584167480469),
        [2] = CFrame.new(-2148.7568359375, 73.27831268310547, -4304.4130859375),
    }
    local HUMAN_V3_BOSS_NAME = {[0] = "Jeremy", [1] = "Diamond", [2] = "Orbitus"}
    local function _fightWorldBossV3(bossName, waitCF)
        local live = ScriptStorage.Enemies[bossName]
        if not live then
            SetTask("SubTask", "Race Awakening | Chờ " .. bossName .. " — di chuyển tới điểm hẹn")
            if waitCF then TweenController.Create(waitCF) end
            return false
        end
        local hum = live:FindFirstChildOfClass("Humanoid")
        local hrp = live:FindFirstChild("HumanoidRootPart")
        if hum and hrp and hum.Health > 0 then
            SetTask("MainTask", "Race Awakening | Fighting " .. bossName)
            TweenController.Create(hrp.CFrame + Vector3.new(0, 30, 0))
            if not LocalPlayer.Character:FindFirstChild("HasBuso") then
                pcall(function() Remotes.CommF_:InvokeServer("Buso") end)
            end
            CombatController.Attack(bossName)
            return false
        end
        return true
    end
    FunctionsHandler.RaceAwakening:RegisterMethod("Refresh", function()
        if not Config.Items.AutoRaceV3 then return nil end
        local data = LocalPlayer:FindFirstChild("Data")
        if not data or not data:FindFirstChild("Race") then return nil end
        if data.Race:FindFirstChild("Evolved") then return nil end
        local raceVal = data.Race.Value
        if raceVal ~= "Human" and raceVal ~= "Fishman" and raceVal ~= "Rabbit" then return nil end
        if (ScriptStorage.PlayerData.Level or 0) < 1400 then return nil end
        if (ScriptStorage.PlayerData.Beli or 0) < 2000000 then return nil end
        local wOk = pcall(function() return Remotes.CommF_:InvokeServer("Wenlocktoad", "3") end)
        local wResult = wOk and Remotes.CommF_:InvokeServer("Wenlocktoad", "3") or nil
        if wResult == -2 then return nil end
        local tOk, tResult = pcall(function() return Remotes.CommF_:InvokeServer("TalkTrevor", "1") end)
        if not tOk or tResult ~= 0 then return nil end
        return true
    end)
    FunctionsHandler.RaceAwakening:RegisterMethod("Start", function()
        local data = LocalPlayer:FindFirstChild("Data")
        if not data or not data:FindFirstChild("Race") then return end
        local race = data.Race.Value
        local check = Remotes.CommF_:InvokeServer("Wenlocktoad", "1")
        if check == 0 then
            SetTask("MainTask", "Race Awakening | Bắt đầu quest (Wenlocktoad)")
            Remotes.CommF_:InvokeServer("Wenlocktoad", "2")
            return
        elseif check == 2 then
            SetTask("MainTask", "Race Awakening | Đủ điều kiện — claim!")
            Remotes.CommF_:InvokeServer("Wenlocktoad", "3")
            return
        elseif check ~= 1 then
            return
        end
        if race == "Human" then
            local stage = _raceAwakenState.humanStage
            if stage >= 3 then
                SetTask("MainTask", "Race Awakening | Hoàn thành 3 boss — claim!")
                Remotes.CommF_:InvokeServer("Wenlocktoad", "3")
                _raceAwakenState.humanStage = 0
                return
            end
            local bossName = HUMAN_V3_BOSS_NAME[stage]
            SetTask("SubTask", "Race Awakening | " .. (stage + 1) .. "/3 " .. bossName)
            if _fightWorldBossV3(bossName, HUMAN_V3_WAIT_CF[stage]) then
                _raceAwakenState.humanStage = stage + 1
            end
        elseif race == "Rabbit" then
            local chestFolder = workspace:FindFirstChild("ChestModels")
            if not chestFolder then
                SetTask("SubTask", "Race Awakening | Mink: không tìm thấy ChestModels")
                return
            end
            if _raceAwakenState.minkChestsDone >= 30 then
                SetTask("MainTask", "Race Awakening | Mink: đủ 30 rương — claim!")
                Remotes.CommF_:InvokeServer("Wenlocktoad", "3")
                return
            end
            local chests = chestFolder:GetChildren()
            local idx = _raceAwakenState.minkChestsDone + 1
            local chest = chests[idx]
            if chest and chest:FindFirstChild("WorldPivot") then
                SetTask("MainTask", "Race Awakening | Mink: rương " .. idx .. "/30")
                TweenController.Create(chest.WorldPivot.Position)
                if CaculateDistance(chest.WorldPivot.Position) < 10 then
                    _raceAwakenState.minkChestsDone = _raceAwakenState.minkChestsDone + 1
                end
            else
                SetTask("SubTask", "Race Awakening | Mink: hết rương khả dụng (" .. #chests .. " tổng)")
            end
        elseif race == "Fishman" then
            SetTask("MainTask", "Race Awakening | Fishman: farm Sea Beast")
            local seaBeasts = Services.Workspace:FindFirstChild("SeaBeasts")
            if not seaBeasts then
                SetTask("SubTask", "⚠️ Không tìm thấy workspace.SeaBeasts — hop thử")
                Hop()
                return
            end
            pcall(function() Remotes.CommF_:InvokeServer("BuyFishmanKarate") end)
            local target = nil
            for _, beast in pairs(seaBeasts:GetChildren()) do
                local h = beast:FindFirstChild("Health")
                local hrp = beast:FindFirstChild("HumanoidRootPart")
                if h and hrp and h.Value > 0 then target = beast break end
            end
            if not target then
                SetTask("SubTask", "Fishman | Chưa thấy Sea Beast, đợi spawn...")
                task.wait(3)
                return
            end
            TweenController.Create(target.HumanoidRootPart.CFrame * CFrame.new(0, 3, 0))
            if CaculateDistance(target.HumanoidRootPart.CFrame) < 15 then
                pcall(function()
                    FunctionsHandler.LocalPlayerController.Methods.EquipTool:Call("Fishman Karate")
                end)
                SetTask("SubTask", "Fishman | Đang đánh Sea Beast (skill Z/X/C)")
                pcall(function()
                    Services.VirtualInputManager:SendKeyEvent(true, "Z", false, game)
                    task.wait(0.3)
                    Services.VirtualInputManager:SendKeyEvent(false, "Z", false, game)
                end)
            end
        end
    end)
    local function ConfirmBossDead(bossName)
        for _ = 1, 6 do
            task.wait(0.3)
            local stillThere = ScriptStorage.Enemies[bossName]
            if stillThere and stillThere:FindFirstChild("Humanoid") and stillThere.Humanoid.Health > 0 then
                return false
            end
        end
        return true
    end
    FunctionsHandler.BossesTask:RegisterMethod("Refresh", function()
        local k
        for _, h in pairs(BossesOrder) do
            if Config.BossWeapons[h] ~= false then
                local X = BossesOrderLevel[h]
                if ScriptStorage.PlayerData.Level >= X then
                    local X = ScriptStorage.Enemies[h]
                    if X and X:FindFirstChild("Humanoid") and X.Humanoid.Health > 0 then k = X end
                end
            end
        end
        if k and (CaculateDistance(k.HumanoidRootPart.CFrame) < (SeaIndex == 2 and 3000 or 5000) or BossesOrderWL[tostring(k)] or ScriptStorage.PlayerData.Level == MaxLevel) then
            return k
        end
    end)
    FunctionsHandler.BossesTask:RegisterMethod('Start', function(k)
        if k then
            SetTask("MainTask", "Auto Farm Boss - Defeating " .. k.Name)
            SetTask('SubTask', '👑 Boss: ' .. k.Name .. ' | HP: ' .. math.floor(k.Humanoid.Health / k.Humanoid.MaxHealth * 100) .. '%')
            CombatController.Attack(tostring(k), null, null, function() SpecialItems = nil end)
            SpecialItems = nil
            pcall(function()
                if k.Parent == nil or (k:FindFirstChild("Humanoid") and k.Humanoid.Health <= 0) then
                    if ConfirmBossDead(k.Name) then
                        SetTask('SubTask', '✅ Đã hạ ' .. k.Name .. ' — reset về farm level')
                        local hum = LocalPlayer.Character and LocalPlayer.Character:FindFirstChildOfClass("Humanoid")
                        if hum then
                            hum.Health = 0
                            LocalPlayer.CharacterAdded:Wait()
                        end
                    else
                        SetTask('SubTask', k.Name .. ' đang chuyển phase — tiếp tục đánh')
                    end
                end
            end)
        end
    end)
    FunctionsHandler.SpecialBossesTask:RegisterMethod('Refresh', function()
        local k
        for h, X in pairs(SpecialBossesOrder) do
            if Config.BossWeapons[h] ~= false and ScriptStorage.PlayerData.Level >= X then
                local X = ScriptStorage.Enemies[h]
                if X and X:FindFirstChild('Humanoid') and X.Humanoid.Health > 0 then k = X end
            end
        end
        return k
    end)
    FunctionsHandler.SpecialBossesTask:RegisterMethod('Start', function(k)
        if FunctionsHandler.RaidController.Methods.GetCurrentRaidIsland:Call() then
            pcall(function() LocalPlayer.Character.Humanoid.Health = 0 end)
        end
        if k then
            SetTask('MainTask', "Auto Farm Boss - Defeating " .. k.Name)
            SetTask('SubTask', '👾 Special Boss: ' .. k.Name)
            CombatController.Attack(tostring(k))
            pcall(function()
                if k.Parent == nil or (k:FindFirstChild("Humanoid") and k.Humanoid.Health <= 0) then
                    if ConfirmBossDead(k.Name) then
                        SetTask('SubTask', '✅ Đã hạ ' .. k.Name .. ' — reset về farm level')
                        local hum = LocalPlayer.Character and LocalPlayer.Character:FindFirstChildOfClass("Humanoid")
                        if hum then
                            hum.Health = 0
                            LocalPlayer.CharacterAdded:Wait()
                        end
                    else
                        SetTask('SubTask', k.Name .. ' đang chuyển phase — tiếp tục đánh')
                    end
                end
            end)
        end
    end)
    local function getInventoryFruits()
        local fruits = {}
        local inventory = require(ReplicatedStorage.ItemConfig):GetItems(ReplicatedStorage.ItemConfig.KEYS.QUANTITY)
        for _, item in pairs(inventory) do
            if item.Value and item.Value > 0 then
                local _, data = pcall(function()
                    return ReplicatedStorage.FruitInfo.List[item.ItemId]
                end)
                if data then
                    local name = data.Display.Name or item.ItemId
                    local rarity = data.Rarity and data.Rarity.Name or "Unknown"
                    local value = data.Price or 0
                    table.insert(fruits, {Name = name, Rarity = rarity, Value = value})
                end
            end
        end
        return fruits
    end
    local function PickFruitToSpend()
        local ok, fruits = pcall(getInventoryFruits)
        if not ok or not fruits or #fruits == 0 then return nil end
        local pool = {}
        for _, f in ipairs(fruits) do
            if f.Rarity == "Common" or f.Rarity == "Uncommon" or f.Rarity == "Rare" then
                table.insert(pool, f)
            end
        end
        if #pool == 0 then return nil end
        table.sort(pool, function(a, b) return (a.Value or 0) < (b.Value or 0) end)
        return pool[1]
    end
    local SwordBossList = {
        {sword = "Shark Saw",       boss = "The Saw",              sea = 1, level = 100},
        {sword = "Wardens Sword",   boss = "Chief Warden",         sea = 1, level = 100},
        {sword = "Pole (1st Form)", boss = "Thunder God",          sea = 1, level = 100},
        {sword = "Gravity Blade",   boss = "Orbitus",               sea = 2, level = 800},
        {sword = "Longsword",       boss = "Diamond",               sea = 2, level = 800},
        {sword = "Rengoku",         boss = "Awakened Ice Admiral",  sea = 2, level = 800},
        {sword = "Flail",           boss = "Smoke Admiral",         sea = 2, level = 0},
        {sword = "Twin Hooks",      boss = "Captain Elephant",      sea = 3, level = 0},
    }
    local HIDDEN_KEY_CF  = CFrame.new(6572.29248, 295.712677, -6966.09961)
    local LIBRARY_KEY_CF = CFrame.new(6377.12549, 296.634735, -6843.76025)
    local swordSkipUntil = {}
    FunctionsHandler.SwordBossTask:RegisterMethod("Refresh", function()
        local function swordOn(name) return Config.Items.BuyAllSword or Config.Sword[name] end
        for _, sw in ipairs(SwordBossList) do
            if swordOn(sw.sword) and not CheckItem(sw.sword)
                and os.clock() >= (swordSkipUntil[sw.boss] or 0)
                and SeaIndex == sw.sea and (ScriptStorage.PlayerData.Level or 0) >= sw.level then
                local boss = ScriptStorage.Enemies[sw.boss]
                if boss and boss:FindFirstChild("Humanoid") and boss.Humanoid.Health > 0 then
                    return sw
                end
            end
        end
        if swordOn("Rengoku") and not CheckItem("Rengoku") and SeaIndex == 2 then
            if CheckItem("Hidden Key") or CheckItem("Library Key") then
                return {sword = "Rengoku", useKey = true}
            end
        end
        return nil
    end)
    FunctionsHandler.SwordBossTask:RegisterMethod("Start", function(sw)
        if not sw then return end
        if sw.useKey then
            local keyName = CheckItem("Hidden Key") and "Hidden Key" or "Library Key"
            local cf = keyName == "Hidden Key" and HIDDEN_KEY_CF or LIBRARY_KEY_CF
            SetTask("MainTask", "Sword Boss | Dùng " .. keyName .. " mở Rengoku")
            TweenController.Create(cf)
            if CaculateDistance(cf) <= 5 then
                FunctionsHandler.LocalPlayerController.Methods.EquipTool:Call(keyName)
            end
            return
        end
        local boss = ScriptStorage.Enemies[sw.boss]
        if not boss then return end
        SetTask("MainTask", "Sword Boss | Đánh " .. sw.boss .. " lấy " .. sw.sword)
        if boss:FindFirstChild("HumanoidRootPart") then
            TweenController.Create(boss.HumanoidRootPart.CFrame + Vector3.new(0, 30, 0))
        end
        CombatController.Attack(sw.boss)
        if boss.Parent and boss:FindFirstChild("Humanoid") and boss.Humanoid.Health > 0 then
            swordSkipUntil[sw.boss] = os.clock() + 120
            SetTask("SubTask", "Sword Boss | Không đánh được " .. sw.boss .. " — bỏ qua 120s, quay lại farm level")
        end
        pcall(function()
            if boss.Parent == nil or (boss:FindFirstChild("Humanoid") and boss.Humanoid.Health <= 0) then
                if ConfirmBossDead(sw.boss) then
                    SetTask('SubTask', '✅ Đã hạ ' .. sw.boss .. ' — reset về farm level')
                    local hum = LocalPlayer.Character and LocalPlayer.Character:FindFirstChildOfClass("Humanoid")
                    if hum then
                        hum.Health = 0
                        LocalPlayer.CharacterAdded:Wait()
                    end
                else
                    SetTask('SubTask', sw.boss .. ' đang chuyển phase — tiếp tục đánh')
                end
            end
        end)
    end)
    local CAKE_AREA_CF   = CFrame.new(-2077, 252, -12373)
    local CAKE_BOSS_CF   = CFrame.new(-2151.82, 149.32, -12404.91)
    local CAKE_UNLOCK_MOBS = {"Cookie Crafter", "Cake Guard", "Baking Staff", "Head Baker"}
    local MASTERY_TRAIN_ORDER = {
        {name = "Black Leg",       target = 500, tier = "V1"},
        {name = "Electro",         target = 500, tier = "V1"},
        {name = "Fishman Karate",  target = 500, tier = "V1"},
        {name = "Dragon Claw",     target = 500, tier = "V1"},
        {name = "Superhuman",      target = 500, tier = "V1"},
        {name = "Death Step",      target = 400, tier = "V2"},
        {name = "Sharkman Karate", target = 400, tier = "V2"},
        {name = "Electric Claw",   target = 400, tier = "V2"},
        {name = "Dragon Talon",    target = 400, tier = "V2"},
    }
    function GetCurrentTrainingMelee()
        for _, m in ipairs(MASTERY_TRAIN_ORDER) do
            if CheckItem(m.name) then
                local mastery = ScriptStorage.Melees[m.name] or 0
                if mastery < m.target then
                    return m.name, mastery, m.target
                end
            end
        end
        return nil
    end
    FunctionsHandler.CakePrinceTask:RegisterMethod("Refresh", function()
        if SeaIndex ~= 3 then return nil end
        local lv = ScriptStorage.PlayerData.Level or 0
        if lv < MaxLevel then return nil end
        local trainingName = GetCurrentTrainingMelee()
        if not trainingName then return nil end
        return trainingName
    end)
    FunctionsHandler.CakePrinceTask:RegisterMethod("Start", function(trainingName)
        if not trainingName then return end
        local mastery, target = ScriptStorage.Melees[trainingName] or 0, nil
        for _, m in ipairs(MASTERY_TRAIN_ORDER) do
            if m.name == trainingName then target = m.target break end
        end
        if mastery >= (target or 500) then
            SetTask("SubTask", "✅ " .. trainingName .. " đạt " .. mastery .. " mastery — chuyển melee tiếp theo")
            return
        end
        pcall(function()
            FunctionsHandler.LocalPlayerController.Methods.EquipTool:Call(trainingName)
        end)
        local cakeLoaf  = workspace.Map:FindFirstChild("CakeLoaf")
        local bigMirror = cakeLoaf and cakeLoaf:FindFirstChild("BigMirror")
        local enemies   = workspace.Enemies
        if not cakeLoaf then
            SetTask("MainTask", "Cake Mastery | " .. trainingName .. " (" .. mastery .. "/" .. (target or 500) .. ") — di chuyển tới đảo Cake")
            TweenController.Create(CAKE_AREA_CF)
            return
        end
        local mirrorOpen = bigMirror and bigMirror:FindFirstChild("Other") and bigMirror.Other.Transparency == 0
        local bossUp     = enemies:FindFirstChild("Cake Prince")
        if mirrorOpen or bossUp then
            local boss = enemies:FindFirstChild("Cake Prince")
            if boss and boss:FindFirstChild("Humanoid") and boss.Humanoid.Health > 0 then
                SetTask("MainTask", "Cake Mastery | " .. trainingName .. " (" .. mastery .. "/" .. (target or 500) .. ") | Cake Prince HP " .. math.floor(boss.Humanoid.Health / boss.Humanoid.MaxHealth * 100) .. "%")
                TweenController.Create(boss.HumanoidRootPart.CFrame + Vector3.new(0, 30, 0))
                CombatController.Attack("Cake Prince")
                pcall(function()
                    if boss.Parent == nil or boss.Humanoid.Health <= 0 then
                        if ConfirmBossDead("Cake Prince") then
                            SetTask('SubTask', '✅ Đã hạ Cake Prince — reset về farm level')
                            local hum = LocalPlayer.Character and LocalPlayer.Character:FindFirstChildOfClass("Humanoid")
                            if hum then
                                hum.Health = 0
                                LocalPlayer.CharacterAdded:Wait()
                            end
                        else
                            SetTask('SubTask', 'Cake Prince đang chuyển phase — tiếp tục đánh')
                        end
                    end
                end)
            else
                TweenController.Create(CAKE_BOSS_CF)
            end
            return
        end
        SetTask("MainTask", "Cake Mastery | " .. trainingName .. " (" .. mastery .. "/" .. (target or 500) .. ") — farm quái thường")
        local killedStr = Remotes.CommF_:InvokeServer("CakePrinceSpawner")
        local killed = killedStr and tonumber(tostring(killedStr):match("%d+")) or 0
        local remaining = math.max(0, 500 - killed)
        if remaining <= 0 then
            SetTask("MainTask", "Cake Mastery | Đủ điều kiện — đang triệu hồi Cake Prince")
            Remotes.CommF_:InvokeServer("CakePrinceSpawner", true)
            task.wait(1)
            return
        end
        SetTask("MainTask", "Cake Prince | Farm quái mở khoá — còn " .. remaining .. "/500")
        local mob = nil
        for _, mobName in ipairs(CAKE_UNLOCK_MOBS) do
            local m = enemies:FindFirstChild(mobName)
            if m and m:FindFirstChild("Humanoid") and m.Humanoid.Health > 0 then mob = m break end
        end
        if mob then
            TweenController.Create(mob.HumanoidRootPart.CFrame + Vector3.new(0, 5, 0))
            CombatController.Attack(CAKE_UNLOCK_MOBS)
        else
            TweenController.Create(CAKE_AREA_CF)
        end
    end)
    FunctionsHandler.RaidController:RegisterMethod("RefreshRaidType", function()
        for _, k in pairs(require(game.ReplicatedStorage.Raids).raids) do
            if string.find(ScriptStorage.PlayerData.DevilFruit, k) then
                FunctionsHandler.RaidController:Set('CurrentChip', k)
                return
            end
        end
        FunctionsHandler.RaidController:Set('CurrentChip', 'Flame')
    end)
    FunctionsHandler.RaidController:RegisterMethod('GetRaidableFruit', function()
        local picked = PickFruitToSpend()
        if not picked then return nil end
        for _, k in pairs(ScriptStorage.Backpack) do
            if k.Name == picked.Name then return k end
            local okn, nm = pcall(FruitIdToName, k.Name)
            if okn and nm == picked.Name then return k end
        end
        return {Name = picked.Name, Value = picked.Value}
    end)
    FunctionsHandler.RaidController:RegisterMethod("GetCurrentRaidIsland", function()
        local IslandsList = {{}, {}, {}, {}, {}}
        for _, k in pairs(workspace['_WorldOrigin'].Locations:GetChildren()) do
            if string.find(k.Name, 'Island ') and CaculateDistance(k.Position, Vector3.new(0, 0, 0)) > 7000 then
                local h = string.gsub(k.Name, "Island ", "")
                local X = tonumber(h)
                table.insert(IslandsList[X], k)
            end
        end
        for k = 5, 1, -1 do
            for _, h in pairs(IslandsList[k]) do if CaculateDistance(h.Position) < 2000 then return h end end
        end
        return nil
    end)
    function CheckSpecialMicrochip()
        local bp = LocalPlayer:FindFirstChild("Backpack")
        for _, h in pairs({LocalPlayer.Character:GetChildren(), bp and bp:GetChildren() or {}}) do
            for _, X in pairs(h) do if X.Name == "Special Microchip" then return X end end
        end
        return nil
    end
    FunctionsHandler.RaidController:RegisterMethod("Refresh", function()
        local onRaid = FunctionsHandler.RaidController.Methods.GetCurrentRaidIsland:Call()
        if onRaid then return true end
        if CheckSpecialMicrochip() then return true end
        local lv = ScriptStorage.PlayerData.Level or 0
        if lv < 1300 then return nil end
        local fr = ScriptStorage.PlayerData.Fragments or 0
        if lv < 1500 and fr > 2000 then return nil end
        if lv < MaxLevel and fr > 5000 then return nil end
        if lv >= MaxLevel and fr > 10000 then return nil end
        local fruit = FunctionsHandler.RaidController.Methods.GetRaidableFruit:Call()
        if fruit then FunctionsHandler.RaidController:Set("CurrentProgressLevel", fruit) end
        return fruit or nil
    end)
    FunctionsHandler.RaidController:RegisterMethod("Start", function()
        if not FunctionsHandler.RaidController:Get('CurrentChip') then FunctionsHandler.RaidController.Methods.RefreshRaidType:Call() end
        local k = FunctionsHandler.RaidController.Methods.GetCurrentRaidIsland:Call()
        RefreshInventory()
        FunctionsHandler.RaidController:Set("CurrentProgressLevel", nil)
        if not k then
            SetTask('MainTask', 'Auto Raid - Buying Chip - ' .. (FunctionsHandler.RaidController:Get("CurrentChip") or "?"))
            if not ScriptStorage.Tools['Special Microchip'] then
                local fruitName = FunctionsHandler.AutoRaidIce.Methods.GetCheapestFruit:Call(1000000)
                if not fruitName then
                    SetTask('MainTask', 'Auto Raid - Không có trái Rare↓ để mua chip, thử lại...')
                    task.wait(3)
                    return
                end
                table.insert(ScriptStorage.IgnoreStoreFruits, fruitName)
                alert('Load Fruit', fruitName)
                Remotes.CommF_:InvokeServer('LoadFruit', fruitName)
                Remotes.CommF_:InvokeServer("RaidsNpc", 'Select', FunctionsHandler.RaidController:Get('CurrentChip'))
                task.wait(2)
            end
            local h = ({nil, 'Circle Island', "Boat Castle"})[SeaIndex]
            if not h or not ScriptStorage.Map[h] then
                task.wait(1)
                game:GetService("ReplicatedStorage").__ServerBrowser:InvokeServer("teleport", game.JobId)
                return
            end
            local mapObj = ScriptStorage.Map[h]
            local summonBtn = mapObj:FindFirstChild('RaidSummon2')
            if not summonBtn then
                SetTask('MainTask', 'Auto Raid - Đi đến cổng raid ' .. h)
                TweenController.Create(mapObj:GetModelCFrame())
                local t0 = tick()
                repeat task.wait(0.3) until mapObj:FindFirstChild('RaidSummon2') or tick()-t0 > 15
                summonBtn = mapObj:FindFirstChild('RaidSummon2')
                if not summonBtn then return end
            end
            FunctionsHandler.LocalPlayerController.Methods.EquipTool:Call('Special Microchip')
            fireclickdetector(summonBtn.Button.Main.ClickDetector)
            local h = os.time()
            SetTask("MainTask", "Auto Raid - Waiting Until Raid Is Started")
            repeat task.wait() until os.time() - (LastRaidAlert2 or 0) < 20 or os.time() - h > 30
            TweenController.Create(LocalPlayer.Character.HumanoidRootPart.CFrame)
            repeat task.wait() until os.time() - (LastRaidAlert or 0) < 20 or os.time() - h > 30
            alert('cac', "Tween Paused")
            task.wait(.5)
            if os.time() - h > 30 then
                game:GetService("ReplicatedStorage").__ServerBrowser:InvokeServer("teleport", game.JobId)
                SetTask('MainTask', "Auto Raid - Raid Is Not Stared?")
                Report('[ Raid Error ] Time Limit Reached')
            end
            LastRaidAlert = 0
        else
            SetTask('MainTask', "Auto Raid - " .. k.Name .. " /5")
            SetTask('SubTask', 'Raid Island ' .. k.Name .. ' | Clearing wave...')
            local islandNum = tonumber(string.match(k.Name, "(%d+)"))
            if islandNum and islandNum >= 4 then
                TweenController.Create(k.Position + Vector3.new(0, 50, 0))
                task.wait(0.5)
                for _, v in pairs(workspace.Enemies:GetChildren()) do
                    pcall(function()
                        if v:FindFirstChild("Humanoid") then v.Humanoid.Health = 0 end
                        if v:FindFirstChild("HumanoidRootPart") then v.HumanoidRootPart.CanCollide = false end
                        v:BreakJoints()
                    end)
                end
            else
                local h = false
                for _, X in pairs(GetMonAsSortedRange()) do
                    local w = os.time()
                    while X and X:FindFirstChild("HumanoidRootPart") and X.Humanoid.Health > 0 and CaculateDistance(X.HumanoidRootPart.Position) < 1000 and os.time() - w < 60 and task.wait(.05) do
                        h = true
                        if string.find(X.Name, "Master") or true then
                            CombatController.Attack(X.Name)
                        else
                            pcall(sethiddenproperty, LocalPlayer, 'SimulationRadius', math.huge)
                            pcall(function()
                                X.HumanoidRootPart.CanCollide = false
                                X.Humanoid.Health = 0
                                X:BreakJoints()
                            end)
                        end
                    end
                end
                if not h then TweenController.Create(k.Position + Vector3.new(0, 100, 0)) end
            end
        end
    end)
    local RAID_ICE_CHIP_COOLDOWN = 2 * 60 * 60
    local function TriggerInteractive(object)
        if not object then return false end
        local prompt = object:FindFirstChildWhichIsA("ProximityPrompt", true)
        if prompt and typeof(fireproximityprompt) == "function" then
            local ok = pcall(fireproximityprompt, prompt)
            if ok then return true end
        end
        local click = object:FindFirstChildWhichIsA("ClickDetector", true)
        if click and typeof(fireclickdetector) == "function" then
            local ok = pcall(fireclickdetector, click)
            if ok then return true end
        end
        return false
    end
    local function RaidTimerActive()
        local ok, result = pcall(function()
            local gui  = LocalPlayer:FindFirstChild("PlayerGui")
            local main = gui and gui:FindFirstChild("Main")
            local top  = main and main:FindFirstChild("TopHUDList")
            local timer = top and top:FindFirstChild("RaidTimer")
            return timer and timer.Visible or false
        end)
        return ok and result or false
    end
    FunctionsHandler.AutoRaidIce:RegisterMethod("GetCheapestFruit", function(maxPrice)
        local ok, fruits = pcall(getInventoryFruits)
        if not ok or not fruits or #fruits == 0 then return nil end
        local ALLOWED_RARITY = {Common = true, Uncommon = true, Rare = true}
        local pool = {}
        for _, f in ipairs(fruits) do
            if ALLOWED_RARITY[f.Rarity] then
                if not maxPrice or (f.Value or 0) <= maxPrice then
                    table.insert(pool, f)
                end
            end
        end
        if #pool == 0 then return nil end
        table.sort(pool, function(a, b) return (a.Value or 0) < (b.Value or 0) end)
        return pool[1].Name, pool[1].Value
    end)
    FunctionsHandler.AutoRaidIce:RegisterMethod("KillAura", function()
        local currentIsland = FunctionsHandler.RaidController.Methods.GetCurrentRaidIsland:Call()
        pcall(sethiddenproperty, LocalPlayer, 'SimulationRadius', math.huge)
        for _, v in pairs(workspace.Enemies:GetChildren()) do
            pcall(function()
                if currentIsland then
                    local dist = CaculateDistance(v.HumanoidRootPart.Position, currentIsland.Position)
                    if dist > 1500 then return end
                end
                if v:FindFirstChild("Humanoid") then v.Humanoid.Health = 0 end
                if v:FindFirstChild("HumanoidRootPart") then v.HumanoidRootPart.CanCollide = false end
                v:BreakJoints()
            end)
        end
    end)
    FunctionsHandler.AutoRaidIce:RegisterMethod("BuyChip", function()
        local lastBuy = Storage:Get("RaidIceLastChipBuy") or 0
        if os.time() - lastBuy < RAID_ICE_CHIP_COOLDOWN then return false end
        local fruitName = FunctionsHandler.AutoRaidIce.Methods.GetCheapestFruit:Call(1000000)
        if fruitName then
            SetTask('MainTask', 'Auto Raid Ice | Mua chip bang trai ' .. fruitName)
            table.insert(ScriptStorage.IgnoreStoreFruits, fruitName)
            Remotes.CommF_:InvokeServer('LoadFruit', fruitName)
            task.wait(0.5)
            Remotes.CommF_:InvokeServer("RaidsNpc", "Select", "Ice")
            task.wait(1)
            RefreshInventory()
            if CheckSpecialMicrochip() then
                Storage:Set("RaidIceLastChipBuy", os.time())
                Storage:Save()
                return true
            else
                for i = 1, 2 do
                    task.wait(2)
                    Remotes.CommF_:InvokeServer("RaidsNpc", "Select", "Ice")
                    task.wait(1)
                    RefreshInventory()
                    if CheckSpecialMicrochip() then
                        Storage:Set("RaidIceLastChipBuy", os.time())
                        Storage:Save()
                        return true
                    end
                end
                SetTask('MainTask', 'Auto Raid Ice | Mua chip that bai')
                return false
            end
        elseif (ScriptStorage.PlayerData.Beli or 0) >= 100000 then
            SetTask('MainTask', 'Auto Raid Ice | Mua chip bang Beli')
            Remotes.CommF_:InvokeServer("RaidsNpc", "Select", "Ice")
            task.wait(1)
            RefreshInventory()
            if CheckSpecialMicrochip() then
                Storage:Set("RaidIceLastChipBuy", os.time())
                Storage:Save()
                return true
            end
            return false
        end
        SetTask('MainTask', 'Auto Raid Ice | Khong du tai nguyen mua chip')
        return false
    end)
    FunctionsHandler.AutoRaidIce:RegisterMethod("Refresh", function()
        local lv = ScriptStorage.PlayerData.Level or 0
        local fr = ScriptStorage.PlayerData.Fragments or 0
        local target = Config.AutoRaidIce_TargetFragments or 5000
        if lv < 1300 then return nil end
        if fr >= target then
            SetTask('MainTask', 'Raid Ice | Da dat target: ' .. fr .. '/' .. target)
            return nil
        end
        local hasChip = CheckSpecialMicrochip() ~= nil
        local onRaid = FunctionsHandler.RaidController.Methods.GetCurrentRaidIsland:Call()
        if onRaid then return true end
        if hasChip then return true end
        local lastBuy = Storage:Get("RaidIceLastChipBuy") or 0
        if os.time() - lastBuy >= RAID_ICE_CHIP_COOLDOWN then return true end
        return nil
    end)
    FunctionsHandler.AutoRaidIce:RegisterMethod("Start", function()
        local currentIsland = FunctionsHandler.RaidController.Methods.GetCurrentRaidIsland:Call()
        local target = Config.AutoRaidIce_TargetFragments or 5000
        local fr = ScriptStorage.PlayerData.Fragments or 0
        if fr >= target then
            SetTask('MainTask', 'Raid Ice | Da dat target fragments')
            return
        end
        if currentIsland then
            local islandNum = tonumber(string.match(currentIsland.Name, "(%d+)"))
            SetTask('MainTask', 'Raid Ice | Fragments: ' .. fr .. '/' .. target .. ' | Dao ' .. (islandNum or "?") .. '/5')
            SetTask('SubTask', 'Raid Ice | Clearing island ' .. (islandNum or "?"))
            if islandNum and islandNum >= 3 then
                SetTask('MainTask', 'Raid Ice | Dao ' .. islandNum .. ' | Kill Aura')
                FunctionsHandler.AutoRaidIce.Methods.KillAura:Call()
                TweenController.Create(currentIsland.Position + Vector3.new(0, 50, 0))
                task.wait(1)
            else
                local hasEnemy = false
                for _, v in pairs(GetMonAsSortedRange()) do
                    if CaculateDistance(v.HumanoidRootPart.Position) < 1500 then
                        hasEnemy = true
                        CombatController.Attack(v.Name)
                        break
                    end
                end
                if not hasEnemy then
                    TweenController.Create(currentIsland.Position + Vector3.new(0, 100, 0))
                end
            end
            return
        end
        if not CheckSpecialMicrochip() then
            local bought = FunctionsHandler.AutoRaidIce.Methods.BuyChip:Call()
            if not bought then return end
            task.wait(2)
            RefreshInventory()
        end
        if not CheckSpecialMicrochip() then return end
        local mapName = ({nil, 'Circle Island', 'Boat Castle'})[SeaIndex]
        if not mapName then return end
        local mapObj = ScriptStorage.Map[mapName]
        if not mapObj then
            Report('[AutoRaidIce] Khong tim thay Map: ' .. mapName)
            return
        end
        local summonCFrame
        if SeaIndex == 2 then summonCFrame = CFrame.new(-6438.73, 250.64, -4501.50)
        elseif SeaIndex == 3 then summonCFrame = CFrame.new(-5097.93, 316.44, -3142.66) end
        if summonCFrame then
            SetTask('MainTask', 'Raid Ice | Di den summon button')
            TweenController.Create(summonCFrame)
            local t0 = tick()
            repeat task.wait(0.3) until CaculateDistance(summonCFrame) < 25 or tick()-t0 > 20
        end
        if not mapObj:FindFirstChild('RaidSummon2') then
            TweenController.Create(mapObj:GetModelCFrame())
            task.wait(1)
            return
        end
        FunctionsHandler.LocalPlayerController.Methods.EquipTool:Call('Special Microchip')
        local btn = (mapObj or workspace.Map:FindFirstChild(mapName) or workspace:FindFirstChild(mapName))
        local summonObj = btn and btn:FindFirstChild("RaidSummon2")
        local clickSuccess = false
        for retry = 1, 3 do
            if retry > 1 then task.wait(3) end
            pcall(function()
                if summonObj and TriggerInteractive(summonObj) then
                    clickSuccess = true
                    SetTask('MainTask', 'Raid Ice | Da click start (lan ' .. retry .. ')')
                else
                    SetTask('MainTask', 'Raid Ice | Khong tim thay button (lan ' .. retry .. ')')
                end
            end)
            if clickSuccess then break end
        end
        if not clickSuccess then
            SetTask('MainTask', 'Raid Ice | Khong the click start')
            return
        end
        SetTask('MainTask', 'Raid Ice | Cho raid bat dau...')
        local raidStarted = false
        for attempt = 1, 3 do
            if attempt > 1 then
                SetTask('MainTask', 'Raid Ice | Thu lai lan ' .. attempt)
                pcall(function()
                    if summonObj then TriggerInteractive(summonObj) end
                end)
            end
            local h = os.time()
            repeat task.wait(0.5) until
                RaidTimerActive() or
                os.time() - (LastRaidAlert2 or 0) < 20 or
                os.time() - (LastRaidAlert or 0) < 20 or
                os.time() - h > 35
            if os.time() - h <= 35 then
                raidStarted = true
                break
            end
        end
        if raidStarted then
            LastRaidAlert = 0
            SetTask('MainTask', 'Raid Ice | Raid bat dau!')
        else
            Report('[AutoRaidIce] Raid khong bat dau')
            SetTask('MainTask', 'Raid Ice | Raid khong bat dau, thu lai sau...')
        end
    end)
    FunctionsHandler.CollectDrops:RegisterMethod("Refresh", function()
        local k = {}
        for h in pairs(ScriptStorage.Backpack) do k[FruitIdToName(h)] = h end
        for _, h in pairs(workspace:GetChildren()) do
            if string.find(h.Name, 'Fruit') and not a:FindFirstChild(h.Name) and h:FindFirstChild("Handle") and not k[tostring(h)] and not ScriptStorage.Backpack[FruitNameToId(tostring(h))] then
                local maxDist = (Config and Config.Configuration and Config.Configuration.CollectDropsMaxDist) or 150
                local okDist = true
                pcall(function() okDist = CaculateDistance(h:GetModelCFrame()) <= maxDist end)
                if okDist then
                    FunctionsHandler.CollectDrops:Set('CurrentProgressLevel', h)
                    return h
                end
            end
        end
    end)
    FunctionsHandler.CollectDrops:RegisterMethod('Start', function()
        local k = FunctionsHandler.CollectDrops:Get('CurrentProgressLevel')
        FunctionsHandler.CollectDrops:Set('CurrentProgressLevel', nil)
        if k then
            SetTask('SubTask', '📦 Collecting: ' .. tostring(k))
            SetTask("MainTask", "Auto Collect Drop Items - " .. tostring(k))
            TweenController.Create(k:GetModelCFrame())
        end
    end)
    FunctionsHandler.UtillyItemsActivitation:RegisterMethod('Refresh', function()
        if os.time() - timeee < 20 then return end
        if not SpecialItems then
            SpecialItems = {}
            local k = {}
            IceAdmiralPassed = true
            if not ScriptStorage.Backpack.Rengoku then
                table.insert(SpecialItems, "Hidden Key")
                IceAdmiralPassed = false
            end
            if SeaIndex == 2 and Services.Workspace.Map.IceCastle.Hall.LibraryDoor:FindFirstChild("PhoeyuDoor") then
                table.insert(SpecialItems, 'Library Key')
                IceAdmiralPassed = false
            end
            if IceAdmiralPassed then table.insert(k, 'Awakened Ice Admiral') end
            local h = not ScriptStorage.Melees['Sharkman Karate'] and Remotes.CommF_:InvokeServer("BuySharkmanKarate", true)
            SharkmanPassed = typeof(h) == 'string'
            if typeof(h) == "string" then
                table.insert(SpecialItems, 'Water Key')
            else
                TidePassed = true
                table.insert(k, 'Tide Keeper')
            end
            if ScriptStorage.Backpack.Yama then
                table.insert(k, "Deandre")
                table.insert(k, 'Urban')
                table.insert(k, 'Diablo')
            end
            local function h()
                local X = {}
                for _, w in pairs(BossesOrder) do
                    local D = true
                    for _, y in pairs(k) do if y == w then D = false end end
                    if D then table.insert(X, w) end
                end
                local k = #X
                for w = 1, k - 1 do
                    for D = 1, k - w do
                        local k = key and tostring(X[D][key]):lower() or tostring(X[D]):lower()
                        local w = key and tostring(X[D + 1][key]):lower() or tostring(X[D + 1]):lower()
                        if k > w then X[D], X[D + 1] = X[D + 1], X[D] end
                    end
                end
                return X
            end
            BossesOrder = h()
            for k, h in pairs(DropItemData) do
                if not ScriptStorage.Backpack[k] and SeaIndex == h.Sea then
                    if ScriptStorage.PlayerData.Level >= h.Level then
                        BossesOrderLevel[h.Boss] = h.Level
                        table.insert(BossesOrder, h.Boss)
                    end
                end
            end
            if FunctionsHandler.Trevor:Get("IsCompleted") and not Storage:Get('SwanDefeated') then
                BossesOrderLevel["Don Swan"] = 1100
                table.insert(BossesOrder, 'Don Swan')
                if SeaIndex == 2 and ScriptStorage.PlayerData.Level > 1500 and not ScriptStorage.Enemies['Don Swan'] then
                    alert("Don Swan", 'Hopping for Don Swan')
                    Hop()
                end
            end
        end
        for _, k in pairs(SpecialItems) do
            if ScriptStorage.Tools[k] then
                FunctionsHandler.UtillyItemsActivitation:Set('CurrentProgressLevel', k)
                return k
            end
        end
        if SeaIndex == 3 and (ScriptStorage.Melees["Death Step"] or 0) >= 400 and (ScriptStorage.Melees["Black Leg"] or 0) >= 400 and ScriptStorage.PlayerData.Beli >= 2500000 and ScriptStorage.PlayerData.Fragments >= 5000 and not ScriptStorage.Melees['Electric Claw'] then
            FunctionsHandler.UtillyItemsActivitation:Set('CurrentProgressLevel', "Previous Hero")
            return 'Previous Hero'
        end
        if ScriptStorage.Tools["Red Key"] then
            FunctionsHandler.UtillyItemsActivitation:Set("CurrentProgressLevel", "Red Key")
            return 'Red Key'
        end
        if ScriptStorage.Tools['Hallow Essence'] then
            FunctionsHandler.UtillyItemsActivitation:Set("CurrentProgressLevel", 'Soul Reaper Spawner')
            FunctionsHandler.LocalPlayerController.Methods.EquipTool:Call("Fire Essence")
            return "Soul Reaper Spawner"
        end
        if ScriptStorage.Tools['Fire Essence'] then
            FunctionsHandler.UtillyItemsActivitation:Set('CurrentProgressLevel', "Uzoth")
            return 'Uzoth'
        end
    end)
    FunctionsHandler.UtillyItemsActivitation:RegisterMethod('Start', function()
        local k = FunctionsHandler.UtillyItemsActivitation:Get("CurrentProgressLevel")
        if k == 'Hidden Key' then
            SetTask('SubTask', '🔑 Using Hidden Key for Rengoku')
            Remotes.CommF_:InvokeServer("OpenRengoku")
        elseif k == 'Water Key' then
            SetTask('SubTask', '🔑 Using Water Key for Sharkman Karate')
            FunctionsHandler.LocalPlayerController.Methods.EquipTool:Call("Water Key")
            Remotes.CommF_:InvokeServer("BuySharkmanKarate", true)
            Remotes.CommF_:InvokeServer("BuySharkmanKarate")
        elseif k == "Library Key" then
            SetTask('SubTask', '🔑 Using Library Key')
            Remotes.CommF_:InvokeServer("OpenLibrary")
            Services.Workspace.Map.IceCastle.Hall.LibraryDoor:FindFirstChild("PhoeyuDoor"):Destroy()
        elseif k == "Red Key" then
            SetTask('SubTask', '🔑 Submitting Red Key to scientist')
            alert('Red Key', "Submitting red key to the scienctist.")
            Remotes.CommF_:InvokeServer('CakeScientist', "Check")
            ScriptStorage.Tools["Red Key"]:Destroy()
        elseif k == 'Previous Hero' then
            SetTask('SubTask', '⚡ Buying Electric Claw from Previous Hero')
            Remotes.CommF_:InvokeServer('BuyElectricClaw', "Start")
            task.wait(3)
            repeat
                task.wait()
                TweenController.Create(CFrame.new(-12548.0, 332.378 + math.random(-2.0, 2), -7617.0))
            until CaculateDistance(CFrame.new(-12548.0, 332.378, -7617.0)) < 30
            Data = MeleePrices["Electric Claw"]
            Data.Buy(1)
            FunctionsHandler.LocalPlayerController.Methods.EquipTool:Call('Melee')
        elseif k == "Uzoth" then
            SetTask('SubTask', '🔥 Using Fire Essence for Dragon Talon')
            print('Use Fire Essence')
            Remotes.CommF_:InvokeServer("BuyDragonTalon", true)
            Remotes.CommF_:InvokeServer('BuyDragonTalon')
            IsFireEssenceGave = true
            Report("Fire Essence Used")
        elseif k == "Soul Reaper Spawner" then
            SetTask('SubTask', '💀 Using Hallow Essence to spawn Soul Reaper')
            print("Use Hallow Essence")
            if CaculateDistance(workspace.Map["Haunted Castle"].Summoner.Detection.CFrame) < 100 then SpecialItems = nil end
            TweenController.Create(workspace.Map["Haunted Castle"].Summoner.Detection.CFrame)
        end
    end)
    FunctionsHandler.Trevor:RegisterMethod('GetFruit', function()
        for _, k in pairs(ScriptStorage.Backpack) do
            if string.find(FruitIdToName(k.Name), " Fruit") then
                if k.Value and k.Value > 1000000 and k.Value < 2500000 then return k end
            end
        end
    end)
    FunctionsHandler.Trevor:RegisterMethod('Refresh', function()
        if FunctionsHandler.Trevor:Get('IsCompleted') or os.time() - timeee < 1 then return end
        if ScriptStorage.PlayerData.Level < 1100 then return end
        local k = FunctionsHandler.Trevor.Methods.GetFruit:Call()
        if k then FunctionsHandler.Trevor:Set('Fruit', k) end
        TrevorDebounce = os.time()
        if not FunctionsHandler.Trevor:Get('IsCompleted') then
            FunctionsHandler.Trevor:Set('IsCompleted', (Remotes.CommF_:InvokeServer("TalkTrevor", "1") == 0))
        end
        return not FunctionsHandler.Trevor:Get("IsCompleted") and k
    end)
    FunctionsHandler.Trevor:RegisterMethod("Start", function()
        alert('[ cac ]', "Pulling fruit for trevor...")
        local k = FunctionsHandler.Trevor:Get("Fruit")
        FunctionsHandler.Trevor:Set('Fruit', nil)
        table.insert(ScriptStorage.IgnoreStoreFruits, k.Name)
        Remotes.CommF_:InvokeServer('LoadFruit', k.Name)
        task.wait()
        FunctionsHandler.LocalPlayerController.Methods.EquipTool:Call(FruitIdToName(k.Name))
        Remotes.CommF_:InvokeServer('TalkTrevor', '1')
        Remotes.CommF_:InvokeServer('TalkTrevor', "2")
        Remotes.CommF_:InvokeServer("TalkTrevor", "3")
        task.wait(1)
        FunctionsHandler.Trevor:Set('IsCompleted', true)
    end)
    FunctionsHandler.ThirdSeaPuzzle:RegisterMethod("Refresh", function()
        if ScriptStorage.PlayerData.Level < 1500 or SeaIndex ~= 2 then return end
        if nil == FunctionsHandler.ThirdSeaPuzzle:Get('State') then
            ZQuestProgress = Remotes.CommF_:InvokeServer("ZQuestProgress", 'Check')
            print('ZQuestProgress', ZQuestProgress)
            FunctionsHandler.ThirdSeaPuzzle:Set("State", ZQuestProgress == 0)
        end
        return FunctionsHandler.ThirdSeaPuzzle:Get('State')
    end)
    FunctionsHandler.ThirdSeaPuzzle:RegisterMethod('Start', function()
        local k = FunctionsHandler.ThirdSeaPuzzle:Get("State")
        SetTask('SubTask', '🧩 Sea3: Starting ZQuest...')
        alert('1093', "start")
        if k then
            alert('1095', "case test")
            repeat
                task.wait(1)
                alert('1096', 'fire')
                print('StartResponse', Remotes.CommF_:InvokeServer("ZQuestProgress", "Begin"))
            until CaculateDistance(Vector3.new(0, 0, 0)) > 20000
            task.spawn(function()
                alert("1098", "rejoin")
                task.wait(15)
                game:GetService("ReplicatedStorage").__ServerBrowser:InvokeServer("teleport", game.JobId)
            end)
            alert("attack")
            while task.wait() do CombatController.Attack("rip_indra") end
        end
    end)
    FunctionsHandler.Yama:RegisterMethod('Refresh', function()
        if SeaIndex ~= 3 then return end
        if ScriptStorage.Backpack.Yama then return end
        if not FunctionsHandler.Yama:Get("EliteCount") then
            FunctionsHandler.Yama:Set("EliteCount", Remotes.CommF_:InvokeServer("EliteHunter", "Progress"))
        end
        if FunctionsHandler.Yama:Get('EliteCount') >= 30 then return true end
    end)
    FunctionsHandler.Yama:RegisterMethod("Start", function()
        SetTask('SubTask', '🗡️ Getting Yama...')
        repeat
            task.wait()
            TweenController.Create(game:GetService("ReplicatedStorage").FakeIslands.Waterfall:GetModelCFrame())
        until workspace.Map:FindFirstChild("Waterfall") and workspace.Map.Waterfall:FindFirstChild("SealedKatana")
        fireclickdetector(workspace.Map.Waterfall.SealedKatana.Hitbox.ClickDetector)
    end)
    FunctionsHandler.PirateRaid:RegisterMethod("Refresh", function()
        local k = FunctionsHandler.PirateRaid:Get('Senque')
        return k and os.time() - k < 500
    end)
    FunctionsHandler.PirateRaid:RegisterMethod("Start", function()
        local k = GetMonAsSortedRange()
        local h = Vector3.new(-5543.5327148438, 313.80062866211, -2964.2585449219)
        if k[1] then
            local X, w = k[1]:FindFirstChild("Humanoid"), k[1]:FindFirstChild("HumanoidRootPart")
            if w and X and X.Health > 0 and CaculateDistance(w.CFrame, h) < 500 then
                CombatController.Attack(k[1].Name)
                return
            end
        end
        TweenController.Create(h)
    end)
    local _SgSpecialItems = {
        "God's Chalice", "Fist of Darkness", "Sweet Chalice",
        "Hallow Essence", "Mirror Fractal"
    }
    local function _SgHasSpecialItem()
        local bp = LocalPlayer:FindFirstChild("Backpack")
        local char = LocalPlayer.Character
        for _, name in ipairs(_SgSpecialItems) do
            if bp and bp:FindFirstChild(name) then return true, name end
            if char and char:FindFirstChild(name) then return true, name end
        end
        return false, nil
    end
    local function _SgGetChests()
        local chests = {}
        for _, obj in ipairs(workspace:GetDescendants()) do
            if obj:IsA("BasePart") and obj.Parent
               and string.find(string.lower(obj.Name), "chest") then
                table.insert(chests, obj)
            end
        end
        local hrp = LocalPlayer.Character and LocalPlayer.Character:FindFirstChild("HumanoidRootPart")
        if hrp then
            local pos = hrp.Position
            table.sort(chests, function(a, b)
                if a and b and a.Parent and b.Parent then
                    return (pos - a.Position).Magnitude < (pos - b.Position).Magnitude
                end
                return false
            end)
        end
        return chests
    end
    local function _SgCollectChest(chest)
        pcall(function()
            if not chest or not chest.Parent then return end
            local char = LocalPlayer.Character
            local hrp = char and char:FindFirstChild("HumanoidRootPart")
            if not hrp then return end
            for _, v in ipairs(char:GetDescendants()) do
                if v:IsA("BasePart") then v.CanCollide = false end
            end
            local targetCF = chest.CFrame + Vector3.new(0, 3, 0)
            TweenController.Create(targetCF)
            task.wait(0.35)
            if firetouchinterest then
                firetouchinterest(hrp, chest, 0)
                task.wait()
                firetouchinterest(hrp, chest, 1)
            end
        end)
    end
    local _SgChestPhaseDone = false
    local _SgVisited = {}
    local function _SgHopServer()
        SetTask("MainTask", "🎸 Soul Guitar | Hop: Đang tìm server...")
        local ok, servers = pcall(GetServers)
        if ok and servers then
            local list = {}
            for jobId, data in pairs(servers) do
                if jobId ~= game.JobId and not _SgVisited[jobId] then
                    table.insert(list, {id = jobId, players = data.Count or 0})
                end
            end
            table.sort(list, function(a, b) return a.players < b.players end)
            if list[1] then
                _SgVisited[list[1].id] = true
                SetTask("SubTask", "🎸 Hop → " .. list[1].id:sub(1,8) .. "... (" .. list[1].players .. " players)")
                pcall(function()
                    game:GetService("ReplicatedStorage").__ServerBrowser:InvokeServer("teleport", list[1].id)
                end)
                task.wait(4)
                _SgChestPhaseDone = false
                return
            end
        end
        pcall(function()
            local url = "https://games.roblox.com/v1/games/" .. game.PlaceId .. "/servers/Public?sortOrder=Asc&limit=100"
            local resp = game:HttpGet(url)
            local data = game:GetService("HttpService"):JSONDecode(resp)
            if not data or not data.data then return end
            table.sort(data.data, function(a, b) return (a.playing or 0) < (b.playing or 0) end)
            for _, sv in ipairs(data.data) do
                local slots = (sv.maxPlayers or 0) - (sv.playing or 0)
                if slots >= 2 and sv.id ~= game.JobId and not _SgVisited[sv.id] then
                    _SgVisited[sv.id] = true
                    SetTask("SubTask", "🎸 Hop HTTP → " .. sv.id:sub(1,8) .. " (" .. (sv.playing or 0) .. "/" .. (sv.maxPlayers or 0) .. ")")
                    pcall(function()
                        game:GetService("ReplicatedStorage").__ServerBrowser:InvokeServer("teleport", sv.id)
                    end)
                    task.wait(4)
                    _SgChestPhaseDone = false
                    return
                end
            end
        end)
        SetTask("MainTask", "🎸 Soul Guitar | Hop: Không tìm được server, thử lại...")
        task.wait(2)
    end
    local function _SgRunChestBatch()
        local hasItem, itemName = _SgHasSpecialItem()
        if hasItem then
            SetTask("MainTask", "🎸 Auto Chest: Found " .. itemName .. " — dừng")
            return false
        end
        if ScriptStorage.Backpack["Skull Guitar"] then
            return false
        end
        local chests = _SgGetChests()
        SetTask("SubTask", "🎸 Auto Chest: " .. #chests .. " rương còn lại")
        if #chests == 0 then
            return false
        end
        for _, chest in ipairs(chests) do
            if _G.Stop then return false end
            local hasMid, nameMid = _SgHasSpecialItem()
            if hasMid then
                SetTask("MainTask", "🎸 Auto Chest: Found " .. nameMid)
                return false
            end
            if chest and chest.Parent then
                SetTask("MainTask", "🎸 Collecting: " .. chest.Name)
                _SgCollectChest(chest)
                task.wait(0.2)
            end
        end
        return #_SgGetChests() > 0
    end
    FunctionsHandler.SoulGuitar:RegisterMethod("Refresh", function()
        if not Config.Items.SoulGuitar then return end
        if ScriptStorage.Backpack['Skull Guitar'] then return end
        if ScriptStorage.PlayerData.Level < 2300 then return end
        local ectoCount = (ScriptStorage.Backpack['Ectoplasm'] or {Count = 0}).Count or 0
        local bonesCount = (ScriptStorage.Backpack['Bones'] or {Count = 0}).Count or 0
        local frags = ScriptStorage.PlayerData.Fragments or 0
        if ectoCount < 250 then
            _SgChestPhaseDone = false
            return 1
        end
        if not ScriptStorage.Backpack['Dark Fragment'] then
            if ScriptStorage.Backpack['Fist of Darkness'] then
                return 10
            end
            local hcfg = Config.HopAPI
            if not (type(hcfg) == "table" and (hcfg.Enabled == false or hcfg.Darkbeard == false)) then
                return 11
            end
            if not _SgChestPhaseDone then
                local chests = _SgGetChests()
                if #chests > 0 then
                    return 9
                else
                    _SgChestPhaseDone = true
                    SetTask("MainTask", "🎸 Soul Guitar | Hết rương, hop server để tìm Fist of Darkness")
                    task.spawn(_SgHopServer)
                    return
                end
            else
                _SgChestPhaseDone = false
                return 9
            end
        end
        if SeaIndex ~= 3 then
            SetTask('MainTask', '🎸 Soul Guitar: Teleport to Sea 3')
            Remotes.CommF_:InvokeServer("TravelZou")
            return
        end
        SoulGuitarProcess = Remotes.CommF_:InvokeServer("GuitarPuzzleProgress", 'Check')
        if not SoulGuitarProcess then
            Remotes.CommF_:InvokeServer("gravestoneEvent", 2)
            if not CheckFullMoon() then
                return 12
            end
            return 7
        end
        if not SoulGuitarProcess.Swamp      then return 2
        elseif not SoulGuitarProcess.Gravestones then return 3
        elseif not SoulGuitarProcess.Ghost  then return 4
        elseif not SoulGuitarProcess.Trophies   then return 5
        elseif not SoulGuitarProcess.Pipes  then return 6
        elseif bonesCount >= 500 and frags >= 5000 and not ScriptStorage.Backpack["Skull Guitar"] then
            return 8
        end
    end)
    FunctionsHandler.SoulGuitar:RegisterMethod('Start', function(k)
        if k == 9 then
            SetTask("MainTask", "🎸 Soul Guitar | Auto Chest: Nhặt rương...")
            local hasMore = _SgRunChestBatch()
            if not hasMore then
                _SgChestPhaseDone = true
            end
        elseif k == 11 then
            if SeaIndex ~= 2 then
                SetTask('MainTask', '🎸 Soul Guitar: Về Sea 2 tìm Darkbeard')
                pcall(function() Remotes.CommF_:InvokeServer("TravelDressrosa") end)
                task.wait(5)
                return
            end
            local boss = workspace.Enemies:FindFirstChild("Darkbeard")
            local bh = boss and boss:FindFirstChild("Humanoid")
            local br = boss and boss:FindFirstChild("HumanoidRootPart")
            if boss and bh and br and bh.Health > 0 then
                SetTask('MainTask', '🎸 Soul Guitar: Đánh Darkbeard lấy Dark Fragment')
                SetTask('SubTask', 'Darkbeard HP ' .. math.floor(bh.Health / math.max(bh.MaxHealth, 1) * 100) .. '%')
                TweenController.Create(br.CFrame + Vector3.new(0, 30, 0))
                CombatController.Attack("Darkbeard")
            else
                SetTask('MainTask', '🎸 Soul Guitar: Hop tìm Darkbeard')
                HopTag("Darkbeard")
            end
        elseif k == 12 then
            SetTask('MainTask', '🎸 Soul Guitar: Hop tìm server Full Moon')
            if Config.HopAPI and (Config.HopAPI.Enabled == false or Config.HopAPI.FullMoon == false) then
                _SgHopServer()
            else
                HopTag("Full Moon")
            end
        elseif k == 10 then
            SetTask('SubTask', '🎸 Soul Guitar: Summon Blackbeard')
            local darkArenaPos = CFrame.new(-1742.0, 241.0, 1290.0)
            TweenController.Create(darkArenaPos)
            task.wait(1)
            pcall(function()
                Remotes.CommF_:InvokeServer("Blackbeard", "Spawn")
            end)
            task.wait(1)
            SetTask('MainTask', '🎸 Soul Guitar: Đánh Blackbeard để lấy Dark Fragment')
            CombatController.Attack("Blackbeard")
        elseif k == 7 then
            SetTask('SubTask', '🎸 Soul Guitar: Full moon gravestone')
            while CaculateDistance(CFrame.new(-8654.0, 140, 6167)) > 5 do
                task.wait()
                TweenController.Create(CFrame.new(-8654.0, 140, 6167))
            end
            SoulGuitarProcess = Remotes.CommF_:InvokeServer("gravestoneEvent", 2, true)
        elseif k == 1 then
            if SeaIndex ~= 2 then
                SetTask("SubTask", '🎸 Soul Guitar: Teleport Sea 2 để farm ectoplasm')
                SetTask("MainTask", 'Teleport to second sea to farm ectoplasm')
                Remotes.CommF_:InvokeServer("TravelDressrosa")
                return
            else
                local ecto = (ScriptStorage.Backpack['Ectoplasm'] or {Count = 0}).Count or 0
                SetTask("SubTask", '🎸 Soul Guitar: Farming Ectoplasm (' .. ecto .. '/250)')
                SetTask("MainTask", "Soul Guitar | Ectoplasm " .. ecto .. "/250")
                CombatController.Attack({"Ship Deckhand", "Ship Engineer", 'Ship Steward', "Ship Officer"})
                return
            end
        elseif k == 2 then
            SetTask('SubTask', '🎸 Soul Guitar: Kill Living Zombies (Swamp)')
            TTL9 = TTL9 or 0
            if os.time() ~= LastestTime1 then
                TTL9 = TTL9 + 1
                LastestTime1 = os.time()
            end
            if TTL9 > 60 then _SgHopServer() return end
            local zombies = {}
            for _, enemy in ipairs(Services.Workspace.Enemies:GetChildren()) do
                if enemy.Name == "Living Zombie" then
                    table.insert(zombies, enemy)
                end
            end
            if #zombies < 6 then
                SetTask('MainTask', 'Soul Guitar: Waiting Living Zombies (' .. #zombies .. '/6)')
                TweenController.Create(ScriptStorage.MobRegions["Living Zombie"][1] + Vector3.new(0, 30, 0))
            else
                local startT = os.time()
                for idx, zombie in ipairs(zombies) do repeat
                    local hum  = zombie:FindFirstChild("Humanoid")
                    local root = zombie:FindFirstChild("HumanoidRootPart")
                    if not hum or not root then break end
                    while task.wait() and hum.Health > 7000 do
                        SetTask('MainTask', 'Soul Guitar: Weakening zombie ' .. idx .. '/' .. #zombies)
                        FunctionsHandler.LocalPlayerController.Methods.EquipTool:Call('Melee')
                        if os.time() - startT > 60 then _SgHopServer() return end
                        TweenController.Create(root.CFrame + Vector3.new(0, 50, 0))
                        pcall(function() _G.FastAttack = os.time() end)
                    end
                 until true end
                SetTask("MainTask", 'Soul Guitar: Finishing all Living Zombies')
                local killT = os.time()
                while workspace.Enemies:FindFirstChild("Living Zombie") and task.wait() do
                    if os.time() - killT > 60 then _SgHopServer() return end
                    CombatController.Attack('Living Zombie')
                end
                TTL9 = 0
            end
        elseif k == 3 then
            SetTask('SubTask', '🎸 Soul Guitar: Placard puzzle')
            local castle = workspace.Map["Haunted Castle"]
            while CaculateDistance(CFrame.new(-8800.0, 178, 6033)) > 10 do
                task.wait()
                SetTask("MainTask", "Soul Guitar: Completing placards...")
                TweenController.Create(CFrame.new(-8800.0, 178, 6033))
            end
            for placadName, dir in pairs({
                Placard1 = "Right", Placard2 = "Right", Placard3 = "Left",
                Placard4 = "Right", Placard5 = "Left", Placard6 = "Left", Placard7 = "Left"
            }) do
                pcall(function() fireclickdetector(castle[placadName][dir].ClickDetector) end)
            end
        elseif k == 4 then
            SetTask('SubTask', '🎸 Soul Guitar: Ghost task')
            Remotes.CommF_:InvokeServer("GuitarPuzzleProgress", "Ghost")
        elseif k == 5 then
            SetTask('SubTask', '🎸 Soul Guitar: Trophy puzzle')
            if CaculateDistance(CFrame.new(-9530.0126953125, 6.104853630065918, 6054.83349609375)) > 30 then
                TweenController.Create(CFrame.new(-9530.0126953125, 6.104853630065918, 6054.83349609375))
            else
                local tablet = workspace.Map['Haunted Castle'].Tablet
                for _, segName in pairs(BlankTablets) do
                    local seg = tablet[segName]
                    if seg and seg.Line.Rotation.Z ~= 0 then
                        repeat task.wait() fireclickdetector(seg.ClickDetector)
                        until seg.Line.Rotation.Z == 0
                    end
                end
                for segName, trophyName in pairs(Trophy) do
                    pcall(function()
                        local handle = workspace.Map["Haunted Castle"].Trophies.Quest[trophyName].Handle
                        local rotPart = tostring(handle.CFrame):split(", ")[4]
                        local targetRot = (rotPart == "1" or rotPart == "-1") and "90" or "180"
                        local seg = tablet[segName]
                        if seg and not string.find(tostring(seg.Line.Rotation.Z), targetRot) then
                            repeat task.wait() fireclickdetector(seg.ClickDetector)
                            until string.find(tostring(seg.Line.Rotation.Z), targetRot)
                        end
                    end)
                end
            end
        elseif k == 6 then
            SetTask('SubTask', '🎸 Soul Guitar: Pipe puzzle')
            for pipeName, colorName in pairs(Pipes) do
                pcall(function()
                    local pipe = workspace.Map['Haunted Castle']['Lab Puzzle'].ColorFloor.Model[pipeName]
                    if pipe and pipe.BrickColor.Name ~= colorName then
                        repeat task.wait() fireclickdetector(pipe.ClickDetector)
                        until pipe.BrickColor.Name == colorName
                    end
                end)
            end
            Remotes.CommF_:InvokeServer('soulGuitarBuy')
        elseif k == 8 then
            SetTask('SubTask', '🎸 Soul Guitar: Buying Skull Guitar')
            Remotes.CommF_:InvokeServer('soulGuitarBuy')
        end
    end)
    FunctionsHandler.Tushita:RegisterMethod("Refresh", function()
        if ScriptStorage.Backpack.Tushita then return end
        if ScriptStorage.PlayerData.Level < 2000 then return end
        if SeaIndex ~= 3 then return end
        TushitaProgress = TushitaProgress or Remotes.CommF_:InvokeServer("TushitaProgress")
        if not TushitaProgress.OpenedDoor then
            if ScriptStorage.Enemies["rip_indra True Form"] then
                TushitaProgress = nil
                return 1
            end
        else
            if ScriptStorage.Enemies['Longma'] then
                TushitaProgress = nil
                return 2
            end
        end
    end)
    FunctionsHandler.Tushita:RegisterMethod('Start', function(k)
        if k == 1 then
            SetTask('SubTask', '🗡️ Tushita: Placing torches (Step 1)')
            alert('Auto Tushita', 'Placing torches...')
            TweenController.Create(CFrame.new(5714, math.random(19, 21), 256))
            if ScriptStorage.Tools["Holy Torch"] then
                for W = 1, 5 do Remotes.CommF_:InvokeServer("TushitaProgress", "Torch", W) end
                return true
            end
        elseif k == 2 then
            SetTask('SubTask', '🗡️ Tushita: Defeating Longma (Step 2)')
            alert("Auto Tushita", "Defeating Longma")
            CombatController.Attack("Longma")
        end
    end)
    FunctionsHandler.CursedDualKatana:RegisterMethod("Refresh", function()
        if not Config.Items.CursedDualKatana then return end
        local k = ScriptStorage.Backpack
        if ScriptStorage.PlayerData.Level < 2200 then return end
        if k["Cursed Dual Katana"] then return end
        if not k.Tushita or (k.Tushita.Mastery or 0) < 350 or not k.Yama or (k.Yama.Mastery or 0) < 350 then
            return {"trainSwords"}
        end
        if SeaIndex ~= 3 then return end
        local k = CdkProgess or Remotes.CommF_:InvokeServer("CDKQuest", 'Progress') or 'uwu'
        if not k or k == 'uwu' then return end
        if workspace.Map.Turtle.Cursed:FindFirstChild("Breakable") then
            alert('Cursed Dual Katana', 'Open Door')
            return {"break"}
        end
        local W = {Good = 'Tushita', Evil = 'Yama'}
        if k.Good == 4 and k.Evil == 4 then
            print("burn 2")
            return {'burn 2'}
        end
        if k.Good == 3 or k.Evil == 3 then
            print('burn 1')
            return {"burn"}
        end
        if k.Opened then
            for h, X in pairs(k) do
                if h ~= 'Opened' and h ~= "Finished" and X < 3 then
                    print(h, X)
                    ScriptStorage.CdkCache = {h, X + 1}
                    if not ScriptStorage.Tools[W[h]] then Remotes.CommF_:InvokeServer('LoadItem', W[h]) end
                    alert("Cursed Dual Katana", "Start " .. tostring(W[h]) .. ' ' .. tostring(h))
                    Remotes.CommF_:InvokeServer('CDKQuest', 'StartTrial', h)
                    SetTask("MainTask", "Cursed Dual Katana - " .. tostring(W[h]) .. ' ' .. tostring(h))
                    return false
                end
            end
        end
        local k = ScriptStorage.CdkCache
        if not k then return end
        local W, h = k[1], k[2]
        if W == "Evil" and h == 3 then
            local HALLOW_SUMMON_CF = CFrame.new(-8932.86, 143.258, 6063.31)
            if ScriptStorage.Enemies['Soul Reaper'] then
                return k
            end
            local hasHallow = ScriptStorage.Backpack["Hallow Essence"]
                or (LocalPlayer.Character and LocalPlayer.Character:FindFirstChild("Hallow Essence"))
            if hasHallow then
                SetTask('SubTask', 'CDK Quest / Dùng Hallow Essence triệu hồi Soul Reaper')
                TweenController.Create(HALLOW_SUMMON_CF)
                if CaculateDistance(HALLOW_SUMMON_CF) <= 8 then
                    FunctionsHandler.LocalPlayerController.Methods.EquipTool:Call("Hallow Essence")
                end
                return
            else
                local bonesCount = Remotes.CommF_:InvokeServer("Bones", "Check")
                SetTask('SubTask', 'CDK Quest / Farm Bones cho Hallow Essence (' .. tostring(bonesCount) .. '/500)')
                if BoneRollStep("Hallow Essence", "CDK Quest") then return end
                if not ScriptStorage.Enemies["Reborn Skeleton"] and not ScriptStorage.Enemies["Living Zombie"]
                    and not ScriptStorage.Enemies["Demonic Soul"] and not ScriptStorage.Enemies["Posessed Mummy"] then
                    SetTask('SubTask', 'CDK Quest / Di chuyển tới Haunted Castle farm Bones')
                    TweenController.Create(HAUNTED_CASTLE_BONES_CF)
                    return
                end
                CombatController.Attack({"Reborn Skeleton", "Living Zombie", "Demonic Soul", "Posessed Mummy"})
                return
            end
        elseif W == 'Good' then
            if h == 2 then
                SetTask("SubTask", 'CDK Quest / Waiting until pirate raid started')
                return
            elseif h == 3 and not ScriptStorage.Enemies["Cake Queen"] then
                Hop()
                SetTask('SubTask', "CDK Quest / Waiting until Cake Queen boss spawned")
                return
            end
        end
        return k
    end)
    FunctionsHandler.CursedDualKatana:RegisterMethod("GetHazeMon", function()
        local k = {}
        for _, W in pairs(LocalPlayer.QuestHaze:GetChildren()) do if W.Value > 0 then table.insert(k, W) end end
        table.sort(k, function(W, h) return CaculateDistance(W:GetAttribute('Position')) < CaculateDistance(h:GetAttribute('Position')) end)
        return tostring(k[1])
    end)
    FunctionsHandler.CursedDualKatana:RegisterMethod("DoDimension", function(k)
        local mapName = string.gsub(k, ' ', "")
        local t0 = os.time()
        PortalBrick, ExitDoor = nil, nil
        local VIM = game:GetService("VirtualInputManager")
        local hrp = function() return LocalPlayer.Character and LocalPlayer.Character:FindFirstChild("HumanoidRootPart") end
        repeat
            task.wait()
            if os.time() - t0 > 60 then return end
            local r = hrp()
            if r then pcall(TweenController.Create, r.CFrame) end
        until os.time() - TorchEnabledTime < 10 or workspace.Map:FindFirstChild(mapName)
        local loopStart = os.time()
        local exitDoor, brick
        repeat
            task.wait(0.1)
            if os.time() - loopStart > 300 then break end
            local dim = workspace.Map:FindFirstChild(mapName)
            if not dim then
                SetTask('SubTask', 'CDK | Chờ ' .. mapName .. ' load...')
            else
                SetTask('SubTask', 'CDK | ' .. mapName .. ' — đốt torch / diệt quái')
                for _, h in pairs(dim:GetChildren()) do
                    if string.find(h.Name, "Torch") then
                        local prompt = h:FindFirstChild("ProximityPrompt", true)
                        if prompt and prompt.Enabled then
                            local r = hrp()
                            if r then
                                pcall(TweenController.Cancel)
                                local ok, cf = pcall(function() return h:IsA("BasePart") and h.CFrame or h:GetPivot() end)
                                if ok and cf then r.CFrame = cf + Vector3.new(0, 3, 0) end
                                prompt.HoldDuration = 0
                                task.wait(0.5)
                                pcall(function()
                                    VIM:SendKeyEvent(true, "E", 0, game)
                                    VIM:SendKeyEvent(false, "E", 0, game)
                                end)
                                pcall(fireproximityprompt, prompt)
                                task.wait(0.5)
                            end
                        end
                    end
                end
                for _, mob in pairs(workspace.Enemies:GetChildren()) do
                    local mh = mob:FindFirstChild("HumanoidRootPart")
                    local mhum = mob:FindFirstChild("Humanoid")
                    if mh and mhum and mhum.Health > 0 and CaculateDistance(mh.CFrame) < 1000 then
                        pcall(CombatController.Attack, mob.Name)
                        break
                    end
                end
                exitDoor = dim:FindFirstChild("Exit")
                if exitDoor then
                    brick = tostring(exitDoor.BrickColor)
                    ExitDoor, PortalBrick = exitDoor, brick
                end
            end
        until brick == 'Olive' or brick == "Cloudy grey"
        if ExitDoor then
            local tExit = os.time()
            DoneCdkTick = 0
            while os.time() - DoneCdkTick > 15 and os.time() - tExit < 60 do
                task.wait()
                pcall(TweenController.Create, ExitDoor.CFrame + Vector3.new(0, math.random(1, 5), 0))
            end
        end
        Hop()
    end)
    FunctionsHandler.CursedDualKatana:RegisterMethod("Start", function(k)
        local W = workspace.Map.Turtle.Cursed
        if k[1] == "trainSwords" then
            local bp = ScriptStorage.Backpack
            local tushitaMastery = bp.Tushita and bp.Tushita.Mastery or 0
            local yamaMastery    = bp.Yama and bp.Yama.Mastery or 0
            local swordToTrain = nil
            if not bp.Tushita then
                swordToTrain = "buy_tushita"
            elseif tushitaMastery < 350 then
                swordToTrain = "Tushita"
            elseif not bp.Yama then
                swordToTrain = "buy_yama"
            elseif yamaMastery < 350 then
                swordToTrain = "Yama"
            end
            if swordToTrain == "buy_tushita" or swordToTrain == "buy_yama" then
                SetTask('MainTask', 'CDK Prep | Chưa có ' .. (swordToTrain == "buy_tushita" and "Tushita" or "Yama") .. ' — chờ Tushita/Yama handler mua')
                return
            end
            SetTask('MainTask', string.format('CDK Prep | Tushita %d/350, Yama %d/350', tushitaMastery, yamaMastery))
            if swordToTrain then
                pcall(function()
                    FunctionsHandler.LocalPlayerController.Methods.EquipTool:Call(swordToTrain)
                end)
            end
            if not ScriptStorage.Enemies["Reborn Skeleton"] and not ScriptStorage.Enemies["Living Zombie"]
                and not ScriptStorage.Enemies["Demonic Soul"] and not ScriptStorage.Enemies["Posessed Mummy"] then
                SetTask('SubTask', 'CDK Prep | Di chuyển tới Haunted Castle')
                TweenController.Create(HAUNTED_CASTLE_BONES_CF)
                return
            end
            CombatController.Attack({"Reborn Skeleton", "Living Zombie", "Demonic Soul", "Posessed Mummy"})
            return
        end
        if k[1] == 'break' then
            SetTask('SubTask', '⚔️ CDK: Opening door')
            TweenController.Create(workspace.Map.Turtle.Cursed.Breakable.CFrame)
            Remotes.CommF_:InvokeServer('CDKQuest', "OpenDoor")
            Remotes.CommF_:InvokeServer("CDKQuest", "OpenDoor", true)
            workspace.Map.Turtle.Cursed.Breakable:Destroy()
            CdkProgess = nil
            return
        end
        if k[1] == "burn 2" then
            SetTask('SubTask', '⚔️ CDK: Burning pedestals (step 2)')
            if workspace.Map.Turtle.Cursed.Pedestal3.ProximityPrompt.Enabled then
                fireproximityprompt(workspace.Map.Turtle.Cursed.Pedestal3.ProximityPrompt)
                task.wait(1)
                pcall(function() LocalPlayer.Character.Humanoid.Health = 0 end)
                task.wait(5)
            else
                CDKAttempts = (CDKAttempts or 0) + 1
                TweenController.Create(CFrame.new(-12341.66796875, 603.3455810546875, -6550.6064453125))
                task.wait(3)
                pcall(function() LocalPlayer.Character.Humanoid.Health = 0 end)
                task.wait(3)
                if CDKAttempts > 5 then Hop() end
                CdkProgess = nil
            end
        elseif k[1] == "burn" then
            SetTask('SubTask', '⚔️ CDK: Burning pedestals')
            for W = 1, 3, 1 do
                local h = workspace.Map.Turtle.Cursed:FindFirstChild("Pedestal" .. W)
                if workspace.Map.Turtle.Cursed:FindFirstChild('Pedestal' .. W).ProximityPrompt.Enabled then
                    repeat
                        task.wait()
                        TweenController.Create(workspace.Map.Turtle.Cursed:FindFirstChild('Pedestal' .. W).CFrame)
                    until CaculateDistance(workspace.Map.Turtle.Cursed:FindFirstChild("Pedestal" .. W).CFrame) < 5
                    fireproximityprompt(workspace.Map.Turtle.Cursed:FindFirstChild("Pedestal" .. W).ProximityPrompt)
                    task.wait(3)
                    pcall(function() LocalPlayer.Character.Humanoid.Health = 0 end)
                end
                CdkProgess = nil
            end
        elseif k[1] == 'Evil' then
            if k[2] == 1 then
                SetTask('SubTask', '⚔️ CDK: Evil trial - Forest Pirate')
                local W = ScriptStorage.Enemies["Forest Pirate"]
                TweenController.Create((W and W.HumanoidRootPart.CFrame) or ScriptStorage.MobRegions["Forest Pirate"][0])
                CdkProgess = nil
            elseif k[2] == 2 then
                SetTask('SubTask', '⚔️ CDK: Evil trial - Haze monster')
                CombatController.Attack(FunctionsHandler.CursedDualKatana.Methods.GetHazeMon:Call())
                CdkProgess = nil
            elseif k[2] == 3 then
                SetTask('SubTask', '⚔️ CDK: Evil trial - Soul Reaper')
                Report("found cdk yama 3")
                while not (os.time() - TorchEnabledTime < 100 or not ScriptStorage.Enemies["Soul Reaper"]) do
                    print("tweening to soul reaper")
                    task.wait()
                    if FunctionsHandler.RaidController.Methods.GetCurrentRaidIsland:Call() then
                        pcall(function() LocalPlayer.Character.Humanoid.Health = 0 end)
                    end
                    TweenController.Create(ScriptStorage.Enemies["Soul Reaper"]:GetModelCFrame())
                end
                if not ScriptStorage.Enemies["Soul Reaper"] then return end
                FunctionsHandler.CursedDualKatana.Methods.DoDimension.Callback("Hell Dimension")
                CdkProgess = nil
            end
        else
            if k[2] == 1 then
                SetTask('SubTask', '⚔️ CDK: Good trial - Boat Dealer')
                for _, W in pairs(game.ReplicatedStorage.NPCs:GetChildren()) do
                    if W.Name == "Luxury Boat Dealer" then
                        repeat
                            task.wait()
                            if os.time() - DoneCdkTick < 15 then return end
                            game.Players.LocalPlayer.Character.HumanoidRootPart.CFrame = (W:GetModelCFrame())
                            RealNPC = nil
                            for _, h in pairs(workspace.NPCs:GetChildren()) do
                                if CaculateDistance(h:GetModelCFrame(), W:GetModelCFrame()) < 20 then
                                    RealNPC = h
                                    break
                                end
                            end
                        until CaculateDistance(W:GetModelCFrame()) < 5 and RealNPC
                        Remotes.CommF_:InvokeServer("CDKQuest", "BoatQuest", RealNPC)
                    end
                end
                CdkProgess = nil
            elseif k[2] == 3 then
                SetTask('SubTask', '⚔️ CDK: Good trial - Cake Queen')
                repeat
                    task.wait()
                    print('attacking cage queen')
                    CombatController.Attack("Cake Queen")
                until os.time() - TorchEnabledTime < 10 or not ScriptStorage.Enemies['Cake Queen']
                TweenController.Create(LocalPlayer.Character.HumanoidRootPart.CFrame)
                Report('Cake Queen')
                FunctionsHandler.CursedDualKatana.Methods.DoDimension.Callback("Heavenly Dimension")
                CdkProgess = nil
            end
        end
    end)
    local k = {Listeners = {}}
    TorchEnabledTime = 0
    DoneCdkTick = 0
    getgenv().NotificationCallBack = (function(W)
        for h, X in pairs(k.Listeners) do
            if string.find(string.lower(W), string.lower(h)) then X(W) end
        end
    end)
    function k:RegisterNotifyListener(W, h) k.Listeners[W] = h end
    k:RegisterNotifyListener('go!', function() LastRaidAlert = os.time() end)
    k:RegisterNotifyListener('raid', function() LastRaidAlert2 = os.time() end)
    k:RegisterNotifyListener("been spotted approaching", function() FunctionsHandler.PirateRaid:Set('Senque', os.time()) end)
    k:RegisterNotifyListener('job', function() FunctionsHandler.PirateRaid:Set('Senque', 0) end)
    k:RegisterNotifyListener("level", function() AddPoint() end)
    k:RegisterNotifyListener("torch", function() TorchEnabledTime = os.time() end)
    k:RegisterNotifyListener("scroll reacts", function() DoneCdkTick = os.time() end)
    k:RegisterNotifyListener("elite", function()
        FunctionsHandler.Yama:Set('EliteCount', Remotes.CommF_:InvokeServer("EliteHunter", "Progress"))
        alert("[MeyyHub ] ", "Elite defeated: " .. tostring(FunctionsHandler.Yama:Get("EliteCount") or 'n/a'))
    end)
    k:RegisterNotifyListener('the raid with', function()
        if ScriptStorage.PlayerData.Level < MaxLevel then return end
        Remotes.CommF_:InvokeServer('Awakener', "Awaken")
    end)
    k:RegisterNotifyListener('quest completed', function()
        J:RefreshQuest()
        task.wait()
        if not J:GetCurrentClaimQuest() then J:MarkAsCompleted() end
    end)
    local k
    k = hookfunction(require(game.ReplicatedStorage.Notification).new, function(W, h)
        v21 = tostring(tostring(W or '') .. tostring(h or "")) or ""
        getgenv().NotificationCallBack(v21)
        return k(W, h)
    end)
    if SeaIndex ~= 1 then end
    function IfTableHaveIndex(k) for W in pairs(k) do return true end end
    print(1)
    function GetServers()
        if LastServersDataPulled then
            if os.time() - LastServersDataPulled < 60 then return CachedServers end
        end
        for k = 1, 100, 1 do
            local W = game:GetService("ReplicatedStorage"):WaitForChild("__ServerBrowser"):InvokeServer(k)
            if IfTableHaveIndex(W) then
                LastServersDataPulled = os.time()
                CachedServers = W
                return W
            end
        end
    end
    spawn(function()
        GetServers()
        while task.wait(90) do GetServers() end
    end)
    function Hop(k, W)
        local h = GetServers()
        local X = {}
        for w, D in pairs(h) do
            table.insert(X, {JobId = w, Players = D.Count, LastUpdate = D.__LastUpdate, Region = D.Region})
        end
        print(#X, "servers received")
        for h = 1, #X do
            while task.wait() do
                local h = math.random(1, #X)
                ServerData = X[h]
                if ServerData then
                    if not k or ServerData.Players < k then
                        if not W or ServerData.Regoin == W then
                            print("Found Server:", ServerData.JobId, "Player Count:", ServerData.Players, 'Region:', ServerData.Region)
                            break
                        end
                    end
                end
            end
        end
        print('Teleporting to', ServerData.JobId, "..")
        game:GetService("ReplicatedStorage"):WaitForChild('__ServerBrowser'):InvokeServer("teleport", ServerData.JobId)
    end
    LowHop = function(_, k)
        local k = {}
        local W = game:HttpGet('https://games.roblox.com/v1/games/' .. game.PlaceId .. '/servers/Public?sortOrder=Asc&limit=100&excludeFullGames=true')
        local h = game:GetService("HttpService"):JSONDecode(W)
        if h and h.data then
            for _, W in next, h.data do
                if type(W) == "table" and tonumber(W.playing) and tonumber(W.maxPlayers) and W.playing < 5 and W.id ~= JobId then
                    table.insert(k, 1, W.id)
                end
            end
        end
        if #k > 0 then
            game:GetService("TeleportService"):TeleportToPlaceInstance(game.PlaceId, k[math.random(1, #k)], game.Players.LocalPlayer)
        else
            return alert('Serverhop', "Couldn't find a server.")
        end
    end
    do
        local HttpService = game:GetService("HttpService")
        local TeleportService = game:GetService("TeleportService")
        local LP = game:GetService("Players").LocalPlayer
        local BASE = "https://api.quantumonyx.cc/api/logs/"
        local ENDPOINTS = {ripindra = "ripindra", doughking = "doughking", fullmoon = "fullmoon", darkbeard = "darkbeard", soulreaper = "soulreaper", cakeprince = "cakeprince", pirate = "pirate"}
        local CFGKEY = {ripindra = "RipIndra", doughking = "DoughKing", fullmoon = "FullMoon", darkbeard = "Darkbeard", soulreaper = "SoulReaper", cakeprince = "CakePrince", pirate = "PirateRaid"}
        local MAXAGE = {darkbeard = 90, pirate = 150, fullmoon = 480}
        local DEFAULT_AGE = 85
        local SEA2 = {[4442272183] = true, [79091703265657] = true}
        local SEA3 = {[7449423635] = true, [100117331123089] = true, [6516141723] = true}
        local ALPHABET = "4vB1jY6tF3hD8pL5cG0sAkQ9mZ2xW7nR"
        local BASE8 = {{7, 9}, {5, 9}, {12, 21}, {6, 21}, {9, 15}, {9, 13}, {21, 20}, {21, 14}}
        local TRIED_FILE = "KsHub/.qo_tried.json"
        local TRIED_TTL = 900
        local UUID_PAT = "^%x%x%x%x%x%x%x%x%-%x%x%x%x%-%x%x%x%x%-%x%x%x%x%-%x%x%x%x%x%x%x%x%x%x%x%x$"
        local initClock = os.clock()
        local hopping = false
        local busyUntil = 0
        local lastFetch = {}
        local triedCache = nil
        local ridx = {}
        for i = 1, #ALPHABET do ridx[string.sub(ALPHABET, i, i)] = i - 1 end
        local function grace(ep)
            if ep == "darkbeard" then return 0.5 end
            if ep == "fullmoon" then return 6 end
            return 10
        end
        local function cooldown(ep)
            if ep == "darkbeard" then return 5 end
            return 15
        end
        local function enabled(ep)
            local cfg = Config and Config.HopAPI
            if cfg == false then return false end
            if type(cfg) == "table" then
                if cfg.Enabled == false then return false end
                local key = CFGKEY[ep]
                if key and cfg[key] == false then return false end
            end
            return true
        end
        local function ageOf(ts)
            if type(ts) ~= "string" or #ts < 19 then return nil end
            local y, m, d, hh, mm, ss = ts:match("^(%d%d%d%d)%-(%d%d)%-(%d%d)[T ](%d%d):(%d%d):(%d%d)")
            if not y then return nil end
            local ok, age = pcall(function()
                local nowE = os.time(os.date("!*t", os.time()))
                local eE = os.time({year = tonumber(y), month = tonumber(m), day = tonumber(d), hour = tonumber(hh), min = tonumber(mm), sec = tonumber(ss)})
                return nowE - eE
            end)
            if ok and type(age) == "number" then return age end
            return nil
        end
        local function loadTried()
            local now = os.time()
            if type(triedCache) ~= "table" then
                triedCache = {}
                pcall(function()
                    if isfile and isfile(TRIED_FILE) then
                        local raw = readfile(TRIED_FILE)
                        if type(raw) == "string" and #raw > 2 then
                            local parsed = HttpService:JSONDecode(raw)
                            if type(parsed) == "table" then
                                for k, v in pairs(parsed) do
                                    if type(k) == "string" and type(v) == "number" and (now - v) < TRIED_TTL then triedCache[k] = v end
                                end
                            end
                        end
                    end
                end)
            else
                for k, v in pairs(triedCache) do
                    if type(v) ~= "number" or (now - v) >= TRIED_TTL then triedCache[k] = nil end
                end
            end
            return triedCache
        end
        local function markTried(jobId)
            if type(jobId) ~= "string" or #jobId < 8 then return end
            local map = loadTried()
            map[string.lower(jobId)] = os.time()
            pcall(function()
                if isfolder and makefolder and not isfolder("KsHub") then makefolder("KsHub") end
                if writefile then writefile(TRIED_FILE, HttpService:JSONEncode(map)) end
            end)
        end
        local function decode(raw)
            if type(raw) ~= "string" then return nil end
            local trimmed = raw:gsub("^%s+", ""):gsub("%s+$", "")
            if trimmed:match(UUID_PAT) then return string.lower(trimmed) end
            local inner = trimmed:gsub("^%.+", ""):gsub("%.+$", "")
            if #inner ~= 89 then return nil end
            local chars = {}
            for i = 0, 35 do
                local pos = math.floor(i / 2) * 5 + (i % 2) * 2 + 1
                local c1 = ridx[string.sub(inner, pos, pos)]
                local c2 = ridx[string.sub(inner, pos + 1, pos + 1)]
                if c1 == nil or c2 == nil then return nil end
                local b = BASE8[(i % 8) + 1]
                local sh = math.floor(i / 8) * 8
                local lo = (c1 - (b[1] + sh)) % 32
                local hi = (c2 - (b[2] + sh)) % 32
                local code = hi * 32 + lo
                if code < 32 or code > 126 then return nil end
                chars[i + 1] = string.char(code)
            end
            local uuid = string.lower(table.concat(chars))
            if not uuid:match(UUID_PAT) then return nil end
            return uuid
        end
        local function httpGet(url)
            local reqFn = http_request or request or (syn and syn.request) or (fluxus and fluxus.request)
            if type(reqFn) == "function" then
                local ok, res = pcall(reqFn, {Url = url, Method = "GET", Headers = {["User-Agent"] = "Roblox/WinInet", Accept = "application/json"}})
                if ok and type(res) == "table" and type(res.Body) == "string" and #res.Body > 0 then
                    local code = tonumber(res.StatusCode or res.Status) or 200
                    if code >= 200 and code < 300 then return res.Body end
                end
            end
            local ok2, body = pcall(function() return game:HttpGet(url) end)
            if ok2 and type(body) == "string" and #body > 0 then return body end
            return nil
        end
        local function fetch(ep)
            if not ENDPOINTS[ep] then return {} end
            if ep == "darkbeard" and SeaIndex ~= 2 then return {} end
            if ep ~= "darkbeard" and SeaIndex ~= 3 then return {} end
            local body = httpGet(BASE .. ENDPOINTS[ep])
            if not body then return {} end
            local ok, decoded = pcall(function() return HttpService:JSONDecode(body) end)
            if not ok or type(decoded) ~= "table" then return {} end
            local list = decoded[ep]
            if type(list) ~= "table" then list = decoded end
            local tried = loadTried()
            local curJob = string.lower(tostring(game.JobId or ""))
            local curPlace = tonumber(game.PlaceId) or 0
            local maxAge = MAXAGE[ep] or DEFAULT_AGE
            local byJob = {}
            local limit = math.min(#list, 200)
            for i = 1, limit do
                local e = list[i]
                if type(e) == "table" then
                    local pid = tonumber(e.placeId)
                    local jobId = decode(e.jobId)
                    local curP, maxP = tostring(e.players or ""):match("^%s*(%d+)%s*/%s*(%d+)%s*$")
                    curP = tonumber(curP)
                    maxP = tonumber(maxP)
                    local okPlace = false
                    if pid then
                        if ep == "darkbeard" then okPlace = SEA2[pid] == true else okPlace = SEA3[pid] == true end
                        if pid == curPlace then okPlace = true end
                    end
                    if jobId and okPlace then
                        local ts = tostring(e.timestamp or "")
                        local prev = byJob[jobId]
                        if (not prev) or ts >= prev.ts then
                            byJob[jobId] = {jobId = jobId, placeId = pid, players = tostring(e.players), cur = curP, max = maxP, ts = ts, age = ageOf(ts)}
                        end
                    end
                end
            end
            local out = {}
            for jobId, it in pairs(byJob) do
                if jobId ~= curJob and not tried[jobId] and it.cur and it.max and it.max > 0 and it.cur < it.max then
                    if it.age and it.age >= -120 and it.age <= maxAge then table.insert(out, it) end
                end
            end
            table.sort(out, function(a, b)
                local ar = a.cur <= (a.max - 2)
                local br = b.cur <= (b.max - 2)
                if ar ~= br then return ar end
                if a.ts ~= b.ts then return a.ts > b.ts end
                return a.cur < b.cur
            end)
            return out
        end
        HopApi = {}
        function HopApi.Busy() return hopping or os.clock() < busyUntil end
        function HopApi.Ready(ep)
            if not enabled(ep) then return false end
            if HopApi.Busy() then return false end
            if os.clock() - initClock < grace(ep) then return false end
            local last = lastFetch[ep]
            if last and os.clock() - last < cooldown(ep) then return false end
            return true
        end
        function HopApi.Hop(ep, label)
            if not HopApi.Ready(ep) then return false end
            lastFetch[ep] = os.clock()
            hopping = true
            local started = false
            local failConn, stateConn
            local okRun = pcall(function()
                local cands = fetch(ep)
                if #cands == 0 then
                    SetTask("SubTask", "API hop [" .. tostring(label or ep) .. "]: chưa có server phù hợp")
                    return
                end
                local browser = game:GetService("ReplicatedStorage"):WaitForChild("__ServerBrowser", 5)
                if not browser then return end
                markTried(tostring(game.JobId or ""))
                local failed = false
                local inProgress = false
                local targetPlace, targetJob
                local retryDelay = 1
                failConn = TeleportService.TeleportInitFailed:Connect(function(player, result, errMsg, placeId)
                    if player ~= LP or tonumber(placeId) ~= tonumber(targetPlace) then return end
                    failed = true
                    if string.find(string.lower(tostring(result)), "flood", 1, true) then retryDelay = 15 end
                end)
                if LP.OnTeleport then
                    stateConn = LP.OnTeleport:Connect(function(state)
                        if state == Enum.TeleportState.InProgress then inProgress = true
                        elseif state == Enum.TeleportState.Failed then failed = true end
                    end)
                end
                local maxTry = math.min(#cands, 8)
                for i = 1, maxTry do
                    if _G.Stop then return end
                    local cand = cands[i]
                    failed = false
                    inProgress = false
                    retryDelay = 1
                    targetPlace = cand.placeId
                    targetJob = cand.jobId
                    markTried(cand.jobId)
                    SetTask("MainTask", "API Hop [" .. tostring(label or ep) .. "] -> " .. string.sub(cand.jobId, 1, 8) .. " (" .. cand.players .. ")")
                    local okTp = pcall(function() browser:InvokeServer("teleport", cand.jobId) end)
                    if okTp then
                        local t0 = os.clock()
                        while (not failed) and (not inProgress) and (os.clock() - t0) < 10 and (not _G.Stop) do task.wait(0.1) end
                        if inProgress and not failed then
                            task.wait(1.5)
                            if not failed then started = true return end
                        end
                    end
                    SetTask("SubTask", "API hop: server " .. string.sub(cand.jobId, 1, 8) .. " lỗi, thử server khác")
                    task.wait(retryDelay)
                end
            end)
            hopping = false
            if started then
                busyUntil = os.clock() + 30
            else
                if failConn then pcall(function() failConn:Disconnect() end) end
                if stateConn then pcall(function() stateConn:Disconnect() end) end
            end
            return okRun and started
        end
        local function tagToEp(tag)
            local t = string.lower(tostring(tag))
            if string.find(t, "darkbeard", 1, true) then return "darkbeard" end
            if string.find(t, "moon", 1, true) then return "fullmoon" end
            if string.find(t, "dough", 1, true) then return "doughking" end
            if string.find(t, "indra", 1, true) then return "ripindra" end
            if string.find(t, "soul reaper", 1, true) or string.find(t, "soulreaper", 1, true) then return "soulreaper" end
            if string.find(t, "cake prince", 1, true) or string.find(t, "cakeprince", 1, true) then return "cakeprince" end
            if string.find(t, "pirate", 1, true) then return "pirate" end
            return nil
        end
        local lastPlain = 0
        function HopTag(tag)
            if HopApi.Busy() then
                SetTask("SubTask", "Đang chuyển server...")
                task.wait(1)
                return
            end
            local ep = tagToEp(tag)
            if ep and enabled(ep) then
                if os.clock() - initClock < grace(ep) then
                    SetTask("SubTask", "Vừa vào server - đợi trước khi hop (" .. tostring(tag) .. ")")
                    task.wait(1)
                    return
                end
                if HopApi.Hop(ep, tag) then return end
            end
            if os.clock() - lastPlain < 20 then
                SetTask("SubTask", "Chờ hop tiếp (" .. tostring(tag) .. ")")
                task.wait(1)
                return
            end
            lastPlain = os.clock()
            SetTask("MainTask", "Hop server thường: " .. tostring(tag))
            pcall(function() Hop() end)
        end
    end
    Storage = {WRITE_DELAY = .5, Data = {}}
    Services = {}
    setmetatable(Services, {__index = function(_, k) return game:GetService(k) end})
    LocalPlayer = game.Players.LocalPlayer
    local k = ".storage_u_" .. tostring(LocalPlayer)
    function Decode(W) return Services.HttpService:JSONDecode(W) end
    function Encode(W) return Services.HttpService:JSONEncode(W) end
    print(5)
    function Storage.Set(W, h, X) W.Data[h] = X end
    function Storage.Get(W, h) return W.Data[h] end
    function Storage.Save(W) pcall(function() if writefile then writefile(k, Encode(W.Data)) end end) end
    if isfile and readfile and not isfile(k) then
        pcall(writefile, k, "{}")
        task.wait(1)
    end
    Storage.Data = {}
    if readfile then pcall(function() Storage.Data = Decode(readfile(k) or '{}') end) end
    spawn(function() while task.wait(Storage.WRITE_DELAY) do Storage:Save() end end)
    CreateTraceback('Initalize', "Initalizing script..")
    local k = {}
    SetTask("MainTask", 'Level Farming')
    SetTask("SubTask", "Idle")
    ParsingTimes = 0
    TaskLock = {name = nil, since = 0}
    local TaskBan = {}
    local TaskWarned = {}
    local function LevelFarmAtBoundary()
        local ok, res = pcall(function()
            local q = GetActiveQuestName()
            if q == nil then return true end
            if q == false then return true end
            return QuestDone()
        end)
        return (not ok) or res == true
    end
    function RefreshTasksData()
        if _G.Stop then return end
        local lockOn = not Config.Farm or Config.Farm.TaskLock ~= false
        if lockOn and TaskLock.name then
            local cur = TaskLock.name
            local h = FunctionsHandler[cur]
            local maxSec = ((Config.Farm and Config.Farm.TaskMaxMinutes) or 30) * 60
            local expired = cur ~= "SecretQuest" and os.clock() - TaskLock.since > maxSec
            local r
            if h and h.Initalized and not expired and h.Methods.Refresh then
                r = h.Methods.Refresh:Call(false)
            end
            if expired then
                TaskBan[cur] = os.clock() + 300
                print("[TaskLock] " .. cur .. " giữ lượt quá lâu -> buông, nghỉ 5 phút")
            end
            local mayYield = (cur == "LevelFarm" or cur == "MasteryFarm") and LevelFarmAtBoundary()
            if r and not mayYield then
                CurrentTask = cur
                h.Methods.Start:Call(r)
                return
            end
            TaskLock.name = nil
        end
        for _, W in pairs(TasksOrder) do
            local h = FunctionsHandler[W]
            if not h.Initalized then
                if not TaskWarned[W] then
                    print("[ Debug ] Task", W, "is not registered yet")
                    TaskWarned[W] = true
                end
            elseif not (TaskBan[W] and os.clock() < TaskBan[W]) then
                local refresh = h.Methods.Refresh
                local start = h.Methods.Start
                if refresh then
                    local res = refresh:Call(ParsingTimes < 100)
                    ParsingTimes = ParsingTimes + 1
                    if res and ParsingTimes > 100 then
                        CurrentTask = W
                        if lockOn then TaskLock.name = W TaskLock.since = os.clock() end
                        ScriptStorage.Interface.SetText('DebugLine', W)
                        start:Call(res)
                        return
                    end
                end
            end
        end
    end
    SetText('MainTextLabel', "Refreshing Player Items..")
    AddPoint()
    J:RefreshQuest()
    RefreshInventory()
    Remotes.CommE.OnClientEvent:Connect(function(...)
        local J = {...}
        if string.find(J[1], 'Item') then RefreshInventory() end
    end)
    RefreshRace()
    a.LocalPlayer.Idled:Connect(function()
        Services.VirtualUser:CaptureController()
        Services.VirtualUser:ClickButton2(Vector2.new())
    end)
    SetText("MainTextLabel", 'Loaded In ' .. tick() - StartTick .. 'ms!')
    local function GrayAndOptimize(object)
        if object:IsA("BasePart") or object:IsA("MeshPart") or object:IsA("UnionOperation") then
            object.Material = Enum.Material.Plastic
            object.Reflectance = 0
            if not object.Name:find("Handle") and not object.Name:find("Attachment") then
                pcall(function() object.Color = Color3.fromRGB(128, 128, 128) end)
            end
        end
        if object:IsA("Decal") or object:IsA("Texture") then
            object.Transparency = 1
        end
        if object:IsA("ParticleEmitter") or object:IsA("Trail") or object:IsA("Smoke") or object:IsA("Fire") then
            object.Enabled = false
        end
    end
    local function EnableFpsBoost()
        if not (Config.Configuration and Config.Configuration.FpsBoost) then return end
        task.spawn(function()
            pcall(function()
                Services.Lighting.GlobalShadows = false
                Services.Lighting.Brightness = 1
                Services.Lighting.Ambient = Color3.fromRGB(128, 128, 128)
                if settings and settings().Rendering then
                    settings().Rendering.QualityLevel = Enum.QualityLevel.Level01
                end
                for _, descendant in ipairs(workspace:GetDescendants()) do
                    pcall(GrayAndOptimize, descendant)
                end
                local function onCharacterAdded(character)
                    if not character then return end
                    task.wait(0.5)
                    for _, descendant in ipairs(character:GetDescendants()) do
                        pcall(GrayAndOptimize, descendant)
                    end
                end
                if LocalPlayer and LocalPlayer.Character then onCharacterAdded(LocalPlayer.Character) end
                LocalPlayer.CharacterAdded:Connect(onCharacterAdded)
                Services.Players.PlayerAdded:Connect(function(player)
                    player.CharacterAdded:Connect(onCharacterAdded)
                end)
                local GRAYABLE_CLASSES = {
                    BasePart = true, MeshPart = true, UnionOperation = true,
                    Decal = true, Texture = true, ParticleEmitter = true,
                    Trail = true, Smoke = true, Fire = true,
                }
                workspace.DescendantAdded:Connect(function(descendant)
                    if not (Config.Configuration and Config.Configuration.FpsBoost) then return end
                    if not GRAYABLE_CLASSES[descendant.ClassName] then return end
                    pcall(GrayAndOptimize, descendant)
                end)
                print("[✅ FPS Boost] Đã bật gray mode + giảm đồ hoạ (raw9jjs)")
            end)
        end)
    end
    EnableFpsBoost()
    QueueList = {}
    function NearbyHopHandler()
        do return end
        if NearbyHopHandlerDebounce and os.time() - NearbyHopHandlerDebounce < 10 then return end
        NearbyHopHandlerDebounce = os.time()
        for _, J in pairs(a:GetPlayers()) do
            local k = J and J.Character and J.Character:FindFirstChild("HumanoidRootPart") and J.Character.HumanoidRootPart.Position
            if k then
                local W = QueueList[J.Name]
                if not W then
                    QueueList[J.Name] = os.time()
                else
                    if os.time() - W > 30 then
                        if CaculateDistance(k) < 100 then
                            Hop('nearby plr')
                            task.wait(2)
                        else
                            QueueList[J.Name] = nil
                        end
                    end
                end
            end
        end
    end
    task.spawn(function()
        while task.wait() do
            if not _G.Stop then
                NearbyHopHandler()
                if LocalPlayer.Character:FindFirstChild('Humanoid') and LocalPlayer.Character.Humanoid.Sit then
                    LocalPlayer.Character.Humanoid:ChangeState(Enum.HumanoidStateType.Jumping)
                end
                pcall(RefreshPlayerData)
                local J = os.time() - timeee
                local r = J + OldSessionTime
                if writefile then pcall(writefile, ".tdif-" .. game.Players.LocalPlayer.Name, tostring(r)) end
                if ScriptStorage.Interface then
                    SetText('LiveTime', "Total Elapsed Time: " .. DispTime(r, true) .. ' Elapsed Time: ' .. DispTime(J, true))
                end
                RefreshDebounce = os.time()
            end
        end
    end)
    AddPoint()
    Remotes.CommF_:InvokeServer("Cousin", 'Buy')
    task.spawn(function()
        task.wait(Config.Configuration.AutoHopDelay)
        if not Config.Configuration.AutoHop then Hop('Autohop') end
    end)
    function SecretQuestHolds()
        local ok, res = pcall(function()
            if Config.Items.AutoSecretQuest == false then return false end
            if Storage:Get("SecretQuestDone") then return false end
            local lv = ScriptStorage.PlayerData.Level or 0
            return lv >= (Config.Items.SecretQuestStartLevel or 2800) and lv < 3000
        end)
        return ok and res or false
    end
    task.spawn(function()
        while task.wait(0.5) do
            if Config.AutoSea2 and not SecretQuestHolds() then
                pcall(function()
                    if ScriptStorage.PlayerData.Level >= 700 and SeaIndex == 1 then
                        _G.SeaTransitionActive = true
                        local iceDoor = workspace.Map.Ice.Door
                        if iceDoor and iceDoor.CanCollide == true and iceDoor.Transparency == 0 then
                            Remotes.CommF_:InvokeServer("DressrosaQuestProgress", "Detective")
                            FunctionsHandler.LocalPlayerController.Methods.EquipTool:Call("Key")
                            TweenController.Create(CFrame.new(1347.71, 37.38, -1325.65))
                            repeat task.wait() until not Config.AutoSea2 or (HumanoidRootPart and (HumanoidRootPart.Position - Vector3.new(1347.71, 37.38, -1325.65)).Magnitude < 5)
                        elseif iceDoor and iceDoor.CanCollide == false and iceDoor.Transparency == 1 then
                            if workspace.Enemies:FindFirstChild("Ice Admiral") then
                                CombatController.Attack("Ice Admiral")
                                repeat task.wait() until not Config.AutoSea2 or not workspace.Enemies:FindFirstChild("Ice Admiral") or workspace.Enemies["Ice Admiral"].Humanoid.Health <= 0
                                Remotes.CommF_:InvokeServer("TravelDressrosa")
                            else
                                TweenController.Create(CFrame.new(1347.71, 37.38, -1325.65))
                            end
                        else
                            Remotes.CommF_:InvokeServer("TravelDressrosa")
                        end
                        local waitStart = tick()
                        repeat
                            task.wait(1)
                        until game.PlaceId == 4442272183 or game.PlaceId == 79091703265657
                           or SeaIndex == 2 or (tick() - waitStart) > 60
                        _G.SeaTransitionActive = false
                    end
                end)
            end
        end
    end)
    task.spawn(function()
        while task.wait(0.5) do
            if not Config.AutoSea3 or SecretQuestHolds() then _G.SeaTransitionActive = false end
            if SeaIndex == 3 then _G.RipIndraBegun = false end
            if Config.AutoSea3 and not SecretQuestHolds() then
                pcall(function()
                    if ScriptStorage.PlayerData.Level >= 1500 and SeaIndex ~= 3 then
                        _G.SeaTransitionActive = true
                        local bartiloProgress = Remotes.CommF_:InvokeServer("BartiloQuestProgress", "Bartilo")
                        if bartiloProgress == 0 then
                            local questText = game.Players.LocalPlayer.PlayerGui.Main.Quest.Container.QuestTitle.Title.Text
                            if string.find(questText, "Swan Pirates") and string.find(questText, "50") and game.Players.LocalPlayer.PlayerGui.Main.Quest.Visible then
                                local swan = workspace.Enemies:FindFirstChild("Swan Pirate")
                                if swan and swan:FindFirstChild("Humanoid") and swan.Humanoid.Health > 0 then
                                    CombatController.Attack("Swan Pirate")
                                else
                                    TweenController.Create(CFrame.new(1057.93, 137.61, 1242.08))
                                end
                            else
                                TweenController.Create(CFrame.new(-456.29, 73.02, 299.90))
                            end
                        elseif bartiloProgress == 1 then
                            local jeremy = workspace.Enemies:FindFirstChild("Jeremy")
                            if jeremy and jeremy:FindFirstChild("Humanoid") and jeremy.Humanoid.Health > 0 then
                                CombatController.Attack("Jeremy")
                            else
                                TweenController.Create(CFrame.new(2099.88, 448.93, 648.00))
                            end
                        elseif bartiloProgress == 2 then
                            TweenController.Create(CFrame.new(-1836, 11, 1714))
                            if CaculateDistance(CFrame.new(-1836, 11, 1714)) < 5 then
                                local positions = {
                                    CFrame.new(-1850.49, 13.18, 1750.90),
                                    CFrame.new(-1858.87, 19.38, 1712.02),
                                    CFrame.new(-1803.94, 16.58, 1750.90),
                                    CFrame.new(-1858.56, 16.86, 1724.80),
                                    CFrame.new(-1869.54, 15.99, 1681.01),
                                    CFrame.new(-1800.10, 16.50, 1684.52),
                                    CFrame.new(-1819.26, 14.80, 1717.91),
                                    CFrame.new(-1813.52, 14.86, 1724.80)
                                }
                                for _, pos in ipairs(positions) do
                                    if not Config.AutoSea3 then break end
                                    HumanoidRootPart.CFrame = pos
                                    task.wait(0.1)
                                end
                            end
                        elseif bartiloProgress == 3 then
                            local unlockables = Remotes.CommF_:InvokeServer("GetUnlockables")
                            if unlockables.FlamingoAccess == nil then
                                local inventoryFruits = Remotes.CommF_:InvokeServer("getInventoryFruits")
                                local fruitStore = {}
                                for _, v in pairs(inventoryFruits) do
                                    for i1, v1 in pairs(v) do
                                        if i1 == "Name" then table.insert(fruitStore, v1) end
                                    end
                                end
                                local fruitPrices = Remotes.CommF_:InvokeServer("GetFruits")
                                local availableFruits = {}
                                for _, v in next, fruitPrices do
                                    if v.Price >= 1000000 then table.insert(availableFruits, v.Name) end
                                end
                                for _, fruitName in pairs(availableFruits) do
                                    for _, storeFruit in pairs(fruitStore) do
                                        if fruitName == storeFruit and unlockables.FlamingoAccess == nil then
                                            if not game.Players.LocalPlayer.Backpack:FindFirstChild(fruitName) then
                                                Remotes.CommF_:InvokeServer("LoadFruit", fruitName)
                                            else
                                                Remotes.CommF_:InvokeServer("TalkTrevor", "1")
                                                Remotes.CommF_:InvokeServer("TalkTrevor", "2")
                                                Remotes.CommF_:InvokeServer("TalkTrevor", "3")
                                            end
                                        end
                                    end
                                end
                                Remotes.CommF_:InvokeServer("TalkTrevor", "1")
                                Remotes.CommF_:InvokeServer("TalkTrevor", "2")
                                Remotes.CommF_:InvokeServer("TalkTrevor", "3")
                            else
                                local zCheck = Remotes.CommF_:InvokeServer("ZQuestProgress", "Check")
                                if zCheck == 0 then
                                    local rip_indra = workspace.Enemies:FindFirstChild("rip_indra")
                                    if rip_indra and rip_indra:FindFirstChild("Humanoid") and rip_indra.Humanoid.Health > 0 then
                                        CombatController.Attack("rip_indra")
                                        repeat
                                            task.wait()
                                            CombatController.Attack("rip_indra")
                                        until not Config.AutoSea3
                                           or not rip_indra.Parent
                                           or rip_indra.Humanoid.Health <= 0
                                        task.wait(1)
                                        local zAfterKill = Remotes.CommF_:InvokeServer("ZQuestProgress", "Check")
                                        if zAfterKill == 1 or zAfterKill == 2 then
                                            Remotes.CommF_:InvokeServer("TravelZou")
                                            local waitStart2 = tick()
                                            repeat
                                                task.wait(1)
                                            until game.PlaceId == 7449423635 or game.PlaceId == 100117331123089
                                               or SeaIndex == 3 or (tick() - waitStart2) > 60
                                        end
                                    elseif not rip_indra then
                                        if not _G.RipIndraBegun then
                                            Remotes.CommF_:InvokeServer("ZQuestProgress", "Begin")
                                            _G.RipIndraBegun = true
                                        end
                                        TweenController.Create(CFrame.new(2288.80, 15.19, 863.03))
                                    else
                                        task.wait(1)
                                    end
                                elseif zCheck == 1 then
                                    Remotes.CommF_:InvokeServer("TravelZou")
                                    local waitStart = tick()
                                    repeat
                                        task.wait(1)
                                    until game.PlaceId == 7449423635 or game.PlaceId == 100117331123089
                                       or SeaIndex == 3 or (tick() - waitStart) > 60
                                else
                                    local donSwan = workspace.Enemies:FindFirstChild("Don Swan")
                                    if donSwan and donSwan:FindFirstChild("Humanoid") and donSwan.Humanoid.Health > 0 then
                                        CombatController.Attack("Don Swan")
                                    else
                                        TweenController.Create(CFrame.new(2288.80, 15.19, 863.03))
                                    end
                                end
                            end
                        end
                    else
                        _G.SeaTransitionActive = false
                    end
                end)
            end
        end
    end)
    if Config.Configuration and Config.Configuration.LowGraphics ~= false then
        task.spawn(function()
            pcall(function()
                local lighting = game:GetService("Lighting")
                lighting.GlobalShadows = false
                lighting.FogEnd = 9e9
                lighting.Brightness = 0
                for _, v in pairs(lighting:GetDescendants()) do
                    if v:IsA("BlurEffect") or v:IsA("SunRaysEffect") or v:IsA("ColorCorrectionEffect") or v:IsA("BloomEffect") or v:IsA("DepthOfFieldEffect") then
                        v.Enabled = false
                    end
                end
                local terrain = workspace.Terrain
                if terrain then
                    terrain.WaterWaveSize = 0
                    terrain.WaterWaveSpeed = 0
                    terrain.WaterReflectance = 0
                    terrain.WaterTransparency = 0
                end
                for _, obj in pairs(workspace:GetDescendants()) do
                    if obj:IsA("ParticleEmitter") or obj:IsA("Trail") then
                        obj.Lifetime = NumberRange.new(0)
                    elseif obj:IsA("Fire") or obj:IsA("SpotLight") or obj:IsA("Smoke") or obj:IsA("Sparkles") then
                        obj.Enabled = false
                    end
                end
                if settings and settings().Rendering then
                    settings().Rendering.QualityLevel = "Level01"
                    settings().Rendering.GraphicsMode = "NoGraphics"
                end
                print("[✅ Anti Lag] Đã áp dụng tối ưu đồ họa!")
            end)
        end)
    end
    local MASTERY_MELEE_ORDER = {"Black Leg", "Electro", "Fishman Karate", "Dragon Claw", "Superhuman",
        "Death Step", "Sharkman Karate", "Electric Claw", "Dragon Talon", "Godhuman"}
    local masteryCache = {at = 0, name = nil, cur = 0, target = 0, kind = nil}
    function MasteryPickWeapon()
        local M = Config.Mastery
        if not M or not (M.FarmMasteryMelee or M.FarmMasterySword) then return nil end
        if os.clock() - masteryCache.at < 2 then return masteryCache.name end
        masteryCache.at = os.clock()
        masteryCache.name, masteryCache.kind = nil, nil
        if M.FarmMasteryMelee then
            local target = M.MeleeTarget or 600
            for _, nm in ipairs(MASTERY_MELEE_ORDER) do
                local mst = ScriptStorage.Melees[nm]
                if mst and mst < target and CheckItem(nm) then
                    masteryCache.name, masteryCache.cur, masteryCache.target, masteryCache.kind = nm, mst, target, "Melee"
                    return nm
                end
            end
        end
        if M.FarmMasterySword then
            local target = M.SwordTarget or 600
            local best
            for nm, e in pairs(ScriptStorage.Backpack) do
                if type(e) == "table" and e.Type == "Sword" and (e.Mastery or 0) < target and CheckItem(nm) then
                    if not best or (e.Mastery or 0) > (best.Mastery or 0) then best = e end
                end
            end
            if best then
                masteryCache.name, masteryCache.cur, masteryCache.target, masteryCache.kind = best.Name, best.Mastery or 0, target, "Sword"
                return best.Name
            end
        end
        return nil
    end
    FunctionsHandler.MasteryFarm:RegisterMethod("Refresh", function()
        if _G.SeaTransitionActive then return nil end
        local M = Config.Mastery
        if not M or not (M.FarmMasteryMelee or M.FarmMasterySword) then return nil end
        if (ScriptStorage.PlayerData.Level or 0) < MaxLevel then return nil end
        return MasteryPickWeapon() and true or nil
    end)
    FunctionsHandler.MasteryFarm:RegisterMethod("Start", function()
        local wp = MasteryPickWeapon()
        if not wp then return end
        local Q = ManualLevelLookup()
        if not Q or not Q.Mon or Q.Mon == "" then
            SetTask('SubTask', 'Mastery Farm | chưa có quái phù hợp ở Sea này')
            task.wait(2)
            return
        end
        SetTask('MainTask', string.format("Mastery Farm | %s %s (%d/%d)", masteryCache.kind or "?", wp, masteryCache.cur or 0, masteryCache.target or 0))
        SetTask('SubTask', "⚔️ " .. tostring(Q.Mon))
        if Q.PosM and CaculateDistance(Q.PosM) > 250 and not ScriptStorage.Enemies[Q.Mon] then
            TweenController.Create(Q.PosM + Vector3.new(0, 25, 0))
            task.wait(0.5)
            return
        end
        pcall(CombatController.Attack, Q.Mon)
    end)
    local V4_CASTLE = Vector3.new(-5502.18, 323.67, -2863.46)
    local V4_TIKI = CFrame.new(-16224, 9, 439)
    local V4_TEMPLE_CLOCK = Vector3.new(28282.57, 14896.85, 105.10)
    local V4 = {cooldownUntil = 0, visited = {}, searchRuns = 0, sealedTalked = false, templeOpened = false}
    local V4_Services = {Lighting = game:GetService("Lighting"), RS = game:GetService("RunService")}
    local function MoonTextureId()
        local ok, v = pcall(function()
            if SeaIndex == 2 then return V4_Services.Lighting.FantasySky.MoonTextureId end
            return V4_Services.Lighting.Sky.MoonTextureId
        end)
        return ok and v or nil
    end
    function CheckMoon()
        local v = MoonTextureId()
        if v == "http://www.roblox.com/asset/?id=9709149431" then return "Full Moon" end
        if v == "http://www.roblox.com/asset/?id=9709149052" then return "Next Night" end
        return "Bad Moon"
    end
    function CheckFullMoon() return CheckMoon() == "Full Moon" end
    local function V4IsNight()
        local t = V4_Services.Lighting.ClockTime
        return t >= 18 or t < 5
    end
    local function V4HasRaceV3()
        local ok, has = pcall(function()
            local d = LocalPlayer:FindFirstChild("Data")
            return d and d:FindFirstChild("Race") and d.Race:FindFirstChild("Evolved") ~= nil
        end)
        return (ok and has) or (ScriptStorage.PlayerData.RaceLevel or 1) >= 3
    end
    local function V4HasMirror()
        local ok, has = pcall(function() return OwnsItem("Mirror Fractal") end)
        return ok and has and true or false
    end
    local function V4MoonViaMirror()
        return Config.RaceV4.MoonViaMirror ~= false and V4HasMirror() and V4HasRaceV3()
    end
    local function V4InSearchWindow()
        if Config.RaceV4.SearchOnlyBeforeFullMoon == false then return true end
        if V4MoonViaMirror() then return true end
        local t, moon = V4_Services.Lighting.ClockTime, CheckMoon()
        if t >= 5 and t < 18 then
            if moon == "Next Night" then return true end
            if moon == "Full Moon" and t >= 12 then return true end
        end
        return false
    end
    local function V4Map(name) return workspace:FindFirstChild("Map") and workspace.Map:FindFirstChild(name) end
    local function V4FindIsland(key)
        local map = workspace:FindFirstChild("Map")
        if not map then return nil end
        local exact = map:FindFirstChild(key .. "Island")
        if exact then return exact end
        for _, c in pairs(map:GetChildren()) do
            if string.find(c.Name, key) then return c end
        end
        return nil
    end
    local function V4Flat(a, b) return Vector3.new(a.X - b.X, 0, a.Z - b.Z).Magnitude end
    local function V4Hum()
        local c = LocalPlayer.Character
        return c and c:FindFirstChildOfClass("Humanoid"), c and c:FindFirstChild("HumanoidRootPart")
    end
    local function V4SpecialIsland()
        local cfg = Config.RaceV4
        local kit, pre = V4FindIsland("Kitsune"), V4Map("PrehistoricIsland")
        if kit and cfg.KitsuneIsland and cfg.KitsuneIsland ~= "Ignore" then return kit, cfg.KitsuneIsland, "Kitsune" end
        if pre and cfg.PrehistoricIsland and cfg.PrehistoricIsland ~= "Ignore" then return pre, cfg.PrehistoricIsland, "Prehistoric" end
        return nil
    end
    FunctionsHandler.RaceV4Lever:Register()
    FunctionsHandler.RaceV4Lever:RegisterMethod("Refresh", function()
        local cfg = Config.RaceV4
        if not cfg or not cfg.AutoPullLever then return nil end
        if _G.SeaTransitionActive then return nil end
        if os.clock() < V4.cooldownUntil then return nil end
        if cfg.OnlyWithRaceV3 ~= false and not V4HasRaceV3() then return nil end
        if cfg.MirrorFractalHop ~= false and not V4HasMirror() then return "mirror" end
        if SeaIndex == 3 then
            if V4Map("MysticIsland") then return "island" end
            local isl, mode = V4SpecialIsland()
            if isl and mode == "Stop" then return nil end
        end
        if V4InSearchWindow() then return "search" end
        return nil
    end)
    local function V4FindMyBoat()
        local boats = workspace:FindFirstChild("Boats")
        if not boats then return nil end
        local _, hrp = V4Hum()
        local best, bestD
        for _, b in pairs(boats:GetChildren()) do
            local owner = b:FindFirstChild("Owner")
            if owner and (owner.Value == LocalPlayer or tostring(owner.Value) == LocalPlayer.Name) then return b end
            if hrp and b:IsA("Model") then
                local d = (b:GetPivot().Position - hrp.Position).Magnitude
                if d < 250 and (not bestD or d < bestD) then best, bestD = b, d end
            end
        end
        return best
    end
    local function V4BuyBoat()
        local cfg = Config.RaceV4
        SetTask('SubTask', 'Race V4 | Về Tiki mua thuyền ' .. tostring(cfg.BoatName))
        local npcCF
        local npcs = workspace:FindFirstChild("NPCs")
        if npcs then
            for _, n in pairs(npcs:GetChildren()) do
                if string.find(n.Name, "Boat Dealer") and CaculateDistance(n:GetPivot()) < 1500 then npcCF = n:GetPivot() break end
            end
        end
        local target = npcCF and (npcCF + Vector3.new(0, 3, 0)) or V4_TIKI
        local t0 = os.time()
        while CaculateDistance(target) > 12 and os.time() - t0 < 40 do
            TweenController.Create(target)
            task.wait(0.2)
        end
        TweenController.Cancel()
        for attempt = 1, 3 do
            pcall(function() Remotes.CommF_:InvokeServer("BuyBoat", cfg.BoatName) end)
            local w0 = os.time()
            repeat task.wait(0.3) until V4FindMyBoat() or os.time() - w0 > 6
            local b = V4FindMyBoat()
            if b then return b end
        end
        return nil
    end
    local function V4Board(boat)
        local hum, hrp = V4Hum()
        if not hum or not hrp then return false end
        local seat = boat:FindFirstChildWhichIsA("VehicleSeat", true) or boat:FindFirstChildWhichIsA("Seat", true)
            or boat:FindFirstChild("FakeVehicleSeat", true)
        if not seat then return false end
        for _ = 1, 10 do
            hrp.CFrame = seat.CFrame + Vector3.new(0, 3, 0)
            pcall(function() seat:Sit(hum) end)
            task.wait(0.3)
            if hum.SeatPart then return true, seat end
        end
        return hum.SeatPart ~= nil, seat
    end
    local function V4Sail(boat, seat)
        local cfg = Config.RaceV4
        local startCF = boat:GetPivot()
        local startPos = startCF.Position
        local heading
        if cfg.SailHeading == "AwayFromCastle" then
            heading = Vector3.new(startPos.X - V4_CASTLE.X, 0, startPos.Z - V4_CASTLE.Z)
        else
            heading = Vector3.new(startCF.LookVector.X, 0, startCF.LookVector.Z)
        end
        if heading.Magnitude < 0.1 then heading = Vector3.new(0, 0, -1) end
        heading = heading.Unit
        local startCastle = V4Flat(startPos, V4_CASTLE)
        local resetDist = cfg.ResetDistance or 9999
        local speed = cfg.BoatSpeed or 250
        local y = startPos.Y
        local pos = startPos
        local lastStatus = 0
        while true do
            local dt = V4_Services.RS.Heartbeat:Wait()
            if _G.Stop or not cfg.AutoPullLever then return "off" end
            local hum = V4Hum()
            if not boat.Parent or not hum or hum.Health <= 0 then return "lost" end
            if V4Map("MysticIsland") then return "found" end
            if not V4InSearchWindow() then return "window" end
            local isl, mode = V4SpecialIsland()
            if isl and mode ~= "Ignore" and not V4.visited[isl.Name] then return "special", isl, mode end
            if not hum.SeatPart then
                local _, hrp = V4Hum()
                if hrp then hrp.CFrame = seat.CFrame + Vector3.new(0, 3, 0) end
                pcall(function() seat:Sit(hum) end)
            end
            pos = pos + heading * (speed * dt)
            local rot = boat:GetPivot().Rotation
            pcall(function()
                boat:PivotTo(CFrame.new(pos.X, y, pos.Z) * rot)
                local pp = boat.PrimaryPart or seat
                if pp then pp.AssemblyLinearVelocity = Vector3.zero end
            end)
            local traveled = V4Flat(pos, startPos)
            local nowCastle = V4Flat(pos, V4_CASTLE)
            if os.clock() - lastStatus > 1 then
                lastStatus = os.clock()
                SetTask('SubTask', string.format("Race V4 | Tìm Mirage | thuyền đi %d/%d | cách Sea Castle %d", traveled, resetDist, nowCastle))
            end
            if traveled >= resetDist or (startCastle < resetDist and nowCastle >= resetDist) then return "reset" end
        end
    end
    local function V4Visit(isl, mode, name)
        V4.visited[isl.Name] = true
        SetTask('MainTask', 'Race V4 | Ghé đảo ' .. name)
        local until_ = os.time() + (Config.RaceV4.VisitSeconds or 60)
        while os.time() < until_ and isl.Parent do
            TweenController.Create(isl:GetPivot() + Vector3.new(0, 150, 0))
            SetTask('SubTask', 'Đang ở đảo ' .. name .. ' (' .. math.max(0, until_ - os.time()) .. 's)')
            task.wait(0.3)
        end
        TweenController.Cancel()
    end
    local function V4Search()
        SetTask('MainTask', 'Race V4 | Tìm Mirage Island (sáng ngày trăng tròn)')
        local boat = V4BuyBoat()
        if not boat then
            SetTask('SubTask', 'Race V4 | Không mua/thấy thuyền — thử lại')
            task.wait(3)
            return
        end
        local ok, seat = V4Board(boat)
        if not ok then
            SetTask('SubTask', 'Race V4 | Không ngồi lên thuyền được — reset')
            local hum = V4Hum() if hum then hum.Health = 0 end
            task.wait(6)
            return
        end
        V4.searchRuns = V4.searchRuns + 1
        local res, isl, mode = V4Sail(boat, seat)
        if res == "special" then
            local hum = V4Hum() if hum then pcall(function() hum.Sit = false end) end
            V4Visit(isl, mode, isl.Name)
            return
        end
        if res == "found" then return end
        SetTask('SubTask', 'Race V4 | Reset về Tiki (lần ' .. V4.searchRuns .. ')')
        local hum = V4Hum()
        if hum then hum.Health = 0 end
        task.wait(7)
    end
    local function V4LookAtMoon(on)
        local cam = workspace.CurrentCamera
        if not cam then return end
        if on then
            local _, hrp = V4Hum()
            local from = hrp and hrp.Position or cam.CFrame.Position
            local dir = V4_Services.Lighting:GetMoonDirection()
            cam.CameraType = Enum.CameraType.Scriptable
            cam.CFrame = CFrame.lookAt(from + Vector3.new(0, 2, 0), from + dir * 1000)
        else
            cam.CameraType = Enum.CameraType.Custom
        end
    end
    local function V4FindGear(island)
        local fallback
        for _, v in pairs(island:GetDescendants()) do
            if v:IsA("BasePart") then
                if v:IsA("MeshPart") and v.Material == Enum.Material.Neon then return v end
                if string.find(string.lower(v.Name), "gear") then fallback = fallback or v end
            end
        end
        return fallback
    end
    local function V4TalkNpc(npcName, maxSecs)
        local function findNpc()
            local best
            for _, d in pairs(workspace:GetDescendants()) do
                if d:IsA("Model") and string.find(string.lower(d.Name), string.lower(npcName), 1, true) then best = d break end
            end
            return best
        end
        SetTask('MainTask', 'Race V4 | Nói chuyện với ' .. npcName)
        local t0 = os.time()
        local clicked = 0
        while os.time() - t0 < (maxSecs or 45) and not _G.Stop do
            local npc = findNpc()
            if not npc then
                SetTask('SubTask', 'Race V4 | Chưa thấy ' .. npcName .. '...')
                task.wait(1)
            else
                local cf = npc:GetPivot()
                if CaculateDistance(cf) > 8 then
                    TweenController.Create(cf + Vector3.new(0, 3, 4))
                    SetTask('SubTask', 'Race V4 | Tới chỗ ' .. npcName)
                    task.wait(0.2)
                else
                    TweenController.Cancel()
                    pcall(function()
                        for _, d in ipairs(npc:GetDescendants()) do
                            if d:IsA("ProximityPrompt") and fireproximityprompt then d.HoldDuration = 0 fireproximityprompt(d) end
                            if d:IsA("ClickDetector") and fireclickdetector then fireclickdetector(d) end
                        end
                    end)
                    pcall(function() SendKey(Enum.KeyCode.E, 0.15) end)
                    task.wait(0.8)
                    local progressed = false
                    pcall(function()
                        local DC = require(game:GetService("ReplicatedStorage"):WaitForChild("DialogueController"))
                        if DC.Active then
                            progressed = true
                            pcall(DC.advance)
                        end
                    end)
                    local pg = LocalPlayer:FindFirstChild("PlayerGui")
                    if pg then
                        local pats = {"talk", "continue", "yes", "accept", "ready", "ok", "next"}
                        local done = false
                        for _, pat in ipairs(pats) do
                            if not done then
                                for _, d in ipairs(pg:GetDescendants()) do
                                    if not done and (d:IsA("TextButton")) and d.Visible and d.Text and string.find(string.lower(d.Text), pat, 1, true)
                                        and not string.find(string.lower(d.Text), "nevermind", 1, true) then
                                        pcall(function()
                                            if firesignal then
                                                firesignal(d.Activated)
                                                firesignal(d.MouseButton1Click)
                                            end
                                        end)
                                        clicked = clicked + 1
                                        progressed = true
                                        done = true
                                    end
                                end
                            end
                        end
                    end
                    SetTask('SubTask', 'Race V4 | Đang nói chuyện ' .. npcName .. ' (' .. clicked .. ' lần bấm)')
                    if progressed then
                        clicked = clicked + 0
                    end
                    if clicked >= 4 then break end
                end
            end
        end
        TweenController.Cancel()
        return clicked > 0
    end
    local function V4Resonate()
        if Config.RaceV4.TalkSealedKing == false or V4.sealedTalked then return end
        SetTask('SubTask', 'Race V4 | Cộng hưởng Mirror Fractal với mặt trăng (Sealed King)')
        pcall(V4TalkNpc, "Sealed King", 40)
        V4.sealedTalked = true
    end
    local function V4OpenTemple()
        if Config.RaceV4.TalkSealedKing == false or V4.templeOpened then return end
        pcall(V4TalkNpc, "Sealed King", 40)
        SetTask('MainTask', 'Race V4 | Lên đỉnh Great Tree gặp Mysterious Force')
        local t0 = os.time()
        local done = false
        while os.time() - t0 < 90 and not done and not _G.Stop do
            local force
            for _, d in pairs(workspace:GetDescendants()) do
                if string.find(string.lower(d.Name), "mysterious force", 1, true) and (d:IsA("Model") or d:IsA("BasePart")) then force = d break end
            end
            if force then
                pcall(V4TalkNpc, "Mysterious Force", 30)
                done = true
            else
                local tree = V4Map("GreatTree") or V4FindIsland("GreatTree") or V4Map("Great Tree")
                if tree then
                    local cf, size = tree:GetBoundingBox()
                    TweenController.Create(CFrame.new(cf.Position.X, cf.Position.Y + size.Y / 2 + 5, cf.Position.Z))
                    SetTask('SubTask', 'Race V4 | Bay lên đỉnh Great Tree')
                else
                    SetTask('SubTask', 'Race V4 | Không thấy Great Tree / Mysterious Force')
                end
                task.wait(0.3)
            end
        end
        TweenController.Cancel()
        pcall(V4TalkNpc, "Sealed King", 40)
        V4.templeOpened = true
    end
    local function V4Island(island)
        local pos = island:GetPivot().Position
        if not (CheckFullMoon() or V4MoonViaMirror()) or not V4IsNight() then
            SetTask('MainTask', 'Race V4 | Đã thấy Mirage — chờ ban đêm / Full Moon')
            SetTask('SubTask', string.format("Moon: %s | ClockTime %.1f", CheckMoon(), V4_Services.Lighting.ClockTime))
            TweenController.Create(CFrame.new(pos + Vector3.new(0, 300, 0)))
            task.wait(1)
            return
        end
        SetTask('MainTask', 'Race V4 | ' .. (CheckFullMoon() and 'Full Moon' or 'Mirror Fractal') .. ' — nhìn trăng + bật Race V3')
        local hum, hrp = V4Hum()
        if not hum or not hrp then task.wait(1) return end
        TweenController.Create(CFrame.new(pos + Vector3.new(0, 300, 0)))
        if CaculateDistance(CFrame.new(pos + Vector3.new(0, 300, 0))) > 15 then task.wait(0.3) return end
        TweenController.Cancel()
        V4LookAtMoon(true)
        pcall(function() Remotes.CommE:FireServer("ActivateAbility") end)
        pcall(function() SendKey("T", 0.2) end)
        for i = 15, 1, -1 do
            SetTask('SubTask', 'Race V4 | Đã bật Race V3 — chờ ' .. i .. 's (camera nhìn trăng)')
            V4LookAtMoon(true)
            task.wait(1)
            if not island.Parent then V4LookAtMoon(false) return end
        end
        V4LookAtMoon(false)
        SetTask('MainTask', 'Race V4 | Tìm bánh răng (Blue Gear)')
        local gear
        local t0 = os.time()
        repeat
            gear = V4FindGear(island)
            if not gear then SetTask('SubTask', 'Race V4 | Chưa thấy bánh răng...') task.wait(1) end
        until gear or os.time() - t0 > 30 or not island.Parent
        if gear then
            local t1 = os.time()
            while CaculateDistance(gear.CFrame) > 6 and os.time() - t1 < 30 and gear.Parent do
                TweenController.Create(gear.CFrame)
                task.wait(0.1)
            end
            TweenController.Cancel()
            pcall(function()
                local p = gear:FindFirstChildWhichIsA("ProximityPrompt", true)
                if p then fireproximityprompt(p) end
                local c = gear:FindFirstChildWhichIsA("ClickDetector", true)
                if c then fireclickdetector(c) end
                if firetouchinterest and hrp then firetouchinterest(hrp, gear, 0) firetouchinterest(hrp, gear, 1) end
            end)
            task.wait(2)
        else
            SetTask('SubTask', 'Race V4 | Không tìm thấy bánh răng — kiểm tra lại')
        end
        pcall(V4OpenTemple)
        SetTask('MainTask', 'Race V4 | Tới Temple of Time')
        local before = 0
        pcall(function() before = Remotes.CommF_:InvokeServer("RaceV4Progress", "Check") or 0 end)
        pcall(function()
            local stash = game:GetService("ReplicatedStorage"):FindFirstChild("MapStash")
            local t = stash and stash:FindFirstChild("Temple of Time")
            if t then t:SetAttribute("ClientBorrowed", true) t.Parent = workspace.Map end
        end)
        pcall(function() Remotes.CommF_:InvokeServer("RaceV4Progress", "Teleport") end)
        task.wait(3)
        SetTask('MainTask', 'Race V4 | Kéo cần gạt (Pull Lever)')
        local pulled = false
        local t2 = os.time()
        while not pulled and os.time() - t2 < 60 do
            TweenController.Create(CFrame.new(V4_TEMPLE_CLOCK + Vector3.new(0, 3, 0)))
            local temple = V4Map("Temple of Time")
            local prompt
            if temple then
                for _, d in pairs(temple:GetDescendants()) do
                    if (d:IsA("ProximityPrompt") or d:IsA("ClickDetector"))
                        and string.find(string.lower(d.Parent and d.Parent.Name or ""), "lever") then prompt = d break end
                end
            end
            if not prompt then
                local best, bd
                if temple then
                    for _, d in pairs(temple:GetDescendants()) do
                        if d:IsA("ProximityPrompt") and d.Parent:IsA("BasePart") then
                            local dd = (d.Parent.Position - V4_TEMPLE_CLOCK).Magnitude
                            if dd < 150 and (not bd or dd < bd) then best, bd = d, dd end
                        end
                    end
                end
                prompt = best
            end
            if prompt and prompt.Parent and prompt.Parent:IsA("BasePart")
                and CaculateDistance(prompt.Parent.CFrame) < 12 then
                pcall(function()
                    if prompt:IsA("ProximityPrompt") then prompt.HoldDuration = 0 fireproximityprompt(prompt)
                    else fireclickdetector(prompt) end
                end)
                pulled = true
            elseif prompt and prompt.Parent and prompt.Parent:IsA("BasePart") then
                TweenController.Create(prompt.Parent.CFrame + Vector3.new(0, 3, 0))
            end
            SetTask('SubTask', 'Race V4 | ' .. (prompt and 'tới cần gạt' or 'tìm cần gạt trong Temple...'))
            task.wait(0.3)
        end
        TweenController.Cancel()
        local after = before
        pcall(function() after = Remotes.CommF_:InvokeServer("RaceV4Progress", "Check") or before end)
        SetTask('SubTask', string.format("Race V4 | Xong lượt (kéo=%s, progress %s -> %s)", tostring(pulled), tostring(before), tostring(after)))
        V4.sealedTalked = false
        V4.templeOpened = false
        V4.cooldownUntil = os.clock() + 600
        task.wait(3)
    end
    FunctionsHandler.RaceV4Lever:RegisterMethod("Start", function(mode)
        if SeaIndex ~= 3 then
            SetTask('MainTask', 'Race V4 | Qua Sea 3')
            pcall(function() Remotes.CommF_:InvokeServer("TravelZou") end)
            task.wait(8)
            return
        end
        if mode == "mirror" then
            local boss = workspace.Enemies:FindFirstChild("Dough King")
            local bh = boss and boss:FindFirstChild("Humanoid")
            local br = boss and boss:FindFirstChild("HumanoidRootPart")
            if boss and bh and br and bh.Health > 0 then
                SetTask('MainTask', 'Race V4 | Đánh Dough King lấy Mirror Fractal')
                SetTask('SubTask', 'Dough King HP ' .. math.floor(bh.Health / math.max(bh.MaxHealth, 1) * 100) .. '%')
                TweenController.Create(br.CFrame + Vector3.new(0, 35, 0))
                CombatController.Attack("Dough King")
            else
                SetTask('MainTask', 'Race V4 | Hop tìm Dough King (lấy Mirror Fractal)')
                HopTag("Dough King")
            end
            return
        end
        if Config.RaceV4.TalkSealedKing ~= false and not V4.templeOpened then
            pcall(V4OpenTemple)
            return
        end
        local island = V4Map("MysticIsland")
        if island then
            local ok, err = pcall(V4Island, island)
            if not ok then print("[RaceV4] lỗi:", err) V4LookAtMoon(false) task.wait(2) end
        else
            local ok, err = pcall(V4Search)
            if not ok then print("[RaceV4] lỗi:", err) task.wait(2) end
        end
    end)
    function __LoadSecretQuest()
        localPlayer = game.Players.LocalPlayer
        ReplicatedStorage = game:GetService("ReplicatedStorage")
        SQSettings = SQSettings or {}
        SQSettings["Auto Secret Quest"] = false
        SQSettings["Hidden Hop Dead Hour"] = (Config.Items.SecretQuestHop == true)
        SQSettings["Hop Server For Secret Quest"] = (Config.Items.SecretQuestHop == true)
        SQSettings["Select Weapon"] = "Melee"
        SaveSettings = function(k, v) SQSettings[k] = v end
        ToTarget = function(cf)
            if typeof(cf) == "Vector3" then cf = CFrame.new(cf) end
            return TweenController.Create(cf)
        end
        StopTweenNow = function() pcall(TweenController.Cancel) end
        TweenManager = {CancelTweenOnly = StopTweenNow, CancelCurrent = StopTweenNow}
        ReleaseTweenPhysics = function() end
        SizePart = function(mob)
            pcall(function()
                local hrp = mob:FindFirstChild("HumanoidRootPart")
                if hrp then
                    hrp.Size = Vector3.new(50, 50, 50)
                    hrp.Transparency = 0.75
                    hrp.CanCollide = false
                end
            end)
        end
        BringMob = function(mob)
            pcall(function()
                local hrp = mob and mob:FindFirstChild("HumanoidRootPart")
                if not hrp then return end
                for _, v in pairs(workspace.Enemies:GetChildren()) do
                    local vh = v ~= mob and v.Name == mob.Name and v:FindFirstChild("HumanoidRootPart")
                    if vh and v:FindFirstChild("Humanoid") and v.Humanoid.Health > 0
                        and (vh.Position - hrp.Position).Magnitude < 300 then
                        vh.CFrame = hrp.CFrame
                        vh.CanCollide = false
                    end
                end
            end)
        end
        UsedualFlock = function()
            pcall(function() FunctionsHandler.LocalPlayerController.Methods.EquipTool:Call("Melee") end)
        end
        ClickM1 = function() pcall(function() _G.FastAttack = os.time() end) end
        getgenv().ClickM1 = ClickM1
        FormatMagnetTime = function(s)
            s = math.max(0, math.floor(tonumber(s) or 0))
            return string.format("%d:%02d", math.floor(s / 60), s % 60)
        end
        VxezeLog = function(a, b) print("[SecretQuest]", tostring(a), tostring(b)) end
        VxezeNotify = function(title, desc)
            pcall(SetTask, 'SubTask', "Secret Quest | " .. tostring(title) .. (desc and (": " .. tostring(desc)) or ""))
        end
        Place_Id = {sea1 = function() return SeaIndex == 1 end, sea2 = function() return SeaIndex == 2 end, sea3 = function() return SeaIndex == 3 end}
	if type(GetInventoryItems) ~= "function" then
		GetInventoryItems = function()
			local ok, list = pcall(function()
				local IRS = require(game:GetService("ReplicatedStorage"):WaitForChild("ItemReplicationService"))
				local IC = require(game:GetService("ReplicatedStorage"):WaitForChild("ItemConfig"))
				local out = {}
				local keys = IRS.KEYS
				for _, item in pairs(IRS:GetItems(keys.QUANTITY)) do
					if item.Value and item.Value > 0 then
						local ok2, cfg = pcall(function()
							return IC.match(item.ItemId):unwrap()
						end)
						if ok2 and cfg and cfg.Display then
							local cat = cfg.Display.Category
							local storage = cfg.Index and cfg.Index.StorageKey
							local name = (cat == "Blox Fruit") and (storage or cfg.Display.Name)
								or (cfg.Display.Name or storage or ("ItemId_" .. item.ItemId))
							local mastery = IRS:ReadItem(keys.MASTERY, item.ItemId, item.NetworkedUID) or 0
							table.insert(out, {
								Name = name,
								Type = cat,
								Count = item.Value,
								Mastery = mastery,
								ItemId = item.ItemId,
								UID = item.NetworkedUID,
							})
						end
					end
				end
				return out
			end)
			return ok and list or {}
		end
	end
	HiddenEvent = {
		progress = {},
		checked = 0,
		current = nil,
		step = "Idle",
		handlers = {},
		skipped = {},
		lastNotify = {},
	}
	GetHiddenProgress = function(arg)
		local flag
		if arg then
			flag = arg
		else
			local checked = HiddenEvent.checked
			flag = os.clock() - checked > 15
		end
		if flag then
			HiddenEvent.checked = os.clock()
			local ok, result = pcall(function()
				return ReplicatedStorage.Modules.Net["RF/RequestBonusMomentReplication"]:InvokeServer({ Type = "GetMomentProgress" })
			end)
			if ok and type(result) == "table" and type(result.Data) == "table" then
				ReportHiddenDone(HiddenEvent.progress, result.Data)
				HiddenEvent.progress = result.Data
			end
		end
		return HiddenEvent.progress
	end
	ReportHiddenDone = function(arg, arg2)
		local done = 0
		for k, v6 in pairs(arg2) do
			if type(v6) == "table" and v6.Completed then
				done = done + (1)
				local flag = type(arg) == "table" and arg[k]
				if type(flag) == "table" and not flag.Completed then
					HiddenNotify((tostring(k):match("([^/]+)$") or tostring(k)) .. " completed", "done" .. tostring(k), "reward", { SubContent = done .. "/39 secret quests", Duration = 8 })
				end
			end
		end
		HiddenEvent.done = done
	end
	HiddenNotify = function(arg, key, arg2, arg3)
		key = key or arg
		if os.clock() - (HiddenEvent.lastNotify[key] or 0) < 20 then
			return
		end
		HiddenEvent.lastNotify[key] = os.clock()
		local tbl9 = arg3 or {}
		tbl9.Key = key
		VxezeNotify("Hidden Event", arg, arg2 or "info", tbl9)
	end
	SetHiddenStep = function(step)
		if step ~= HiddenEvent.step then
			local stepShape = tostring(step):gsub("%d+", "#")
			if stepShape ~= HiddenEvent.stepShape then
				HiddenEvent.stepShape = stepShape
				VxezeLog("Hidden", step)
			end
		end
		HiddenEvent.step = step
	end
	HiddenModules = setmetatable({}, { __index = function(arg, arg2)
		local handlers = {
			Controller = function()
				return require(ReplicatedStorage.Controllers.BonusMomentsController)
			end,
			Guide = function()
				return require(ReplicatedStorage.BonusMomentsGuide)
			end,
			Map = function()
				return require(ReplicatedStorage.Definitions.Map)
			end,
			NpcList = function()
				return require(ReplicatedStorage.NPCManager.NPCList)
			end,
			Dialogues = function()
				return require(ReplicatedStorage.DialoguesList)
			end,
			RegisterAttack = function()
				return ReplicatedStorage.Modules.Net:WaitForChild("RE/RegisterAttack")
			end,
			RegisterHit = function()
				return require(ReplicatedStorage.Modules.Net):RemoteEvent("RegisterHit", true)
			end,
		}
		local v6 = handlers[arg2] and handlers[arg2]()
		rawset(arg, arg2, v6)
		return v6
	end })
	GetHiddenIsland = function(arg)
		HiddenEvent.islands = HiddenEvent.islands or {}
		if HiddenEvent.islands[arg] == nil then
			local v6 = HiddenModules.Map.findCurrentMap()
			local v7 = pairs
			local islands = v6 and v6.Islands or {}
			for _, island in pairs(v7(islands)) do
				if island.Index.Key == arg then
					HiddenEvent.islands[arg] = island
				end
			end
		end
		return HiddenEvent.islands[arg]
	end
	GetHiddenMoment = function(arg)
		return HiddenModules.Controller:GetLoadedMoments()[arg]
	end
	HiddenRelease = function()
		local anchored = HiddenEvent.anchored
		if anchored and anchored.Parent then
			anchored.Anchored = false
		end
		HiddenEvent.anchored = nil
	end
	HiddenMove = function(arg)
		HiddenRelease()
		if SQSettings["Auto Secret Quest"] then
			ToTarget(arg)
		end
	end
	HiddenGoTo = function(arg, arg2)
		if localPlayer:DistanceFromCharacter(arg) <= (arg2 or 8) then
			return true
		end
		HiddenMove(CFrame.new(arg))
		return false
	end
	HiddenGoToIsland = function(arg)
		local v6 = GetHiddenIsland(arg)
		if not v6 then
			return
		end
		SetHiddenStep("Travel to " .. arg)
		local position = v6.TeleportPoints[1].Position
		local v7 = nil
		for _, child in ipairs(workspace._WorldOrigin.Locations:GetChildren()) do
			if child.Name == v6.Reference.Location then
				local magnitude = (child.Position - v6.World.Position).Magnitude
				if not v7 or magnitude < v7 then
					position = child.Position
					v7 = magnitude
				end
			end
		end
		return HiddenGoTo(position + Vector3.new(0, 30, 0), 150)
	end
	HiddenHold = function(arg)
		local humanoidRootPart = localPlayer.Character and localPlayer.Character:FindFirstChild("HumanoidRootPart")
		if not humanoidRootPart then
			return
		end
		if (humanoidRootPart.Position - arg.Position).Magnitude > 3 then
			HiddenMove(arg)
			return
		end
		if HiddenEvent.anchored ~= humanoidRootPart then
			humanoidRootPart.AssemblyLinearVelocity = Vector3.zero
			humanoidRootPart.Anchored = true
			HiddenEvent.anchored = humanoidRootPart
		end
		HiddenEvent.holdTime = tick()
		TweenHoldUntil = tick() + 1
	end
	SweepHiddenTrigger = function(arg, arg2, arg3)
		HiddenRelease()
		local character = localPlayer.Character
		local humanoidRootPart = character and character:FindFirstChild("HumanoidRootPart")
		character = character and character:FindFirstChildOfClass("Humanoid")
		if not humanoidRootPart or not character then
			return
		end
		HiddenEvent.walking = true
		local floatForce = humanoidRootPart:FindFirstChild("FloatForce")
		local maxForce = floatForce and floatForce.MaxForce
		if floatForce then
			floatForce.MaxForce = Vector3.zero
		end
		for k in pairs(NoclipChanged) do
			if k.Parent then
				k.CanCollide = true
			end
		end
		table.clear(NoclipChanged)
		humanoidRootPart.CFrame = CFrame.new(arg2)
		humanoidRootPart.AssemblyLinearVelocity = Vector3.zero
		task.wait(0.4)
		character:MoveTo(arg3)
		local now = tick()
		do local __brk2 = false while true do repeat
			task.wait(0.1)
			tbl3.LastCall = tick()
			TweenHoldUntil = tick() + 1
			if not ((humanoidRootPart.Position - arg3).Magnitude < 6 or tick() - now > 6 or not humanoidRootPart.Parent) then
				break
			end
			__brk2 = true break
		 until true if __brk2 then break end end end
		if floatForce and floatForce.Parent then
			floatForce.MaxForce = maxForce
		end
		HiddenEvent.walking = false
	end
	HiddenDialoguePriority = {
		"not this time",
		"help hasan",
		"return the hat",
		"you're welcome",
		"hand over",
		"claim",
		"reward",
		"i'll get it",
		"accept",
		"let's go",
		"start",
		"yes",
		"sure",
		"okay",
		"go on",
		"continue",
		"so go get it back",
	}
	HiddenDialogueAvoid = {
		"walk away",
		"leave",
		"nevermind",
		"never mind",
		"not now",
		"maybe later",
		"no thanks",
		"no, ",
		"cancel",
		"skip",
		"bye",
		"goodbye",
		"forget it",
		"i'll pass",
		"decline",
		"quit",
		"exit",
		"stop",
	}
	PickHiddenDialogue = function(arg)
		local DialogueController = require(ReplicatedStorage.DialogueController)
		if not DialogueController.Active then
			return false
		end
		local ok, result = pcall(DialogueController.getActiveDialogue)
		ok = ok and result and result._pageStack and result._pageStack[#result._pageStack]
		if not ok then
			return false
		end
		local options2 = ok._options or {}
		if #options2 == 0 then
			pcall(DialogueController.advance)
			return false
		end
		local v6 = ipairs
		arg = arg or {}
		for _, v7 in pairs(v6(arg)) do
			for _, v8 in ipairs(options2) do
				if string.find(string.lower(type(v8._text) == "table" and table.concat(v8._text, " ") or tostring(v8._text)), string.lower(v7), 1, true) then
					pcall(DialogueController.select, v8)
					return true
				end
			end
		end
		return false
	end
	AutoHiddenDialogue = function()
		if tick() < (HiddenEvent.talking or 0) then
			HiddenEvent.strayDialogue = nil
			return
		end
		if PickHiddenDialogue(HiddenDialoguePriority) then
			HiddenEvent.strayDialogue = nil
			return
		end
		local DialogueController = require(ReplicatedStorage.DialogueController)
		local ok, result = pcall(DialogueController.getActiveDialogue)
		local pageStack = DialogueController.Active and ok and result and result._pageStack and result._pageStack[#result._pageStack]
		if pageStack then
			pageStack = #(pageStack._options or {}) > 0
		end
		if pageStack then
			pageStack = tick() > (HiddenEvent.dialogueBusy or 0)
		end
		if pageStack then
			HiddenEvent.strayDialogue = HiddenEvent.strayDialogue or tick()
			local strayDialogue = HiddenEvent.strayDialogue
			if tick() - strayDialogue > 1.5 then
				HiddenEvent.strayDialogue = nil
				pcall(DialogueController.close)
			end
		else
			HiddenEvent.strayDialogue = nil
		end
	end
	HiddenDialogueLoop = function()
		while SQSettings["Auto Secret Quest"] do
			pcall(AutoHiddenDialogue)
			task.wait(0.4)
		end
	end
	HiddenMaterialMobs = {
		["Yeti Fur"] = { mobs = { "Snow Bandit", "Snowman" }, center = Vector3.new(1350, 60, -1300) },
		Leather = { mobs = { "Brute", "Pirate" }, center = Vector3.new(-1436, 28, 4357) },
		["Scrap Metal"] = { mobs = { "Brute", "Pirate" }, center = Vector3.new(-1436, 28, 4357) },
		["Magma Ore"] = { mobs = { "Military Soldier", "Military Spy" }, center = Vector3.new(-5300, 20, 8500) },
		["Angel Wings"] = { mobs = { "Royal Soldier", "Royal Squad" }, center = Vector3.new(-7030, 5545, 1120) },
		["Fish Tail"] = { mobs = { "Fishman Warrior", "Fishman Commando" }, center = Vector3.new(61000, 23, 1300) },
	}
	CountHiddenMaterial = function(arg)
		local v6, v7, v8 = ipairs(GetInventoryItems() or {})
		local n = 0
		for _, v9 in pairs(v6, v7, v8) do
			if tostring(v9.Name) == arg then
				n = tonumber(v9.Count) or tonumber(v9.Amount) or 1
			end
		end
		return n
	end
	FarmHiddenMaterial = function(arg, arg2)
		local v6 = HiddenMaterialMobs[arg]
		if not v6 then
			return
		end
		arg2 = arg2 or 1
		local now = tick()
		local now2 = tick()
		local str2
		do local __brk3 = false while true do repeat
			local v7 = FindHiddenEnemy(v6.mobs, v6.center, 1500)
			if not v7 then
				HiddenGoTo(v6.center, 120)
				str2 = "Look for " .. v6.mobs[1] .. " to farm " .. arg
				task.wait(0.2)
			else
				str2 = "Farm " .. arg .. " from " .. v7.Name
				HiddenEvent.stallGrace = tick() + 20
				SizePart(v7)
				BringMob(v7)
				UsedualFlock()
				HiddenMove(GetHiddenFarmCFrame(v7))
				getgenv().ClickM1(v7, true)
				task.wait()
			end
			local flag
			if tick() - now2 > 4 then
				local now3 = tick()
				if not (arg2 <= CountHiddenMaterial(arg)) then
					now2 = now3
					flag = tick() - now > 45 or not SQSettings["Auto Secret Quest"]
					if flag then
						__brk3 = true break
					else
						break
					end
				end
			else
				flag = tick() - now > 45 or not SQSettings["Auto Secret Quest"]
				if flag then
					__brk3 = true break
				else
					break
				end
			end
			__brk3 = true break
		 until true if __brk3 then break end end end
		return str2
	end
	FindHiddenWaterSpot = function()
		local humanoidRootPart = localPlayer.Character and localPlayer.Character:FindFirstChild("HumanoidRootPart")
		if not humanoidRootPart then
			return
		end
		local GetWaterHeightAtLocation = require(ReplicatedStorage.Util.GetWaterHeightAtLocation)
		local raycastParams = RaycastParams.new()
		raycastParams.FilterType = Enum.RaycastFilterType.Exclude
		raycastParams.FilterDescendantsInstances = { localPlayer.Character, workspace.Characters, workspace.Enemies }
		local function fn(arg)
			local ok, result = pcall(GetWaterHeightAtLocation, arg)
			return ok and tonumber(result)
		end
		local function fn2(arg, arg2)
			local hit = workspace:Raycast(Vector3.new(arg.X, arg2 + 200, arg.Z), Vector3.new(0, -500, 0), raycastParams)
			return hit and hit.Position or nil
		end
		for i_ = 15, 400, 15 do
			for i_2 = 0, 11 do
				local v6 = math.rad(i_2 * 30)
				local sin = math.sin
				local vector = Vector3.new(math.cos(v6), 0, sin(v6))
				local n = humanoidRootPart.Position + vector * i_
				local v7 = fn(n)
				if v7 then
					local v8 = fn2(n, v7)
					if v8 and v8.Y >= v7 - 1 then
						local n3 = n + vector * 14
						local v9 = fn(n3)
						local v10 = v9 and fn2(n3, v9)
						if v9 and (not v10 or v10.Y < v9 - 2) then
							return Vector3.new(v8.X, v8.Y + 3, v8.Z), Vector3.new(n3.X, v9, n3.Z)
						end
					end
				end
			end
		end
	end
	TalkFishermanDialogue = function(arg, arg2, arg3)
		local DialogueController = require(ReplicatedStorage.DialogueController)
		HiddenEvent.dialogueBusy = tick() + (arg3 or 20) + 4
		pcall(DialogueController.close)
		task.wait(0.4)
		local fisherman = HiddenModules.NpcList.List.Fisherman
		if not fisherman then
			return false
		end
		local ok, result = pcall(fisherman.DialogueCallback)
		if not ok or not result then
			return false
		end
		task.spawn(pcall, DialogueController.start, result)
		local now = tick()
		local n = 1
		do local __brk4 = false while true do repeat
			task.wait(0.4)
			local ok2, result2 = pcall(DialogueController.getActiveDialogue)
			local pageStack = ok2 and result2 and result2._pageStack and result2._pageStack[#result2._pageStack]
			if pageStack then
				local options2 = pageStack._options or {}
				if #options2 == 0 then
					pcall(DialogueController.advance)
				else
					local v6 = nil
					for _, v7 in ipairs(options2) do
						local v8 = string.lower(type(v7._text) == "table" and table.concat(v7._text, " ") or tostring(v7._text))
						local v9 = ipairs
						local tbl9 = arg or {}
						for _, v10 in pairs(v9(tbl9)) do
							if not v6 and string.find(v8, string.lower(v10), 1, true) then
								v6 = v7
							end
						end
					end
					pcall(DialogueController.select, v6 or options2[1])
					n = n + (1)
				end
			end
			local flag = arg2 and arg2() or n > 6
			if not flag then
				flag = tick() - now > (arg3 or 15)
			end
			if not flag then
				break
			end
			__brk4 = true break
		 until true if __brk4 then break end end end
		task.wait(0.5)
		pcall(DialogueController.close)
		return arg2 and arg2() or true
	end
	GoToFisherman = function()
		local fisherman = workspace.NPCs:FindFirstChild("Fisherman")
		fisherman = fisherman and fisherman:GetPivot().Position or Vector3.new(1065, 6, -1083)
		if localPlayer:DistanceFromCharacter(fisherman) <= 12 then
			return true
		end
		if SQSettings["Auto Secret Quest"] then
			return HiddenSettle(fisherman + Vector3.new(0, 1.5, 4), 10)
		end
		ToTarget(CFrame.new(fisherman + Vector3.new(0, 1.5, 4)))
		return false
	end
	CountFishingBait = function(arg)
		local v6 = ipairs
		local tbl9 = GetInventoryItems() or {}
		for _, v7 in pairs(v6(tbl9)) do
			if tostring(v7.Name) == arg then
				return tonumber(v7.Count) or tonumber(v7.Amount) or 1
			end
		end
		return 0
	end
	BuyHiddenFishingGear = function(arg)
		local selectBait = arg or SQSettings["Select Bait"] or "Basic Bait"
		if DetectRod() and CountFishingBait(selectBait) > 0 then
			return true
		end
		if not GoToFisherman() then
			return false
		end
		if tick() - (HiddenEvent.rodAsked or 0) < 20 then
			return DetectRod() ~= nil
		end
		HiddenEvent.rodAsked = tick()
		if not DetectRod() then
			TalkFishermanDialogue({ "Thanks" }, function()
				return DetectRod() ~= nil
			end, 15)
		end
		if DetectRod() and CountFishingBait(selectBait) <= 0 then
			local v6 = CountFishingBait(selectBait)
			TalkFishermanDialogue({ "Bait", selectBait, "Craft", "Buy", "Confirm", "Yes" }, function()
				return CountFishingBait(selectBait) > v6
			end, 20)
		end
		return DetectRod() ~= nil
	end
	RunHiddenFishing = function()
		if not DetectRod() then
			if not BuyHiddenFishingGear() then
				HiddenNotify("Getting a Fishing Rod from the Fisherman for Chef's Kiss", "chefrod", "start")
				return "Get a Fishing Rod from the Fisherman"
			end
			DetectRod()
		end
		local selectBait = SQSettings["Select Bait"] or "Basic Bait"
		local fishingData = localPlayer.Data:FindFirstChild("FishingData")
		fishingData = fishingData and fishingData:GetAttribute("SelectedBait")
		if not fishingData or fishingData == "None" then
			if CountFishingBait(selectBait) > 0 then
				CommF:InvokeServer("LoadItem", selectBait, { "Usables" })
				task.wait(0.5)
			elseif not BuyHiddenFishingGear(selectBait) then
				return "Buy fishing bait from the Fisherman"
			end
		end
		local fishSpot = HiddenEvent.fishSpot
		if fishSpot then
			fishSpot = tick() - (HiddenEvent.fishSpotAt or 0) > 120
		end
		if fishSpot then
			HiddenEvent.fishSpot = nil
		end
		if not HiddenEvent.fishSpot then
			local v6 = HiddenEvent
			local v7 = HiddenEvent
			local v8, v9 = FindHiddenWaterSpot()
			v6.fishSpot = v8
			v7.fishWater = v9
			HiddenEvent.fishSpotAt = tick()
		end
		local fishSpot2 = HiddenEvent.fishSpot
		if not fishSpot2 then
			return "Looking for a shore to fish from"
		end
		if localPlayer:DistanceFromCharacter(fishSpot2) > 10 then
			HiddenMove(CFrame.new(fishSpot2, HiddenEvent.fishWater or fishSpot2 + Vector3.new(0, 0, 5)))
			return "Go to the shore to fish"
		end
		HiddenHold(CFrame.new(fishSpot2, HiddenEvent.fishWater or fishSpot2 + Vector3.new(0, 0, 5)))
		pcall(RunFishingCycle)
		task.wait(0.4)
		return "Fishing at the shore for Chef's Kiss"
	end
	GetHiddenFishCount = function()
		local tbl9 = {}
		for _, child in ipairs(ReplicatedStorage.FishReplicated.FishData:GetChildren()) do
			tbl9[child.Name] = true
		end
		local v6, v7, v8 = ipairs(GetInventoryItems() or {})
		local n = 0
		for _, v9 in pairs(v6, v7, v8) do
			if tbl9[tostring(v9.Name)] then
				n = n + (tonumber(v9.Count) or 1)
			end
		end
		return n
	end
	PrepareHiddenChef = function(arg)
		if arg["Sea1/Pirate Village/Chef's Kiss"] == true then
			return
		end
		if CountHiddenMaterial("Yeti Fur") < 1 then
			HiddenEvent.current = "Chef's Kiss"
			HiddenEvent.prepUntil = tick() + 60
			SetHiddenStep(FarmHiddenMaterial("Yeti Fur", 1) or "Farm Yeti Fur for Chef's Kiss")
			return true
		end
		if GetHiddenFishCount() < 1 then
			HiddenEvent.current = "Chef's Kiss"
			HiddenEvent.prepUntil = tick() + 60
			SetHiddenStep(RunHiddenFishing() or "Fishing for Chef's Kiss")
			return true
		end
		HiddenEvent.prepUntil = nil
	end
	GatherChefIngredients = function()
		local text = HiddenEvent.chefMissing and HiddenEvent.chefMissing.text or ""
		local v6 = string.lower(text)
		for k in pairs(HiddenMaterialMobs) do
			if string.find(text, k, 1, true) and CountHiddenMaterial(k) < 1 then
				local v7 = FarmHiddenMaterial(k)
				if v7 then
					return v7
				end
			end
		end
		local flag = string.find(v6, "fish", 1, true) ~= nil
		if not flag then
			for _, child in ipairs(ReplicatedStorage.FishReplicated.FishData:GetChildren()) do
				if string.find(text, child.Name, 1, true) then
					flag = true
					break
				end
			end
		end
		if flag then
			local v7 = RunHiddenFishing()
			if v7 then
				return v7
			end
		end
		if string.find(v6, "material", 1, true) or string.find(v6, "ingredient", 1, true) then
			for k in pairs(HiddenMaterialMobs) do
				if CountHiddenMaterial(k) > 0 then
					return
				end
			end
			local v7 = FarmHiddenMaterial("Yeti Fur", 1)
			if v7 then
				return v7
			end
		end
	end
	ResetHiddenMomentFlag = function(arg, arg2, arg3)
		for _, v6 in pairs(getgc()) do
			if type(v6) == "function" and islclosure(v6) and debug.info(v6, "n") == arg2 and string.find(tostring(debug.info(v6, "s")), arg, 1, true) then
				local ok, result = pcall(debug.getupvalues, v6)
				if ok and type(result[arg3]) == "boolean" then
					pcall(debug.setupvalue, v6, arg3, false)
				end
			end
		end
	end
	TalkHiddenQuestNpc = function(arg, arg2)
		pcall(function()
			local v6 = HiddenModules.NpcList.List[arg].DialogueCallback()
			if type(v6) == "table" and type(v6.Get) == "function" then
				v6:Get()
			end
		end)
		task.wait(0.6)
		local v6 = GetHiddenDialogueKey(arg)
		if v6 then
			pcall(HiddenModules.Guide.interactQuestGiver, v6)
		end
		return RunHiddenDialogue(arg2, 10)
	end
	RunHiddenDialogue = function(arg, arg2)
		local DialogueController = require(ReplicatedStorage.DialogueController)
		local now = tick()
		HiddenEvent.dialogueBusy = tick() + (arg2 or 12) + 2
		local flag = false
		do local __brk5 = false while true do repeat
			task.wait(0.3)
			HiddenEvent.stallGrace = tick() + 20
			if PickHiddenDialogue(arg) then
				flag = true
			end
			local flag2 = flag and not DialogueController.Active
			if not flag2 then
				flag2 = tick() - now > (arg2 or 12)
			end
			if not flag2 then
				break
			end
			__brk5 = true break
		 until true if __brk5 then break end end end
		if flag and DialogueController.Active then
			task.wait(1)
			pcall(DialogueController.close)
		end
		return flag
	end
	HiddenSettle = function(arg, arg2)
		if not HiddenGoTo(arg, arg2) then
			HiddenEvent.arrived = nil
			return false
		end
		HiddenHold(CFrame.new(arg))
		HiddenEvent.arrived = HiddenEvent.arrived or tick()
		if not game:GetService("CollectionService"):HasTag(localPlayer, "Teleporting") then
			HiddenEvent.teleportTag = nil
		else
			HiddenEvent.teleportTag = HiddenEvent.teleportTag or tick()
		end
		local arrived = HiddenEvent.arrived
		local flag = tick() - arrived > 1.5
		if flag then
			flag = not HiddenEvent.teleportTag
			if not flag then
				local teleportTag = HiddenEvent.teleportTag
				flag = tick() - teleportTag > 6
			end
		end
		return flag
	end
	ListenHiddenMoment = function(arg, arg2)
		return ReplicatedStorage.Remotes.BonusMomentsRemoteEvent.OnClientEvent:Connect(function(arg3, arg4, ...)
			if arg3 == arg then
				arg2(arg4, ...)
			end
		end)
	end
	HitHiddenPart = function(arg)
		if localPlayer:DistanceFromCharacter(arg.Position) > 12 then
			HiddenMove(arg.CFrame * CFrame.new(0, 0, 6))
			return
		end
		HiddenHold(localPlayer.Character.HumanoidRootPart.CFrame)
		EquipHiddenWeapon("Melee")
		if os.clock() - (HiddenEvent.lastHit or 0) >= 0.4 then
			HiddenEvent.lastHit = os.clock()
			HiddenModules.RegisterAttack:FireServer(0.3)
			HiddenModules.RegisterHit:FireServer(arg)
		end
	end
	IsHiddenEnemyMine = function(arg)
		local attribute = arg:GetAttribute("LocalEnemy")
		if attribute and attribute ~= localPlayer.Name then
			return false
		end
		local num = tonumber(arg:GetAttribute("BossEngagedWith"))
		if num and num ~= localPlayer.UserId and not arg:GetAttribute("BossIndicatorAwakened") then
			return false
		end
		return true
	end
	IsHiddenTarget = function(arg)
		local humanoid = arg and arg.Parent and arg:FindFirstChildWhichIsA("Humanoid")
		return humanoid ~= nil and humanoid.Health > 0 and arg:FindFirstChild("HumanoidRootPart") ~= nil and IsHiddenEnemyMine(arg)
	end
	FindHiddenEnemyNear = function(arg, arg2)
		local huge = math.huge
		local v6 = nil
		for _, child in ipairs(workspace.Enemies:GetChildren()) do
			if IsHiddenTarget(child) and (child:GetPivot().Position - arg).Magnitude <= arg2 then
				local v7 = localPlayer:DistanceFromCharacter(child:GetPivot().Position)
				if v7 < huge then
					huge = v7
					v6 = child
				end
			end
		end
		return v6
	end
	FindHiddenEnemy = function(arg, arg2, arg3)
		local huge = math.huge
		local v6 = nil
		for _, child in ipairs(workspace.Enemies:GetChildren()) do
			if table.find(arg, child.Name) and IsHiddenTarget(child) and (child:GetPivot().Position - arg2).Magnitude <= arg3 then
				local v7 = localPlayer:DistanceFromCharacter(child:GetPivot().Position)
				if v7 < huge then
					huge = v7
					v6 = child
				end
			end
		end
		return v6
	end
	HiddenDodge = { untilTime = 0, target = nil, animations = {}, connection = nil, watching = false }
	IsHiddenDodging = function()return HiddenDodge.target~=nil and tick()<HiddenDodge.untilTime;end
	TriggerHiddenDodge = function(c)if HiddenDodge.target then HiddenDodge.untilTime=math.max(HiddenDodge.untilTime,tick()+math.clamp(c,0.3,8));end;end
	IsHiddenBoss = function(arg)
		if arg:GetAttribute("BossIndicatorAwakened") then
			return true
		end
		local v6 = ipairs
		local tbl9 = HiddenQuests or {}
		for _, v7 in pairs(v6(tbl9)) do
			if v7.BossNames and table.find(v7.BossNames, arg.Name) then
				return true
			end
		end
		return false
	end
	OnHiddenEnemyAnimation = function(c)if c.Looped then return;end;local n, L=c.Animation and c.Animation.AnimationId or"",tick();local U=HiddenDodge.animations[n];if not U or L-U.since>20 then U={count=0,since=L};HiddenDodge.animations[n]=U;end;U.count=U.count+1;if U.count>4 then return;end;task.wait(0.05);if c.IsPlaying and c.Length>=0.9 then TriggerHiddenDodge(c.Length/math.max(c.Speed,0.1)+0.3);end;end
	OnHiddenEnemySkill = function(n)if not HiddenDodge.target then return;end;if not n:IsA("BodyGyro")and not n:IsA("BodyPosition")and not string.find(n.Name,"KiBlast",1,true)then return;end;local L=n.Parent;while L and L.Parent~=workspace.Enemies do L=L.Parent;end;local U=L and(L:FindFirstChild("HumanoidRootPart"));if not U or L~=HiddenDodge.target and  localPlayer :DistanceFromCharacter(U.Position)>70 then return;end;L=tick();TriggerHiddenDodge(1);while n.Parent and HiddenDodge.target and tick()-L<8 do TriggerHiddenDodge(0.5);task.wait(0.2);end;end
	WatchHiddenEnemy = function(target)
		if HiddenDodge.target == target then
			return
		end
		StopHiddenDodge()
		HiddenDodge.target = target
		local humanoid = target:FindFirstChildOfClass("Humanoid")
		if humanoid then
			humanoid = humanoid:FindFirstChildOfClass("Animator") or humanoid
		end
		if humanoid then
			HiddenDodge.connection = humanoid.AnimationPlayed:Connect(OnHiddenEnemyAnimation)
		end
		if not HiddenDodge.watching then
			HiddenDodge.watching = true
			workspace.Enemies.DescendantAdded:Connect(OnHiddenEnemySkill)
		end
	end
	StopHiddenDodge = function()
		if HiddenDodge.connection then
			HiddenDodge.connection:Disconnect()
			HiddenDodge.connection = nil
		end
		table.clear(HiddenDodge.animations)
		HiddenDodge.target = nil
		HiddenDodge.untilTime = 0
	end
	GetHiddenFarmCFrame = function(c)local n, L=c.HumanoidRootPart,SQSettings["Select Weapon"]=="Blox Fruit";local U=HiddenEvent.farmHeight or L and(getgenv().YPosFruit or 20)or 20;return n.CFrame*CFrame.new(L and-7 or 7,(function() if IsHiddenDodging() then return U+(IsHiddenBoss(c) and 40 or 25) else return U end end)(),0);end
	KillHiddenEnemy = function(fighting)
		local now = tick()
		local v6 = IsHiddenBoss(fighting)
		local n = v6 and 180 or 45
		HiddenEvent.fighting = fighting
		WatchHiddenEnemy(fighting)
		do local __brk6 = false while true do repeat
			task.wait()
			if not fighting:FindFirstChild("HumanoidRootPart") then
				__brk6 = true break
			else
				SizePart(fighting)
				if not v6 then
					BringMob(fighting)
				end
				UsedualFlock()
				local humanoidRootPart = fighting:FindFirstChild("HumanoidRootPart")
				if humanoidRootPart then
					local cFrame = humanoidRootPart.CFrame
					getgenv().AimPos = cFrame
				end
				HiddenMove(GetHiddenFarmCFrame(fighting))
				getgenv().ClickM1(fighting, true)
				if not (not IsHiddenTarget(fighting) or not SQSettings["Auto Secret Quest"] or tick() - now > n) then
					break
				end
				__brk6 = true break
			end
		 until true if __brk6 then break end end end
		HiddenEvent.fighting = nil
		StopHiddenDodge()
	end
	GetHiddenDialogueKey = function(arg)
		local v6 = HiddenModules.NpcList.List[arg]
		local tbl9 = {}
		local fn = nil
		fn = function(arg2, arg3)
			if type(arg2) ~= "function" or tbl9[arg2] or arg3 > 3 then
				return nil
			end
			tbl9[arg2] = true
			local ok, result = pcall(debug.getconstants, arg2)
			local v7 = ipairs
			local tbl10 = ok and result or {}
			for _, v8 in pairs(v7(tbl10)) do
				if type(v8) == "string" and rawget(HiddenModules.Dialogues, v8) ~= nil then
					return v8
				end
			end
			local ok2, result2 = pcall(debug.getupvalues, arg2)
			local v8 = pairs
			result2 = ok2 and result2 or {}
			for _, v9 in pairs(v8(result2)) do
				local flag = fn(v9, arg3 + 1) or type(v9) == "table" and fn(rawget(v9, "original"), arg3 + 1)
				if flag then
					return flag
				end
			end
		end
		return fn(v6 and v6.DialogueCallback, 0)
	end
	FindHiddenNpc = function(arg, arg2)
		for _, v6 in ipairs({ workspace.NPCs, ReplicatedStorage.NPCs }) do
			for _, child in ipairs(v6:GetChildren()) do
				if child:IsA("Model") and (child:GetPivot().Position - arg).Magnitude <= arg2 then
					return child
				end
			end
		end
	end
	ClaimHiddenReward = function()
		local v6 = HiddenModules.Guide.getRewardTracker()
		local target = v6 and v6.Options and v6.Options.Target
		HiddenEvent.rewardSeen = HiddenEvent.rewardSeen or {}
		if typeof(target) == "Vector3" then
			HiddenEvent.rewardSeen[tostring(target)] = { position = target, time = tick() }
		end
		local rewardLock = HiddenEvent.rewardLock
		local v7 = rewardLock and HiddenEvent.rewardSeen[tostring(rewardLock)]
		local flag = not v7
		local flag2
		if flag then
			flag2 = flag
		else
			local time_ = v7.time
			flag2 = tick() - time_ > 8
		end
		if not flag2 then
			flag2 = tick() < (HiddenEvent.skipped["Reward:" .. tostring(rewardLock)] or 0)
		end
		if flag2 then
			local v8 = nil
			rewardLock = nil
			for k, v9 in pairs(HiddenEvent.rewardSeen) do
				local v10 = localPlayer:DistanceFromCharacter(v9.position)
				local time_ = v9.time
				local flag3 = tick() - time_ <= 8
				if flag3 then
					flag3 = tick() >= (HiddenEvent.skipped["Reward:" .. k] or 0)
				end
				if flag3 and (not v8 or v10 < v8) then
					rewardLock = v9.position
					v8 = v10
				end
			end
			HiddenEvent.rewardLock = rewardLock
		end
		if typeof(rewardLock) ~= "Vector3" then
			return false
		end
		local reward = tostring(rewardLock)
		local v8 = FindHiddenNpc(rewardLock, 15)
		HiddenEvent.current = "Claim Reward"
		SetHiddenStep("Talk to " .. (v8 and v8.Name or "the quest giver") .. " for reward")
		if not v8 then
			HiddenGoTo(rewardLock + Vector3.new(0, 5, 0), 20)
			return true
		end
		if HiddenSettle(rewardLock + Vector3.new(0, 1.5, 4), 10) then
			HiddenEvent.dialogueBusy = tick() + 12
			pcall(function()
				local v9 = HiddenModules.NpcList.List[v8.Name].DialogueCallback()
				if type(v9) == "table" and type(v9.Get) == "function" then
					v9:Get()
				end
			end)
			task.wait(1)
			local v9 = HiddenModules.Guide.getRewardTracker()
			local v10 = GetHiddenDialogueKey(v8.Name)
			if v10 and v9 and v9.Options and v9.Options.Target == rewardLock then
				HiddenModules.Guide.interactQuestGiver(v10)
			end
			HiddenEvent.checked = 0
			HiddenEvent.rewardSeen[tostring(rewardLock)] = nil
			HiddenEvent.rewardLock = nil
			local flag3 = false
			for i_ = 1, 8 do
				task.wait(0.5)
				local v11 = HiddenModules.Guide.getRewardTracker()
				flag3 = flag3 or v11 and v11.Options and v11.Options.Target == rewardLock
			end
			if flag3 then
				HiddenEvent.skipped["Reward:" .. reward] = tick() + 300
				HiddenNotify("Could not claim the reward from " .. v8.Name .. ", retry later", nil, "warning")
			else
				HiddenNotify("Claimed reward from " .. v8.Name, nil, "reward")
			end
		end
		return true
	end
	EquipHiddenWeapon = function(arg)
		local character = localPlayer.Character
		local v6 = NameWeapon(arg, true)
		local flag = not v6
		if flag then
			flag = os.clock() - (HiddenEvent.loadedWeapon or 0) > 5
		end
		if flag then
			HiddenEvent.loadedWeapon = os.clock()
			for _, v7 in ipairs(GetInventoryItems()) do
				if v7.Type == arg then
					CommF:InvokeServer("LoadItem", v7.Name)
					task.wait(0.5)
					v6 = NameWeapon(arg, true)
					break
				end
			end
		end
		local flag2 = not v6 and arg == "Gun"
		if flag2 then
			flag2 = os.clock() - (HiddenEvent.boughtGun or 0) > 30
		end
		if flag2 then
			HiddenEvent.boughtGun = os.clock()
			VxezeNotify("Hidden Event", "No gun in backpack or inventory, buying a Slingshot for the quest", "info", { Key = "hiddenbuygun" })
			pcall(function()
				CommF:InvokeServer("BuyItem", "Slingshot")
			end)
			task.wait(1)
			for _, v7 in ipairs(GetInventoryItems()) do
				if v7.Type == "Gun" then
					CommF:InvokeServer("LoadItem", v7.Name)
					task.wait(0.5)
					break
				end
			end
			v6 = NameWeapon(arg, true)
		end
		if v6 and v6.Parent ~= character then
			character.Humanoid:EquipTool(v6)
		end
		return v6
	end
	GetHiddenState = function(arg, arg2)
		HiddenEvent.states = HiddenEvent.states or {}
		local tbl9 = HiddenEvent.states[arg]
		if not tbl9 then
			tbl9 = {}
			HiddenEvent.states[arg] = tbl9
			ListenHiddenMoment(arg, function(arg3, ...)
				local v6 = tbl9
				local v7 = table.pack(...)
				local v8 = arg2
				v7.n = 3 + v7.n - 1
				table.move(v7, 1, v7.n, 3, v7)
				v7[1] = v6
				v7[2] = arg3
				v8(table.unpack(v7, 1, v7.n))
			end)
		end
		return tbl9
	end
	FindTaggedPartNear = function(arg, arg2)
		for _, v6 in ipairs(game:GetService("CollectionService"):GetTagged("M1HitRegistry")) do
			if (v6.Position - arg).Magnitude <= arg2 then
				return v6
			end
		end
	end
	GetPrisonLocation = function(arg)
		local bonusMomentLocations = workspace.Map.Prison:FindFirstChild("BonusMoment_Locations", true)
		bonusMomentLocations = bonusMomentLocations and bonusMomentLocations:FindFirstChild(arg, true)
		return bonusMomentLocations and bonusMomentLocations:GetPivot().Position
	end
	FindHiddenEnemyMatch = function(arg, arg2, arg3)
		local huge = math.huge
		local v6 = nil
		for _, child in ipairs(workspace.Enemies:GetChildren()) do
			if IsHiddenTarget(child) and (child:GetPivot().Position - arg2).Magnitude <= arg3 then
				for _, v7 in ipairs(arg) do
					if string.find(child.Name, v7, 1, true) then
						local v8 = localPlayer:DistanceFromCharacter(child:GetPivot().Position)
						if v8 < huge then
							huge = v8
							v6 = child
						end
						break
					end
				end
			end
		end
		return v6
	end
	FindHiddenPromptNear = function(arg, arg2, arg3)
		local v6, v7, v8 = ipairs(arg)
		local v9 = nil
		local v10 = nil
		for _, v11 in pairs(v6, v7, v8) do
			for _, descendant in ipairs(v11:GetDescendants()) do
				if descendant:IsA("ProximityPrompt") and descendant.Enabled then
					local parent = descendant.Parent
					local worldPosition = parent:IsA("Attachment") and parent.WorldPosition or parent:IsA("BasePart") and parent.Position or parent:IsA("Model") and parent:GetPivot().Position
					local magnitude = worldPosition and (worldPosition - arg2).Magnitude
					if magnitude and magnitude <= arg3 and (not v9 or magnitude < v9) then
						v9 = magnitude
						v10 = descendant
					end
				end
			end
		end
		return v10
	end
	HoldHiddenPrompt = function(arg)
		if not pcall(function()
			arg:InputHoldBegin()
			task.wait(arg.HoldDuration + 0.35)
			arg:InputHoldEnd()
		end) and fireproximityprompt then
			pcall(fireproximityprompt, arg, arg.HoldDuration + 0.35)
		end
	end
	FindTaggedPartIn = function(arg)
		if not arg then
			return nil
		end
		local v6 = nil
		local v7 = nil
		for _, v8 in ipairs(game:GetService("CollectionService"):GetTagged("M1HitRegistry")) do
			if v8:IsDescendantOf(arg) then
				local v9 = localPlayer:DistanceFromCharacter(v8.Position)
				if not v6 or v9 < v6 then
					v6 = v9
					v7 = v8
				end
			end
		end
		return v7
	end
	GetNpcPosition = function(arg)
		local v6 = workspace.NPCs:FindFirstChild(arg) or ReplicatedStorage.NPCs:FindFirstChild(arg)
		if v6 then
			return v6:GetPivot().Position
		end
		local v7 = require(ReplicatedStorage.NPCManager).getNPCsByName(arg)[1]
		local instance = v7 and v7._modelState and v7._modelState._instance
		return instance and instance:GetPivot().Position
	end
	HoistHiddenFlag = function(arg, arg2)
		local humanoidRootPart = localPlayer.Character.HumanoidRootPart
		local tbl9 = {}
		local flag = false
		local v6 = ListenHiddenMoment("Fortress Flagpole", function(arg3, arg4, arg5, arg6)
			if arg3 == "Shell" and typeof(arg4) == "Vector3" then
				table.insert(tbl9, { position = arg4, time = tick() + (arg5 or 1.4), radius = arg6 or 9 })
			elseif arg3 == "Completed" then
				flag = true
			end
		end)
		arg:FireServer("Hoist")
		local now = tick()
		local v7 = arg2
		while SQSettings["Auto Secret Quest"] and not flag and tick() - now < 100 and humanoidRootPart.Parent do
			task.wait(0.05)
			local flag2 = false
			for _, v8 in ipairs(tbl9) do
				local vector = Vector3.new(v7.X - v8.position.X, 0, v7.Z - v8.position.Z)
				if not flag2 then
					local n = v8.time + 0.5
					flag2 = tick() < n and vector.Magnitude < v8.radius + 4
				end
			end
			if flag2 then
				local v8 = nil
				for i_ = 0, 330, 30 do
					for _, v9 in ipairs({ 2, 7, 12, 15 }) do
						local n = arg2 + Vector3.new(math.cos(math.rad(i_)) * v9, 0, math.sin(math.rad(i_)) * v9)
						local v10, v11, v12 = ipairs(tbl9)
						local huge = math.huge
						for _, v13 in pairs(v10, v11, v12) do
							local n3 = v13.time + 0.5
							if tick() < n3 then
								local radius = v13.radius
								huge = math.min(huge, Vector3.new(n.X - v13.position.X, 0, n.Z - v13.position.Z).Magnitude - radius)
							end
						end
						if not v8 or huge > v8 then
							v8 = huge
							v7 = n
						end
					end
				end
			end
			if (humanoidRootPart.Position - v7).Magnitude > 1.5 then
				humanoidRootPart.CFrame = CFrame.new(v7)
			end
			humanoidRootPart.AssemblyLinearVelocity = Vector3.zero
			for i_ = #tbl9, 1, -1 do
				if tbl9[i_].time + 1.5 < tick() then
					table.remove(tbl9, i_)
				end
			end
		end
		v6:Disconnect()
		HiddenEvent.checked = 0
	end
	TalkHiddenNpc = function(arg, arg2)
		local DialogueController = require(ReplicatedStorage.DialogueController)
		HiddenEvent.talking = tick() + 25
		local function fn()
			local v6 = DialogueController.getActiveDialogue()
			return v6 and v6._pageStack[#v6._pageStack]
		end
		pcall(DialogueController.close)
		task.wait(0.3)
		task.spawn(pcall, DialogueController.start, HiddenModules.NpcList.List[arg].DialogueCallback())
		local now = tick()
		local n = 0
		do local __brk7 = false while true do repeat
			if tick() - now < 20 and n < #arg2 then
				task.wait(0.4)
				local v6 = fn()
				if v6 then
					local options2 = v6._options or {}
					if #options2 == 0 then
						pcall(DialogueController.advance)
						break
					else
						local v7 = nil
						for _, v8 in ipairs(options2) do
							if table.concat(v8._text or {}, " ") == arg2[n + 1] then
								v7 = v8
							end
						end
						if v7 then
							n = n + (1)
							DialogueController.select(v7)
							task.wait(1)
							break
						end
					end
				else
					break
				end
			end
			__brk7 = true break
		 until true if __brk7 then break end end end
		task.wait(1)
		pcall(DialogueController.close)
		return n == #arg2
	end
	RunHiddenTempleIntel = function(arg)
		local v6 = GetHiddenState("Temple Intel", function(arg2, arg3, arg4, arg5)
			if arg3 == "Reveal" then
				arg2.revealed = tick()
				arg2.solved = arg5 == true
			elseif arg3 == "Storm" then
				arg2.storm = arg4 == true
			elseif arg3 == "Clear" or arg3 == "Dropped" then
				arg2.storm = false
				arg2.solved = false
				arg2.carrying = false
			end
		end)
		if not rawget(arg, "HiddenGuard") then
			local fireServer = arg.FireServer
			arg.HiddenGuard = true
			arg.FireServer = function(arg2, arg3, ...)
				if arg3 == "Struck" then
					return
				end
				local v7 = table.pack(...)
				local v8 = fireServer
				v7.n = 3 + v7.n - 1
				table.move(v7, 1, v7.n, 3, v7)
				v7[1] = arg2
				v7[2] = arg3
				return v8(table.unpack(v7, 1, v7.n))
			end
		end
		if v6.carrying or v6.storm then
			local v7 = GetNpcPosition("Sky Quest Giver 2")
			if v7 and HiddenSettle(v7 + Vector3.new(0, 1.5, 4), 10) then
				TalkHiddenNpc("Sky Quest Giver 2", { "The old temple", "Hand over the Intel" })
				HiddenEvent.checked = 0
				v6.carrying = false
			end
			return "Bring the Intel back to Sky Quest Giver 2"
		end
		local flag = not v6.revealed
		if not flag then
			local revealed = v6.revealed
			flag = tick() - revealed > 6
		end
		if flag then
			if HiddenSettle(Vector3.new(-7389.5, 5599, 339) + Vector3.new(0, 6, 0), 10) then
				local arrived = HiddenEvent.arrived
				if tick() - arrived > 9 then
					HiddenEvent.arrived = nil
					local v7 = GetNpcPosition("Sky Quest Giver 2")
					local now = tick()
					while SQSettings["Auto Secret Quest"] and tick() - now < 60 do
						task.wait(0.3)
						if v7 and HiddenSettle(v7 + Vector3.new(0, 1.5, 4), 10) then
							TalkHiddenNpc("Sky Quest Giver 2", { "The old temple", "I'll get it" })
							return "Accept The old temple quest"
						end
					end
					return "Accept The old temple quest"
				end
			end
			return "Enter the old temple"
		end
		if not HiddenSettle(Vector3.new(-7389.5, 5599, 339) + Vector3.new(0, 6, 0), 10) then
			HiddenEvent.stallGrace = tick() + 5
			return "Go back into the old temple"
		end
		if not v6.solved then
			arg:FireServer("Solved")
			task.wait(2)
			return "Turn the coils"
		end
		if arg:InvokeServer("TakeIntel") == true then
			v6.carrying = true
			HiddenNotify("Took the Intel, running back", nil, "found")
		end
		return "Take the Intel"
	end
	RunHiddenLookout = function(arg)
		local response = arg:InvokeServer("StartAttempt")
		if type(response) ~= "table" or type(response.Token) ~= "string" or type(response.Manifest) ~= "table" then
			return "Captain is not ready for lookout duty", true
		end
		local response2
		while SQSettings["Auto Secret Quest"] do repeat
			local str2 = "/4: watching " .. #response.Manifest .. " ships"
			SetHiddenStep("Lookout round " .. tostring(response.Round) .. str2)
			local now = tick()
			do local __brk8 = false while true do repeat
				response2 = arg:InvokeServer("ObservationFinished", response.Token)
				local v6 = nil
				if type(response2) ~= "table" then
					response2 = v6
					__brk8 = true break
				else
					if response2.Ready == false then
						task.wait(math.clamp(tonumber(response2.RetryAfter) or 1, 0.2, 5))
						response2 = nil
						if not (tick() - now > 120) then
							break
						end
					end
					__brk8 = true break
				end
			 until true if __brk8 then break end end end
			if not response2 then
				arg:InvokeServer("AbortAttempt", response.Token)
				return "Lookout observation failed, retrying", true
			end
			local n = 0
			for _, v6 in ipairs(response.Manifest) do
				if v6.Boat == response2.TargetBoat and v6.FlagColor == response2.TargetFlagColor then
					n = n + (1)
				end
			end
			local response3 = arg:InvokeServer("SubmitAnswer", response.Token, n)
			if type(response3) ~= "table" then
				return "Lookout answer was rejected", true
			end
			if response3.Correct ~= true then
				if type(response3.FinaleToken) == "string" then
					arg:InvokeServer("FinishFinale", response3.FinaleToken)
				end
				HiddenNotify("Lookout miscounted (" .. n .. " " .. tostring(response2.TargetFlagColor) .. " " .. tostring(response2.TargetBoat) .. "), retrying", nil, "warning")
				return "Lookout miscount, retrying"
			end
			if type(response3.NextRound) == "table" and type(response3.NextRound.Token) == "string" then
				response = response3.NextRound
				task.wait(1.25)
				break
			end
			if type(response3.FinaleToken) == "string" then
				arg:InvokeServer("FinishFinale", response3.FinaleToken)
			end
			HiddenModules.Guide.interactQuestGiver("TravelDressrosa")
			HiddenEvent.checked = 0
			HiddenNotify("Lookout duty complete", nil, "success")
			return "Lookout duty complete"
		 until true end
		return "Lookout stopped"
	end
	BuildHiddenSnowman = function(arg)
		if not HiddenSettle(Vector3.new(1300, 60, -1450), 40) then
			return "Go to the Frozen Village square"
		end
		local tbl9 = {}
		local flag = false
		local Snowman = ListenHiddenMoment("Snowman", function(arg2, arg3)
			if arg2 == "Setup" and type(arg3) == "table" then
				for k, v6 in pairs(arg3) do
					tbl9[k] = v6
				end
			elseif arg2 == "Alive" then
				flag = true
			end
		end)
		arg:FireServer("Init")
		task.wait(3)
		if not next(tbl9) then
			Snowman:Disconnect()
			return "Waiting for snow piles on Frozen Village", true
		end
		local humanoidRootPart = localPlayer.Character.HumanoidRootPart
		local snowmanBallRemote = ReplicatedStorage.Remotes.SnowmanBallRemote
		local snowmanStackRemote = ReplicatedStorage.Remotes.SnowmanStackRemote
		local tbl10 = {}
		local tbl11 = {}
		HiddenEvent.snowSequence = (HiddenEvent.snowSequence or 0) + 1000
		local function fn()
			local v6 = HiddenEvent
			v6.snowSequence = v6.snowSequence + 1
			local tbl12 = {}
			for _, v7 in ipairs(tbl10) do
				table.insert(tbl12, { i = v7.i, c = v7.c, d = v7.d })
			end
			snowmanBallRemote:FireServer(HiddenEvent.snowSequence, tbl12)
		end
		local function fn2(arg2)
			local now = tick()
			HiddenEvent.arrived = nil
			while SQSettings["Auto Secret Quest"] and tick() - now < 60 do
				task.wait(0.1)
				fn()
				if HiddenSettle(arg2, 8) then
					return true
				end
			end
		end
		local n = 0
		local cframe = nil
		do local __brk9 = false for k, v6 in pairs(tbl9) do repeat
			if not (not SQSettings["Auto Secret Quest"] or not fn2(v6.Position + Vector3.new(0, 3, 0))) then
				SetHiddenStep("Roll snowball " .. n + 1 .. "/3")
				arg:FireServer("GrabSnowball", k)
				n = n + (1)
				local tbl12 = { i = n, c = humanoidRootPart.CFrame, d = 5 }
				table.insert(tbl10, tbl12)
				local n3 = humanoidRootPart.CFrame.LookVector * Vector3.new(1, 0, 1)
				local vector = n3.Magnitude < 0.1 and Vector3.new(0, 0, -1) or n3.Unit
				for i_ = 3.5, 315, 3.5 do
					task.wait(0.066666666666666666)
					tbl12.d = math.clamp(i_ / 300, 0, 1) * 10 + 5
					tbl12.c = CFrame.new(humanoidRootPart.Position + vector * (tbl12.d / 2 + 2.5))
					fn()
				end
				if not cframe then
					cframe = CFrame.new(tbl12.c.Position - Vector3.new(0, tbl12.d / 2, 0))
				else
					SetHiddenStep("Stack snowball " .. n .. "/3")
					fn2(cframe.Position + Vector3.new(0, 3, 12))
					tbl12.c = CFrame.new(cframe.Position + Vector3.new(0, 7.5, 0))
					fn()
					task.wait(0.2)
					table.insert(tbl11, 15)
					if #tbl11 == 1 then
						table.insert(tbl11, 15)
					end
					tbl10 = {}
					fn()
					snowmanStackRemote:FireServer(tbl11, cframe)
				end
				task.wait(1)
				break
			end
			__brk9 = true break
		 until true if __brk9 then break end end end
		local now = tick()
		do local __brk10 = false while true do repeat
			task.wait(0.5)
			if not (flag or tick() - now > 8) then
				break
			end
			__brk10 = true break
		 until true if __brk10 then break end end end
		Snowman:Disconnect()
		if flag then
			task.wait(2)
			arg:FireServer("Finished")
			HiddenEvent.checked = 0
			HiddenNotify("Snowman is alive again", nil, "found")
			return "Snowman built"
		end
		tbl10 = {}
		fn()
		return "Snowman failed, retrying", true
	end
	FaceHiddenTarget = function(arg)
		local humanoidRootPart = localPlayer.Character.HumanoidRootPart
		humanoidRootPart.CFrame = CFrame.lookAt(humanoidRootPart.Position, Vector3.new(arg.X, humanoidRootPart.Position.Y, arg.Z))
		workspace.CurrentCamera.CFrame = CFrame.lookAt(humanoidRootPart.Position + Vector3.new(0, 2, 0), arg)
	end
	GetHiddenFruitM1 = function()
		local v6 = NameWeapon("Blox Fruit")
		local character = localPlayer.Character
		if v6 then
			v6 = character and character:FindFirstChild(v6) or localPlayer.Backpack:FindFirstChild(v6)
		end
		return v6
	end
	NotifyHiddenFruitM1 = function(arg)
		if os.clock() - (HiddenEvent.fruitNotified or -300) < 300 then
			return
		end
		HiddenEvent.fruitNotified = os.clock()
		local value = localPlayer.Data.DevilFruit.Value
		VxezeNotify("Hidden Event", (value == "" and "You have no Blox Fruit" or value .. " has no M1 attack") .. ", please eat a Blox Fruit that has M1 (left click) for " .. arg, "warning", { Duration = 10 })
	end
	FindHiddenFruitTool = function()
		for _, v6 in ipairs({ localPlayer.Backpack, localPlayer.Character }) do
			for _, child in ipairs(v6:GetChildren()) do
				if child:IsA("Tool") and child:FindFirstChild("EatRemote") then
					return child
				end
			end
		end
	end
	EnsureHiddenFruit = function(arg)
		if GetHiddenFruitM1() then
			return true
		end
		if localPlayer.Data.DevilFruit.Value ~= "" then
			return false, "your eaten fruit has no M1 attack"
		end
		local v6 = FindHiddenFruitTool()
		if not v6 then
			local v7 = TakeFruitInventory()
			if not v7 then
				return false, "no Blox Fruit in backpack or inventory, skipping this quest"
			end
			VxezeNotify("Hidden Event", "Loading " .. v7 .. " from inventory to eat for " .. tostring(arg), "info", { Key = "hiddenloadfruit" })
			game:GetService("ReplicatedStorage").Remotes.CommF_:InvokeServer("LoadFruit", v7)
			local now = tick()
			do local __brk11 = false while true do repeat
				task.wait(0.3)
				v6 = FindHiddenFruitTool()
				if not (v6 or tick() - now > 4) then
					break
				end
				__brk11 = true break
			 until true if __brk11 then break end end end
			if not v6 then
				return false, "could not load a Blox Fruit from inventory, skipping this quest"
			end
		end
		pcall(function()
			localPlayer.Character.Humanoid:EquipTool(v6)
		end)
		task.wait(0.4)
		local eatRemote = v6:FindFirstChild("EatRemote")
		if eatRemote then
			pcall(function()
				eatRemote:InvokeServer("Eat")
			end)
		end
		local now = tick()
		do local __brk12 = false while true do repeat
			task.wait(0.3)
			if not (localPlayer.Data.DevilFruit.Value ~= "" or tick() - now > 4) then
				break
			end
			__brk12 = true break
		 until true if __brk12 then break end end end
		if localPlayer.Data.DevilFruit.Value == "" then
			return false, "could not eat the Blox Fruit, skipping this quest"
		end
		VxezeNotify("Hidden Event", "Ate " .. tostring(localPlayer.Data.DevilFruit.Value) .. " for " .. tostring(arg), "success", { Key = "hiddenatefruit" })
		task.wait(1.5)
		if not GetHiddenFruitM1() then
			return false, "the eaten fruit has no M1 attack"
		end
		return true
	end
	UseHiddenSkillAt = function(arg)
		if not EquipHiddenWeapon("Blox Fruit") then
			return false
		end
		local skills = localPlayer.PlayerGui.Main:FindFirstChild("Skills")
		skills = skills and skills:FindFirstChild(localPlayer.Data.DevilFruit.Value)
		local v6 = nil
		for _, v7 in ipairs({ "Z", "X", "C", "V", "F" }) do
			local v8 = skills and skills:FindFirstChild(v7)
			local title = v8 and v8:FindFirstChild("Title")
			local cooldown = v8 and v8:FindFirstChild("Cooldown")
			if v8 and (not title or not title:IsA("TextLabel") or title.TextColor3.R > 0.9) and (not cooldown or cooldown.Size.X.Scale <= 0) then
				v6 = v7
				break
			end
		end
		if not skills then
			HiddenEvent.skillIndex = (HiddenEvent.skillIndex or 0) % 4 + 1
			v6 = ({ "Z", "X", "C", "V" })[HiddenEvent.skillIndex]
		end
		if not v6 then
			task.wait(0.5)
			return true
		end
		FaceHiddenTarget(arg.Position)
		pcall(function()
			VirtualInputManager:SendKeyEvent(true, v6, false, game)
		end)
		task.wait(0.1)
		pcall(function()
			VirtualInputManager:SendKeyEvent(false, v6, false, game)
		end)
		task.wait(1.5)
		return true
	end
	ShootHiddenGunAt = function(arg)
		local Gun = EquipHiddenWeapon("Gun")
		local flag = not Gun
		local flag2
		if flag then
			flag2 = os.clock() - (HiddenEvent.boughtGun or 0) > 30
		else
			flag2 = flag
		end
		if flag2 then
			HiddenEvent.boughtGun = os.clock()
			CommF:InvokeServer("BuyItem", "Slingshot")
			return false
		end
		if flag then
			return false
		end
		FaceHiddenTarget(arg.Position)
		task.wait(0.1)
		local v6 = workspace.CurrentCamera:WorldToViewportPoint(arg.Position)
		local v7 = getupvalues(require(ReplicatedStorage.Controllers.CombatController).Attack)[9]
		if type(v7) == "function" and debug.info(v7, "n") == "shootGun" and Gun.Parent == localPlayer.Character then
			local guiInset = game:GetService("GuiService"):GetGuiInset()
			pcall(v7, Gun, {
				UserInputType = Enum.UserInputType.Touch,
				Position = Vector3.new(v6.X - guiInset.X, v6.Y - guiInset.Y, 0),
			})
		else
			pcall(function()
				VirtualInputManager:SendMouseButtonEvent(v6.X, v6.Y, 0, true, game, 0)
			end)
			task.wait(0.05)
			pcall(function()
				VirtualInputManager:SendMouseButtonEvent(v6.X, v6.Y, 0, false, game, 0)
			end)
		end
		task.wait(1.2)
		return true
	end
	GetHiddenRaidHint = function()
		local flag = not HiddenEvent.hint
		if not flag then
			local time_ = HiddenEvent.hint.time
			flag = tick() - time_ > 20
		end
		if flag then
			local ok, result = pcall(function()
				return ReplicatedStorage.Modules.Net["RF/RequestNextRaidHint"]:InvokeServer()
			end)
			HiddenEvent.hint = { time = tick(), data = ok and type(result) == "table" and result or {} }
			if HiddenEvent.hint.data.Island and tonumber(HiddenEvent.hint.data.Seconds) then
				HiddenEvent.expectedBoss = {
					key = os.date("!%Y%m%d%H", os.time() + tonumber(HiddenEvent.hint.data.Seconds) + 5),
					hint = HiddenEvent.hint.data,
				}
			end
		end
		local expectedBoss = HiddenEvent.expectedBoss
		if not HiddenEvent.hint.data.Island and expectedBoss and expectedBoss.key == os.date("!%Y%m%d%H") and os.date("!*t").min < 8 then
			return { Island = expectedBoss.hint.Island, Boss = expectedBoss.hint.Boss, State = "Triggered", Seconds = 0 }
		end
		return HiddenEvent.hint.data
	end
	FindHiddenBoss = function(arg, arg2)
		for _, child in ipairs(workspace.Enemies:GetChildren()) do
			local position = child:GetPivot().Position
			if IsHiddenTarget(child) and ((position - arg2).Magnitude < 1500 or localPlayer:DistanceFromCharacter(position) < 1500) then
				for _, v6 in ipairs(arg) do
					if string.find(child.Name, v6, 1, true) then
						return child
					end
				end
			end
		end
	end
	GetChargedClouds = function()
		return GetHiddenState("Electric Fighting Teacher", function(arg, arg2, arg3, arg4)
			if arg2 == "Charge" and typeof(arg3) == "Instance" then
				arg[arg3] = arg[arg3] or {}
				if typeof(arg4) == "Instance" and not table.find(arg[arg3], arg4) then
					table.insert(arg[arg3], arg4)
				end
			elseif arg2 == "Split" and typeof(arg3) == "Instance" and type(arg4) == "table" then
				arg[arg3] = arg[arg3] or {}
				for _, v6 in ipairs(arg4) do
					table.insert(arg[arg3], v6)
				end
			elseif arg2 == "Break" and typeof(arg3) == "Instance" then
				arg[arg3] = nil
			end
		end)
	end
	HitChargedCloud = function()
		for k, v6 in pairs(GetChargedClouds()) do
			local M1HitRegistry = nil
			for _, v7 in ipairs(v6) do
				if v7.Parent and v7:HasTag("M1HitRegistry") then
					M1HitRegistry = v7
					break
				else
					M1HitRegistry = nil
				end
			end
			M1HitRegistry = M1HitRegistry or k.Parent and k:HasTag("M1HitRegistry") and k
			if M1HitRegistry then
				HitHiddenPart(M1HitRegistry)
				return true
			end
			GetChargedClouds()[k] = nil
		end
	end
	PlayHiddenBellTune = function(arg, arg2)
		for i_, note in ipairs(arg.notes) do
			local str2 = tostring(note)
			local n = arg.start + (i_ - 1) * arg.beat
			local v6 = workspace
			local n3 = n + arg.good
			if v6:GetServerTimeNow() <= n3 then
				if str2 == "Fruit" and not GetHiddenFruitM1() then
					pcall(EnsureHiddenFruit, "Echoes Through the Clouds")
				end
				local v7 = EquipHiddenWeapon(str2 == "Fruit" and "Blox Fruit" or str2)
				do local __brk13 = false while true do repeat
					task.wait()
					if v7 and v7.Parent ~= localPlayer.Character then
						pcall(localPlayer.Character.Humanoid.EquipTool, localPlayer.Character.Humanoid, v7)
					end
					if not (workspace:GetServerTimeNow() >= n - 0.08 or not SQSettings["Auto Secret Quest"]) then
						break
					end
					__brk13 = true break
				 until true if __brk13 then break end end end
				FaceHiddenTarget(arg2.Position)
				if str2 == "Gun" and v7 then
					local v8 = workspace.CurrentCamera:WorldToViewportPoint(arg2.Position)
					local v9 = getupvalues(require(ReplicatedStorage.Controllers.CombatController).Attack)[9]
					if type(v9) == "function" and v7.Parent == localPlayer.Character then
						local guiInset = game:GetService("GuiService"):GetGuiInset()
						pcall(v9, v7, {
							UserInputType = Enum.UserInputType.Touch,
							Position = Vector3.new(v8.X - guiInset.X, v8.Y - guiInset.Y, 0),
						})
					else
						pcall(function()
							VirtualInputManager:SendMouseButtonEvent(v8.X, v8.Y, 0, true, game, 0)
						end)
						pcall(function()
							VirtualInputManager:SendMouseButtonEvent(v8.X, v8.Y, 0, false, game, 0)
						end)
					end
				elseif str2 == "Fruit" and v7 then
					pcall(function()
						VirtualInputManager:SendKeyEvent(true, "Z", false, game)
					end)
					pcall(function()
						VirtualInputManager:SendKeyEvent(false, "Z", false, game)
					end)
				elseif str2 == "Fruit" then
					NotifyHiddenFruitM1("Echoes Through the Clouds")
				end
				if str2 ~= "Gun" then
					HiddenModules.RegisterAttack:FireServer(0.3)
					HiddenModules.RegisterHit:FireServer(arg2)
				end
			end
		end
		HiddenEvent.bellQuiet = tick() + 6
		task.wait(1)
	end
	FindHiddenRaidShip = function(arg)
		local v6 = nil
		local v7
		local function fn(arg2)
			for _, child in ipairs(arg2:GetChildren()) do
				if child:IsA("Model") and child ~= workspace.Map then
					local v8 = string.lower(child.Name)
					if string.find(v8, "ship", 1, true) or string.find(v8, "brigade", 1, true) or string.find(v8, "galleon", 1, true) or string.find(v8, "boat", 1, true) then
						local ok, result = pcall(function()
							return child:GetPivot().Position
						end)
						if ok then
							local magnitude = (result - arg).Magnitude
							if magnitude < 2500 and (not v7 or magnitude < v7) then
								v6 = child
								v7 = magnitude
							end
						end
					end
				end
			end
		end
		fn(workspace)
		fn(workspace.Map)
		fn(workspace.Enemies)
		return v6
	end
	ListHiddenRaidShips = function(arg)
		local tbl9 = {}
		local function fn(arg2)
			for _, child in ipairs(arg2:GetChildren()) do
				if child:IsA("Model") and child ~= workspace.Map then
					local v6 = string.lower(child.Name)
					if string.find(v6, "brigade", 1, true) or string.find(v6, "ship", 1, true) or string.find(v6, "galleon", 1, true) then
						local ok, result = pcall(function()
							return child:GetPivot().Position
						end)
						if ok and (result - arg).Magnitude < 3000 then
							table.insert(tbl9, { model = child, pos = result, dist = (result - arg).Magnitude })
						end
					end
				end
			end
		end
		fn(workspace.Enemies)
		fn(workspace)
		fn(workspace.Map)
		table.sort(tbl9, function(arg2, arg3)
			return arg2.dist < arg3.dist
		end)
		return tbl9
	end
	ListenHiddenRaidChat = function()
		if HiddenEvent.raidChat then
			return
		end
		local tbl9 = {}
		for _, descendant in ipairs(ReplicatedStorage:GetDescendants()) do
			if (descendant:IsA("RemoteEvent") or descendant:IsA("UnreliableRemoteEvent")) and string.find(descendant.Name, "Chat", 1, true) then
				table.insert(tbl9, descendant)
			end
		end
		if #tbl9 == 0 then
			return
		end
		HiddenEvent.raidChat = true
		local function fn(...)
			local str2 = ""
			local function fn2(arg)
				if type(arg) == "string" then
					str2 = str2 .. (" " .. arg)
				elseif type(arg) == "table" then
					for _, v6 in pairs(arg) do
						if type(v6) == "string" then
							str2 = str2 .. (" " .. v6)
						end
					end
				end
			end
			for _, v6 in ipairs({ ... }) do
				fn2(v6)
			end
			str2 = string.lower(str2)
			if string.find(str2, "pirate sails", 1, true) or string.find(str2, "fleet will be", 1, true) or string.find(str2, "lookouts have spotted", 1, true) then
				HiddenEvent.raidWarn = tick()
				HiddenNotify("Pirate fleet spotted, manning the fortress cannons", "raidwarn" .. math.floor(tick() / 60), "found")
			end
		end
		for _, v6 in ipairs(tbl9) do
			v6.OnClientEvent:Connect(fn)
		end
	end
	GetCannonAimState = function(arg)
		if HiddenEvent.cannonState and HiddenEvent.cannonState.seat == arg then
			return HiddenEvent.cannonState
		end
		if tick() - (HiddenEvent.cannonScanAt or 0) < 3 then
			return nil
		end
		HiddenEvent.cannonScanAt = tick()
		for _, v6 in pairs(getgc(true)) do
			if type(v6) == "table" and rawget(v6, "targetYaw") ~= nil and rawget(v6, "seat") == arg then
				HiddenEvent.cannonState = v6
				return v6
			end
		end
	end
	SetCannonAim = function(arg, arg2)
		local center = arg.center
		local position = arg.seat.Position
		local vector = Vector3.new(arg2.X - center.X, 0, arg2.Z - center.Z)
		if vector.Magnitude < 40 then
			return
		end
		local vector2 = Vector3.new(arg2.X - position.X, 0, arg2.Z - position.Z)
		local restForward = vector2.Magnitude <= 0.01 and arg.restForward or vector2.Unit
		local n = math.clamp(arg2.Y - position.Y, -300, 60)
		local n3 = position + restForward * math.clamp(vector2.Magnitude, 8, 700) + Vector3.new(0, n, 0)
		local restForward2 = arg.restForward
		local targetYaw = (math.atan2(vector.Unit.X, vector.Unit.Z) - math.atan2(restForward2.X, restForward2.Z) + 3.1415926535897931) % 6.2831853071795862 - 3.1415926535897931
		local n4 = math.max(Vector3.new(n3.X - position.X, 0, n3.Z - position.Z).Magnitude, 8) / 180
		local targetPitch = math.clamp(math.atan2((n3.Y - position.Y + 2.25 + 0.5 * workspace.Gravity * n4 * n4) / n4, 180), 0, 1.1344640137963142)
		arg.targetYaw = targetYaw
		arg.targetPitch = targetPitch
		arg.yaw = targetYaw
		arg.pitch = targetPitch
		arg.yawVel = 0
		local model = arg.model
		local parent
		if model then
			parent = model
		else
			parent = arg.seat and arg.seat.Parent
		end
		local remotes = ReplicatedStorage:FindFirstChild("Remotes")
		remotes = remotes and remotes:FindFirstChild("MarineBusterAim")
		local flag = parent and remotes
		if flag then
			flag = tick() - (HiddenEvent.cannonRelay or 0) > 0.05
		end
		if flag then
			HiddenEvent.cannonRelay = tick()
			pcall(function()
				remotes:FireServer(parent, targetYaw, targetPitch)
			end)
		end
	end
	AimHiddenCannon = function(cannonTarget)
		local bonusMomentLocations = workspace.Map.MarineBase:FindFirstChild("BonusMoment_Locations")
		local humanoid = localPlayer.Character:FindFirstChildOfClass("Humanoid")
		local seatPart = humanoid and humanoid.SeatPart
		if not seatPart or seatPart.Parent.Name ~= "MarineBusterCannon" then
			local v6 = ipairs
			bonusMomentLocations = bonusMomentLocations and bonusMomentLocations:GetChildren() or {}
			local v7 = nil
			seatPart = nil
			for _, bonusMomentLocation in pairs(v6(bonusMomentLocations)) do
				local seat = bonusMomentLocation.Name == "MarineBusterCannon" and bonusMomentLocation:FindFirstChild("Seat")
				local flag
				if seat then
					flag = not seat.Occupant or seat.Occupant.Parent == localPlayer.Character
				else
					flag = seat
				end
				if flag then
					local magnitude = (seat.Position - cannonTarget).Magnitude
					if not v7 or magnitude < v7 then
						v7 = magnitude
						seatPart = seat
					end
				end
			end
			if not seatPart then
				return false
			end
			if localPlayer:DistanceFromCharacter(seatPart.Position) > 10 then
				HiddenMove(seatPart.CFrame * CFrame.new(0, 4, 0))
				return true
			end
			HiddenRelease()
			TweenManager.CancelTweenOnly()
			localPlayer.Character.HumanoidRootPart.CFrame = seatPart.CFrame * CFrame.new(0, 2, 0)
			task.wait(0.2)
			seatPart:Sit(humanoid)
			task.wait(0.6)
			HiddenEvent.cannonState = nil
		end
		local v6 = GetCannonAimState(seatPart)
		if not v6 then
			return false
		end
		HiddenEvent.cannonTarget = cannonTarget
		if not HiddenEvent.cannonLoop then
			HiddenEvent.cannonLoop = game:GetService("RunService").RenderStepped:Connect(function(...) end)
		end
		pcall(SetCannonAim, v6, cannonTarget)
		task.wait(0.2)
		return true
	end
	FireHiddenCannon = function(arg)
		local bonusMomentLocations = workspace.Map.MarineBase:FindFirstChild("BonusMoment_Locations")
		local v6 = ipairs
		bonusMomentLocations = bonusMomentLocations and bonusMomentLocations:GetChildren() or {}
		local v7 = nil
		local v8 = nil
		for _, bonusMomentLocation in pairs(v6(bonusMomentLocations)) do
			local seat = bonusMomentLocation.Name == "MarineBusterCannon" and bonusMomentLocation:FindFirstChild("Seat")
			if seat and (not seat.Occupant or seat.Occupant.Parent == localPlayer.Character) then
				local magnitude = (seat.Position - arg).Magnitude
				if not v7 or magnitude < v7 then
					v7 = magnitude
					v8 = seat
				end
			end
		end
		if not v8 then
			return false
		end
		local humanoid = localPlayer.Character:FindFirstChildOfClass("Humanoid")
		if humanoid.SeatPart ~= v8 then
			if localPlayer:DistanceFromCharacter(v8.Position) > 8 then
				HiddenMove(v8.CFrame * CFrame.new(0, 3, 0))
				return true
			end
			HiddenRelease()
			TweenManager.CancelTweenOnly()
			localPlayer.Character.HumanoidRootPart.CFrame = v8.CFrame * CFrame.new(0, 2, 0)
			task.wait(0.2)
			v8:Sit(humanoid)
			task.wait(0.5)
		end
		local currentCamera = workspace.CurrentCamera
		currentCamera.CFrame = CFrame.lookAt(v8.Position + Vector3.new(0, 12, 0) + (v8.Position - arg).Unit * 10, arg)
		task.wait(0.1)
		local v9, v10 = currentCamera:WorldToViewportPoint(arg)
		if v10 then
			pcall(function()
				VirtualInputManager:SendMouseButtonEvent(v9.X, v9.Y, 0, true, game, 0)
			end)
			task.wait(0.05)
			pcall(function()
				VirtualInputManager:SendMouseButtonEvent(v9.X, v9.Y, 0, false, game, 0)
			end)
		end
		task.wait(0.6)
		return true
	end
	ShootHiddenCannon = function(arg)
		local humanoid = localPlayer.Character and localPlayer.Character:FindFirstChildOfClass("Humanoid")
		humanoid = humanoid and humanoid.SeatPart
		if not humanoid or humanoid.Parent.Name ~= "MarineBusterCannon" then
			return false
		end
		if tick() - (HiddenEvent.cannonShot or 0) < 1.2 then
			return true
		end
		local currentCamera = workspace.CurrentCamera
		local v6, v7 = currentCamera:WorldToViewportPoint(arg)
		if not v7 then
			currentCamera.CFrame = CFrame.lookAt(humanoid.Position + Vector3.new(0, 10, 0) + (humanoid.Position - arg).Unit * 8, arg)
			task.wait(0.12)
			v6, v7 = currentCamera:WorldToViewportPoint(arg)
		end
		if not v7 then
			return false
		end
		HiddenEvent.cannonShot = tick()
		pcall(function()
			VirtualInputManager:SendMouseButtonEvent(v6.X, v6.Y, 0, true, game, 0)
		end)
		task.wait(0.06)
		pcall(function()
			VirtualInputManager:SendMouseButtonEvent(v6.X, v6.Y, 0, false, game, 0)
		end)
		return true
	end
	LeaveHiddenCannon = function()
		local humanoid = localPlayer.Character and localPlayer.Character:FindFirstChildOfClass("Humanoid")
		if humanoid and humanoid.SeatPart and humanoid.SeatPart.Parent.Name == "MarineBusterCannon" then
			humanoid.Sit = false
			humanoid.Jump = true
		end
	end
	AttackHiddenSpot = function(arg)
		if localPlayer:DistanceFromCharacter(arg.Position) > 10 then
			HiddenMove(arg.CFrame * CFrame.new(0, 4, 4))
			return
		end
		HiddenHold(arg.CFrame * CFrame.new(0, 4, 4))
		EquipHiddenWeapon("Melee")
		if os.clock() - (HiddenEvent.lastHit or 0) >= 0.4 then
			HiddenEvent.lastHit = os.clock()
			HiddenModules.RegisterAttack:FireServer(0.3)
			HiddenModules.RegisterHit:FireServer(arg)
		end
	end
	RunMagmaOreCave = function()
		local magmaCave = workspace.Map:FindFirstChild("MagmaCave")
		local humanoidRootPart = localPlayer.Character and localPlayer.Character:FindFirstChild("HumanoidRootPart")
		if not magmaCave or not humanoidRootPart then
			return
		end
		local bonusMomentLocations = magmaCave:FindFirstChild("BonusMoment_Locations")
		bonusMomentLocations = bonusMomentLocations and bonusMomentLocations:FindFirstChildWhichIsA("BasePart")
		if not bonusMomentLocations or (humanoidRootPart.Position - bonusMomentLocations.Position).Magnitude > 1500 then
			return
		end
		for _, child in ipairs(workspace.Enemies:GetChildren()) do
			if child.Name == "Magma Drill" and IsHiddenTarget(child) then
				KillHiddenEnemy(child)
				HiddenEvent.checked = 0
				return "Destroy the Magma Drill"
			end
		end
	end
	FindAwakenedBoss = function(arg, arg2)
		for _, child in ipairs(workspace.Enemies:GetChildren()) do
			if child:GetAttribute("BossIndicatorAwakened") and IsHiddenTarget(child) then
				local flag = true
				if arg2 then
					flag = false
					for _, v6 in ipairs(arg2) do
						if string.find(child.Name, v6, 1, true) then
							flag = true
						end
					end
				end
				if flag and (not arg or (child:GetPivot().Position - arg).Magnitude < 3000) then
					return child
				end
			end
		end
	end
	HitHiddenTriggers = function(arg, arg2)
		local v6 = nil
		local v7 = nil
		for _, v8 in ipairs(arg) do
			local descendants = v8 and v8:GetDescendants() or {}
			table.insert(descendants, v8)
			for _, descendant in ipairs(descendants) do
				if descendant:IsA("BasePart") and descendant:HasTag("M1HitRegistry") and (arg2 or descendant.Transparency < 1) then
					local v9 = localPlayer:DistanceFromCharacter(descendant.Position)
					if not v6 or v9 < v6 then
						v6 = v9
						v7 = descendant
					end
				end
			end
		end
		if v7 then
			HitHiddenPart(v7)
			return true
		end
	end
	GetHiddenBossHour = function()
		local v6 = os.date("!%Y%m%d%H")
		if not HiddenEvent.bossHour or HiddenEvent.bossHour.key ~= v6 then
			HiddenEvent.bossHour = { key = v6, checked = {}, active = nil }
			local expectedBoss = HiddenEvent.expectedBoss
			if expectedBoss and expectedBoss.key == v6 then
				for _, v7 in ipairs(HiddenQuests) do
					if v7.BossNames and not IsHiddenBossHinted(expectedBoss.hint, v7.HintIsland, v7.BossNames) then
						HiddenEvent.bossHour.checked[v7.Name] = true
					end
				end
			end
		end
		return HiddenEvent.bossHour
	end
	IsHiddenBossHinted = function(arg, arg2, arg3)
		if not arg.Island then
			return false
		end
		if table.find(arg3, arg.Boss) then
			return true
		end
		for _, v6 in ipairs(HiddenQuests) do
			if v6.BossNames and table.find(v6.BossNames, arg.Boss) then
				return false
			end
		end
		return arg.Island == arg2
	end
	IsHiddenHourUseful = function(arg)
		local v6 = GetHiddenRaidHint()
		if not v6 or not v6.Island or not v6.Boss then
			return true
		end
		for _, v7 in ipairs(HiddenQuests) do repeat
			if arg["Sea1/" .. v7.Island .. "/" .. v7.Name] ~= true then
				if v7.BossNames then
					if IsHiddenBossHinted(v6, v7.HintIsland or v7.Island, v7.BossNames) then
						return true
					end
					break
				end
				if v6.Island == (v7.HintIsland or v7.Island) then
					return true
				end
			end
		 until true end
		return false
	end
	ListHiddenServers = function()
		local tbl9 = {}
		local ok, result = pcall(function()
			return ReplicatedStorage.__ServerBrowser:InvokeServer(1)
		end)
		if ok and type(result) == "table" then
			for k in pairs(result) do
				if type(k) == "string" then
					tbl9[k] = true
				end
			end
		end
		return tbl9
	end
	QueueHiddenReload = function()
		local queueOnTeleport = rawget(getgenv(), "queue_on_teleport") or syn and syn.queue_on_teleport or fluxus and fluxus.queue_on_teleport
		if not queueOnTeleport then
			return false
		end
		pcall(function()
			queueOnTeleport([[task.spawn(function()
	repeat
		task.wait(1)
	until game:IsLoaded()
	local players = game:GetService("Players")
	repeat
		task.wait(0.5)
	until players.LocalPlayer
	local player = players.LocalPlayer
	repeat
		task.wait(0.5)
	until player:FindFirstChild("PlayerGui")
	local waited = 0
	while not player.Character and waited < 240 do
		task.wait(2)
		waited = waited + 2
		if waited > 14 and player.PlayerGui:FindFirstChild("TeamSelection") then
			pcall(function()
				game:GetService("ReplicatedStorage").Remotes.CommF_:InvokeServer("SetTeam", "Pirates")
			end)
		end
	end
	local character = player.Character or player.CharacterAdded:Wait()
	character:WaitForChild("HumanoidRootPart", 60)
	task.wait(5)
	pcall(function()
		loadstring(readfile("BF-VxezeHub.lua"))()
	end)
end)]])
		end)
		return true
	end
	HopHiddenServer = function()
		HiddenEvent.hopped = HiddenEvent.hopped or {}
		QueueHiddenReload()
		local v6 = ListHiddenServers()
		for i_ = 1, 2 do
			for k in pairs(v6) do
				if k ~= game.JobId and not HiddenEvent.hopped[k] then
					HiddenEvent.hopped[k] = true
					HiddenNotify("Dead boss hour, switching server", "hop" .. k, "travel")
					local function fn()
						ReplicatedStorage.__ServerBrowser:InvokeServer("teleport", k)
					end
					pcall(fn)
					return true
				end
			end
			HiddenEvent.hopped = {}
		end
		return false
	end
	RunChefsKiss = function(arg)
		local chefMissing = HiddenEvent.chefMissing
		local flag
		if chefMissing then
			local time_ = HiddenEvent.chefMissing.time
			flag = tick() - time_ < 300
		else
			flag = chefMissing
		end
		if flag then
			local v6 = GatherChefIngredients(arg)
			if v6 then
				return v6
			end
			HiddenEvent.chefMissing = nil
			HiddenEvent.cooked = 0
		end
		local cauldronMoment = workspace.Map.Pirate:FindFirstChild("Cauldron_Moment")
		if cauldronMoment then
			cauldronMoment = cauldronMoment:FindFirstChild("Cauldron") or cauldronMoment:FindFirstChildWhichIsA("BasePart", true)
		end
		local flag2 = not cauldronMoment
		if not flag2 then
			flag2 = tick() - (HiddenEvent.cooked or 0) <= 15
		end
		if flag2 then
			return
		end
		if not HiddenSettle(cauldronMoment:GetPivot().Position + Vector3.new(0, 3, 6), 10) then
			return "Go to the tavern cauldron"
		end
		HiddenEvent.cooked = tick()
		local response = arg:InvokeServer("OpenCauldron")
		if type(response) ~= "table" then
			return "Waiting for the cauldron to open"
		end
		local tbl9 = {}
		local v6 = ipairs
		local slots = response.Slots or {}
		for _, slot in pairs(v6(slots)) do
			if not response.Placed[slot] then
				local v7 = pairs
				local owned = response.Owned and response.Owned[slot] or {}
				local flag3 = nil
				for k, v8 in pairs(v7(owned)) do
					if not (v8 > 0) then
						flag3 = nil
					else
						local response2 = arg:InvokeServer("Insert", k)
						if type(response2) == "table" then
							flag3 = true
							response = response2
							break
						else
							flag3 = nil
						end
					end
				end
				if not flag3 then
					table.insert(tbl9, tostring(response.Examples and response.Examples[slot] and response.Examples[slot][1] or slot))
				end
			end
		end
		if #tbl9 > 0 then
			arg:FireServer("CloseCauldron")
			HiddenNotify("Chef's Kiss needs: " .. table.concat(tbl9, ", "), "chefmissing", "warning")
			HiddenEvent.chefMissing = { time = tick(), text = "Chef's Kiss needs " .. table.concat(tbl9, ", "), needs = response.Slots }
			return HiddenEvent.chefMissing.text, true
		end
		local response2 = arg:InvokeServer("Cook")
		arg:FireServer("CloseCauldron")
		HiddenEvent.awakened = HiddenEvent.awakened or {}
		if response2 == "Cooked" then
			HiddenEvent.awakened["Chef's Kiss"] = tick()
			HiddenNotify("Chef's Kiss: recipe cooked, the Chef is awakening", "chefcooked", "success")
		end
		return "Cook the Chef's recipe"
	end
	CreateBossQuest = function(arg, active, arg2, arg3, arg4, arg5)
		return {
			Island = arg,
			Name = active,
			HintIsland = arg2,
			BossNames = arg3,
			RetryDelay = 300,
			Precheck = function(arg6)
				local v6 = GetHiddenBossHour()
				local flag = IsHiddenBossHinted(arg6, arg2, arg3) or v6.active == active
				local flag2
				if flag then
					flag2 = flag
				else
					flag2 = tick() - ((HiddenEvent.announced or {})[active] or 0) < 400
				end
				if flag2 then
					return true
				end
				if v6.active then
					return false, "awakened boss is on " .. tostring(v6.active) .. " this hour"
				end
				return false, "waiting for the XX:50 boss hint"
			end,
			Run = function(arg6)
				local v6 = GetHiddenIsland(arg)
				local position = v6 and v6.World.Position or localPlayer.Character:GetPivot().Position
				FindHiddenBoss(arg3, position)
				HiddenEvent.awakened = HiddenEvent.awakened or {}
				local v7 = FindAwakenedBoss(position, arg3)
				if v7 then
					GetHiddenBossHour().active = active
					HiddenEvent.bossFight = { quest = active, time = tick() }
					KillHiddenEnemy(v7)
					HiddenEvent.checked = 0
					return "Defeat the awakened " .. v7.Name
				end
				local v8 = GetHiddenBossHour()
				local v9 = GetHiddenRaidHint()
				local v10 = IsHiddenBossHinted(v9, arg2, arg3)
				if arg6.Active and not v10 and os.date("!*t").min >= 12 then
					v8.checked[active] = true
					v8.active = nil
					return arg3[1] .. " window passed this hour, wait for XX:50 hint", true
				end
				if arg6.Active then
					v8.active = active
					if arg4 then
						local v11, v12 = arg4(arg6)
						if v11 then
							return v11, v12
						end
					end
					return "Waiting for " .. arg3[1] .. " to awaken"
				end
				if v8.active == active then
					v8.active = nil
				end
				if v10 then
					local num = tonumber(v9.Seconds)
					local flag = arg5
					if arg5 then
						flag = v9.State == "Triggered"
						if not flag then
							flag = (num or math.huge) <= 0
						end
					end
					if flag then
						local v11, v12 = arg5(arg6)
						if v11 then
							return v11, v12
						end
					end
					return arg3[1] .. " stirs on " .. arg .. (num and " in ~" .. FormatMagnetTime(num) or " soon"), (num or 0) > 180
				end
				v8.checked[active] = true
				return "No awakened " .. arg3[1] .. " this hour", true
			end,
		}
	end
	do
		local tbl9 = {}
		local Jungle = CreateBossQuest("Jungle", "Banana Tree", "Jungle", { "Gorilla King" }, function()
			local v6 = GetHiddenState("Banana Tree", function(arg, arg2, arg3)
				if arg2 == "Availability" then
					arg.tree = typeof(arg3) == "Instance" and arg3 or nil
				elseif arg2 == "Reset" or arg2 == "Finale" then
					arg.tree = nil
				end
			end)
			if HitHiddenTriggers({ v6.tree and v6.tree.Parent and v6.tree or workspace.Map.Jungle:FindFirstChild("BananaTrees") }) then
				return "Shake the banana tree"
			end
		end)
		local v6 = CreateBossQuest("Frozen Village", "Frozen Defense", "Frozen Village", { "Yeti" }, function()
			local bonusMomentLocations = workspace.Map.Ice:FindFirstChild("BonusMoment_Locations")
			local v6 = ipairs
			local descendants = bonusMomentLocations and bonusMomentLocations:GetDescendants() or {}
			local v7 = nil
			local v8 = nil
			for _, descendant in pairs(v6(descendants)) do
				local attribute = descendant:GetAttribute("FrozenDefenseRockPresent")
				local isBasePart = descendant:IsA("BasePart") and descendant or descendant:IsA("Model") and (descendant.PrimaryPart or descendant:FindFirstChildWhichIsA("BasePart", true))
				if attribute ~= nil and attribute ~= false and isBasePart then
					local v9 = localPlayer:DistanceFromCharacter(isBasePart.Position)
					if not v7 or v9 < v7 then
						v7 = v9
						v8 = isBasePart
					end
				end
			end
			if v8 then
				AttackHiddenSpot(v8)
				return "Break the cursed ice rocks"
			end
			if HitHiddenTriggers({ bonusMomentLocations }) then
				return "Break the cursed ice rocks"
			end
			local bossFight = HiddenEvent.bossFight
			local flag = bossFight and bossFight.quest == "Frozen Defense"
			if flag then
				local time_ = bossFight.time
				flag = tick() - time_ < 240
			end
			if flag then
				local position = GetHiddenIsland("Frozen Village")
				position = position and position.World.Position
				for _, child in ipairs(workspace.NPCs:GetChildren()) do
					if string.find(string.lower(child.Name), "villager", 1, true) and position and (child:GetPivot().Position - position).Magnitude < 900 then
						if not HiddenSettle(child:GetPivot().Position + Vector3.new(0, 2, 4), 8) then
							return "Go to " .. child.Name
						end
						TalkHiddenQuestNpc(child.Name, { "Yeti", "thank", "reward", "done" })
						HiddenEvent.bossFight = nil
						return "Report the Yeti to " .. child.Name
					end
				end
			end
		end)
		local v7 = CreateBossQuest("Magma Village", "One Last Eruption", "Magma Village", { "Magma Admiral", "Magma General" }, function(arg)
			local v7 = GetHiddenState("One Last Eruption", function(arg2, arg3, spots)
				if arg3 == "Setup" and type(spots) == "table" then
					arg2.spots = spots
					arg2.destroyed = {}
				elseif arg3 == "Destroyed" and arg2.destroyed then
					arg2.destroyed[spots] = true
				end
			end)
			if not v7.spots then
				if tick() - (v7.asked or 0) > 5 then
					v7.asked = tick()
					arg:FireServer("Init")
				end
				return "Waiting for the lava fissures"
			end
			local bonusMomentLocations = workspace.Map.Magma:FindFirstChild("BonusMoment_Locations")
			local v8 = nil
			local v9 = nil
			for k, spot in pairs(v7.spots) do
				if not v7.destroyed[k] then
					local v10 = localPlayer:DistanceFromCharacter(spot.Position)
					if not v8 or v10 < v8 then
						v8 = v10
						v9 = spot
					end
				end
			end
			if not v9 then
				return
			end
			if v8 > 10 then
				HiddenMove(v9 * CFrame.new(0, 4, 3))
				return "Go to the next lava fissure"
			end
			local v10 = ipairs
			bonusMomentLocations = bonusMomentLocations and bonusMomentLocations:GetChildren() or {}
			local v11 = nil
			local v12 = nil
			for _, bonusMomentLocation in pairs(v10(bonusMomentLocations)) do
				if bonusMomentLocation.Name == "Volcano Fissure" and bonusMomentLocation:IsA("BasePart") then
					local magnitude = (bonusMomentLocation.Position - v9.Position).Magnitude
					if not v11 or magnitude < v11 then
						v11 = magnitude
						v12 = bonusMomentLocation
					end
				end
			end
			HiddenHold(v9 * CFrame.new(0, 4, 3))
			EquipHiddenWeapon("Melee")
			HiddenModules.RegisterAttack:FireServer(0.3)
			local v13 = nil
			local v14 = nil
			for _, child in ipairs(workspace:GetChildren()) do
				if child.Name == "MagmaFissure" and child:IsA("Model") then
					local ok, result = pcall(child.GetPivot, child)
					ok = ok and (result.Position - v9.Position).Magnitude
					if ok and (not v13 or ok < v13) then
						v13 = ok
						v14 = child
					end
				end
			end
			if v14 and v13 < 25 then
				local flag = false
				for _, descendant in ipairs(v14:GetDescendants()) do
					if descendant:IsA("BasePart") then
						HiddenModules.RegisterHit:FireServer(descendant)
						flag = true
					end
				end
				if not flag then
					HiddenModules.RegisterHit:FireServer(v14)
				end
			elseif v12 then
				HiddenModules.RegisterHit:FireServer(v12)
			end
			pcall(getgenv().ClickM1)
			task.wait(0.35)
			return "Break the lava fissures"
		end)
		local Fountain = CreateBossQuest("Fountain", "Fountain Wire Repair", "Fountain City", { "Cyborg" }, function()
			if HitHiddenTriggers({ workspace._WorldOrigin:FindFirstChild("FountainWireNodes") }, true) then
				return "Repair the sparking wires"
			end
		end)
		local v8 = CreateBossQuest("Marine Fortress", "Fortress Under Fire", "Marine Fortress", { "Vice Admiral" }, function()
			local bonusMomentLocations = workspace.Map.MarineBase:FindFirstChild("BonusMoment_Locations")
			bonusMomentLocations = bonusMomentLocations and bonusMomentLocations:FindFirstChild("MainBase")
			if not bonusMomentLocations then
				return
			end
			local y = nil
			local v8 = nil
			for _, descendant in ipairs(bonusMomentLocations:GetDescendants()) do
				if descendant:IsA("BasePart") and descendant.Transparency < 1 and (descendant:HasTag("M1HitRegistry") or descendant.Name:find("Target")) then
					if not y or descendant.Position.Y > y then
						y = descendant.Position.Y
						v8 = descendant
					end
				end
			end
			local boundingBox, v9 = bonusMomentLocations:GetBoundingBox()
			if FireHiddenCannon(v8 and v8.Position or boundingBox.Position + Vector3.new(0, v9.Y / 4, 0)) then
				return "Shell the fortress building with the cannon"
			end
		end)
		local SkyArea2 = CreateBossQuest("SkyArea2", "The Tyrant Awakens", "Upper Skylands", { "Wysper", "Sky Warlord", "Tyrant" }, function()
			local skyArea2 = workspace.Map:FindFirstChild("SkyArea2")
			local v9 = HitHiddenTriggers
			local tbl10 = {}
			local tyrantClouds = skyArea2 and skyArea2:FindFirstChild("TyrantClouds")
			skyArea2 = skyArea2 and skyArea2:FindFirstChild("BonusMoment_Locations")
			tbl10[1] = tyrantClouds
			tbl10[2] = skyArea2
			if v9(tbl10) then
				return "Break the dark clouds"
			end
		end)
		local SkyArea22 = CreateBossQuest("SkyArea2", "Echoes Through the Clouds", "Upper Skylands", { "Thunder God", "Lightning God" }, function()
			local v9 = GetHiddenState("Echoes Through the Clouds", function(arg, arg2, arg3, arg4, arg5, arg6, arg7)
				if arg2 == "Listen" and type(arg3) == "table" and type(arg4) == "number" and type(arg5) == "number" then
					arg.round = { notes = arg3, start = arg4, beat = arg5, good = tonumber(arg7) or 0.7 }
					arg.listen = tick()
				elseif arg2 == "Finale" or arg2 == "Witness" or arg2 == "SetActive" then
					arg.round = nil
				end
			end)
			local goldenBell = workspace.Map:FindFirstChild("SkyArea2") and workspace.Map.SkyArea2:FindFirstChild("Golden Bell")
			if goldenBell then
				goldenBell = goldenBell:FindFirstChild("Bell", true) or goldenBell:FindFirstChildWhichIsA("BasePart", true)
			end
			if not goldenBell then
				return
			end
			if not HiddenSettle(goldenBell.Position + Vector3.new(0, 2, 7), 10) then
				return "Go to the Golden Bell"
			end
			local round = v9.round
			local flag
			if round then
				local n = round.start + #round.notes * round.beat
				flag = workspace:GetServerTimeNow() < n
			else
				flag = round
			end
			if flag then
				v9.round = nil
				PlayHiddenBellTune(round, goldenBell)
				return "Play the bell tune (" .. #round.notes .. " notes)"
			end
			local flag2 = tick() < (HiddenEvent.bellQuiet or 0)
			if not flag2 then
				flag2 = tick() - (v9.listen or 0) < 12
			end
			if flag2 then
				return "Listen to the bell"
			end
			EquipHiddenWeapon("Melee")
			HiddenModules.RegisterAttack:FireServer(0.3)
			HiddenModules.RegisterHit:FireServer(goldenBell)
			task.wait(1)
			return "Ring the Golden Bell"
		end)
		local v9 = CreateBossQuest("Underwater City", "Pearl of the Deep", "Underwater City", { "Fishman Lord" }, function(arg)
			if not HiddenEvent.clamListener then
				HiddenEvent.clamListener = ListenHiddenMoment("Pearl of the Deep", function(arg2, arg3)
					if arg2 == "ClamRespawned" and HiddenEvent.openedClams then
						HiddenEvent.openedClams[arg3] = nil
					elseif arg2 == "SetActive" or arg2 == "Loaded" then
						HiddenEvent.openedClams = {}
					end
				end)
			end
			HiddenEvent.openedClams = HiddenEvent.openedClams or {}
			if os.date("!*t").min >= 45 then
				return "Saving the clams for the XX:00 Fishman Lord window", true
			end
			local position = localPlayer.Character:GetPivot().Position
			for _, child in ipairs(workspace.Enemies:GetChildren()) do
				if IsHiddenTarget(child) and string.find(child.Name, "Mimic") and (child:GetPivot().Position - position).Magnitude < 300 then
					KillHiddenEnemy(child)
					return "Defeat the mimic clam"
				end
			end
			local v9 = nil
			local v10 = nil
			for _, v11 in ipairs(game:GetService("CollectionService"):GetTagged("PearlClam")) do
				local isBasePart = v11:IsA("BasePart") and v11 or v11:FindFirstChildWhichIsA("BasePart", true)
				if isBasePart and v11:IsDescendantOf(workspace) and not HiddenEvent.openedClams[v11] then
					local v12 = localPlayer:DistanceFromCharacter(isBasePart.Position)
					if not v9 or v12 < v9 then
						v9 = v12
						v10 = v11
					end
				end
			end
			if not v10 then
				local v11 = FindHiddenBoss({ "Fishman Lord" }, position)
				if v11 then
					KillHiddenEnemy(v11)
					return "Defeat Fishman Lord while the clams refill"
				end
				return "Waiting for the clams to reappear", true
			end
			if HiddenSettle((v10:IsA("BasePart") and v10 or v10:FindFirstChildWhichIsA("BasePart", true)).CFrame * Vector3.new(0, 0, -3.5) + Vector3.new(0, 2, 0), 9) then
				local response = arg:InvokeServer("OpenClam", v10)
				HiddenEvent.openedClams[v10] = tick()
				HiddenEvent.arrived = nil
				if response == "Black" then
					task.wait(1.5)
					for i_ = 1, 5 do
						if arg:InvokeServer("ClaimPearl") == true then
							HiddenEvent.awakened["Pearl of the Deep"] = tick()
							HiddenNotify("Found the black pearl, the Fishman Lord awakens", nil, "found")
							break
						else
							task.wait(1)
						end
					end
				end
			end
			return "Search the clams for the black pearl"
		end)
		local v10 = CreateBossQuest("Pirate Village", "Chef's Kiss", "Pirate Village", { "Chef" }, RunChefsKiss, RunChefsKiss)
		local Prison = CreateBossQuest("Prison", "Lever Jailbreak", "Prison", { "Warden" }, function(arg)
			local bonusMomentLocations = workspace.Map.Prison:FindFirstChild("BonusMoment_Locations", true)
			bonusMomentLocations = bonusMomentLocations and bonusMomentLocations:FindFirstChild("Levers")
			if not bonusMomentLocations then
				return
			end
			local tbl10 = {}
			for _, child in ipairs(bonusMomentLocations:GetChildren()) do
				local lever = child:FindFirstChild("Lever")
				if lever then
					table.insert(tbl10, lever)
				end
			end
			table.sort(tbl10, function(arg2, arg3)
				if math.abs(arg2.Position.X - arg3.Position.X) <= 0.001 then
					return arg2.Position.Z < arg3.Position.Z
				end
				return arg2.Position.X < arg3.Position.X
			end)
			local leverPuzzle = HiddenEvent.leverPuzzle or { known = {}, pulled = 0, wrong = {} }
			HiddenEvent.leverPuzzle = leverPuzzle
			local v11
			if leverPuzzle.pulled < #leverPuzzle.known then
				v11 = leverPuzzle.known[leverPuzzle.pulled + 1]
			else
				local tbl11 = { 2, 3, 4, 1 }
				for i_ = 1, #tbl10 do
					if not table.find(tbl11, i_) then
						table.insert(tbl11, i_)
					end
				end
				v11 = tbl11[#leverPuzzle.known + 1]
				local flag = v11 and v11 <= #tbl10 and not table.find(leverPuzzle.known, v11) and not leverPuzzle.wrong[#leverPuzzle.known + 1 .. ":" .. v11]
				local v12 = nil
				if not flag then
					v11 = v12
				end
				do local __brk14 = false for _, v13 in ipairs(tbl11) do repeat
					if not v11 then
						if v13 <= #tbl10 and not table.find(leverPuzzle.known, v13) and not leverPuzzle.wrong[#leverPuzzle.known + 1 .. ":" .. v13] then
							v11 = v13
						end
						break
					end
					__brk14 = true break
				 until true if __brk14 then break end end end
			end
			if not v11 then
				HiddenEvent.leverPuzzle = nil
				return
			end
			local vector = Vector3.zero
			for _, v12 in ipairs(tbl10) do
				vector = vector + (v12.Position / #tbl10)
			end
			HiddenEvent.stallGrace = tick() + 5
			if HiddenSettle(vector + Vector3.new(0, 3, 8), 12) then
				local response = arg:InvokeServer("Pull", v11)
				local result = type(response) == "table" and response.Result or response
				if result == "Accepted" then
					if leverPuzzle.pulled == #leverPuzzle.known then
						table.insert(leverPuzzle.known, v11)
					end
					leverPuzzle.pulled = leverPuzzle.pulled + 1
				elseif result == "Solved" then
					HiddenEvent.leverPuzzle = nil
				elseif result == "Reset" then
					if leverPuzzle.pulled == #leverPuzzle.known then
						leverPuzzle.wrong[#leverPuzzle.known + 1 .. ":" .. v11] = true
					end
					leverPuzzle.pulled = 0
				end
				task.wait(0.4)
			end
			return "Solve the lever puzzle (" .. #leverPuzzle.known .. "/" .. #tbl10 .. ")"
		end)
		tbl9[1] = Jungle
		tbl9[2] = v6
		tbl9[3] = v7
		tbl9[4] = Fountain
		tbl9[5] = v8
		tbl9[6] = SkyArea2
		tbl9[7] = SkyArea22
		tbl9[8] = v9
		tbl9[9] = v10
		tbl9[10] = Prison
		tbl9[11] = {
			Island = "Prison",
			Name = "Escape from Alcatraz",
			Run = function(arg)
				local prisoners = arg.MiscData and arg.MiscData.Prisoners
				prisoners = type(prisoners) == "table" and prisoners or {}
				local prisonerKey = HiddenEvent.prisonerKey
				local v11 = prisonerKey and prisoners[prisonerKey]
				if not v11 or typeof(v11.Model) ~= "Instance" or not v11.Model.Parent then
					local v12 = nil
					prisonerKey = nil
					v11 = nil
					for k, prisoner in pairs(prisoners) do
						local model = prisoner.Model
						if typeof(model) == "Instance" and model.Parent then
							local v13 = localPlayer:DistanceFromCharacter(model:GetPivot().Position)
							if not v12 or v13 < v12 then
								v12 = v13
								prisonerKey = k
								v11 = prisoner
							end
						end
					end
					HiddenEvent.prisonerKey = prisonerKey
				end
				if not v11 then
					return "Waiting for prisoners to escape", true
				end
				local model = v11.Model
				local flag = HiddenEvent.provoked == model
				if flag then
					flag = tick() - (HiddenEvent.provokedAt or 0) > 25
				end
				if flag then
					HiddenEvent.provoked = nil
				end
				if HiddenEvent.provoked ~= model then
					local n = model:GetPivot() * CFrame.new(0, 1.5, 6)
					if localPlayer:DistanceFromCharacter(model:GetPivot().Position) > 12 then
						HiddenMove(n)
					else
						HiddenHold(n)
						HiddenEvent.provokeTry = HiddenEvent.provokeTry or {}
						if tick() - (HiddenEvent.provokeTry[prisonerKey] or 0) > 1.5 then
							HiddenEvent.provokeTry[prisonerKey] = tick()
							arg:InvokeServer("Provoke", prisonerKey)
							local v12 = HiddenEvent
							local v13 = HiddenEvent
							local now = tick()
							v12.provoked = model
							v13.provokedAt = now
						end
					end
					return "Confront the escaping prisoner (" .. tostring(prisonerKey) .. ")"
				end
				HiddenEvent.stallGrace = tick() + 5
				local humanoidRootPart = model:FindFirstChild("HumanoidRootPart") or model.PrimaryPart
				if humanoidRootPart then
					HitHiddenPart(humanoidRootPart)
					if model:FindFirstChildOfClass("Humanoid") then
						SizePart(model)
						pcall(BringMob, model)
						UsedualFlock()
						local cFrame = humanoidRootPart.CFrame
						getgenv().AimPos = cFrame
						HiddenMove(GetHiddenFarmCFrame(model))
						getgenv().ClickM1(model, true)
					end
				end
				return "Catch the prisoner (" .. tostring(prisonerKey) .. ")"
			end,
		}
		tbl9[12] = {
			Island = "Prison",
			Name = "Don Megalo",
			Run = function(arg)
				local v11 = GetHiddenState("Don Megalo", function(arg2, arg3, stage)
					if arg3 == "Stage" then
						arg2.stage = stage
					elseif arg3 == "GateUnlocked" then
						arg2.gateOpen = true
					end
				end)
				if tick() - (v11.initialized or 0) > 30 then
					v11.initialized = tick()
					arg:FireServer("Init")
					task.wait(1)
				end
				local v12 = FindHiddenEnemyMatch({ "Megalo Guard", "Bouncer" }, Vector3.new(5277, 5, 743), 900)
				if v12 then
					KillHiddenEnemy(v12)
					return "Defeat " .. v12.Name
				end
				local SharkCape = GetPrisonLocation("SharkCape")
				if SharkCape and v11.gateOpen then
					if HiddenSettle(SharkCape + Vector3.new(0, 1.5, 3), 8) then
						arg:FireServer("BouncerReady")
						local v13 = FindHiddenPromptNear({ workspace.Map.Prison, workspace._WorldOrigin }, SharkCape, 25)
						if v13 then
							HoldHiddenPrompt(v13)
						end
						if arg:InvokeServer("TakeCape") == true then
							arg:InvokeServer("ClaimCape")
							HiddenEvent.checked = 0
						end
						task.wait(1)
					end
					return "Hold to steal Don Megalo's coat"
				end
				local MegaloGate = GetPrisonLocation("MegaloGate")
				if MegaloGate and not v11.gateOpen then
					local Key = GetPrisonLocation("Key")
					if Key and not v11.hasKey then
						if HiddenSettle(Key + Vector3.new(0, 3, 3), 8) then
							v11.hasKey = arg:InvokeServer("TakeKey") == true
							task.wait(1)
						end
						return "Find the cell key"
					end
					if HiddenSettle(MegaloGate + Vector3.new(0, 3, 4), 8) then
						v11.gateOpen = arg:InvokeServer("Unlock") == true
						task.wait(1)
					end
					return "Unlock the tower gate"
				end
				return "Waiting for Don Megalo's tower", true
			end,
		}
		tbl9[13] = {
			Island = "Magma Village",
			Name = "Magma Ore Extraction",
			RetryDelay = 600,
			NoMoment = function()
				return RunMagmaOreCave()
			end,
			Run = function(arg)
				local v11 = RunMagmaOreCave()
				if v11 then
					return v11
				end
				local magmaOreExtraction = HiddenEvent.announced and HiddenEvent.announced["Magma Ore Extraction"]
				local flag = not arg.Active
				if flag then
					flag = not (magmaOreExtraction and tick() - magmaOreExtraction < 900)
				end
				if flag then
					return "Waiting for the drilling at Magma Village", true
				end
				local backArea = workspace.Map.Magma:FindFirstChild("BackArea")
				backArea = backArea and backArea:FindFirstChild("Elevator")
				backArea = backArea and backArea:FindFirstChild("Part")
				if not backArea then
					return "Waiting for the drilling at Magma Village", true
				end
				local humanoidRootPart = localPlayer.Character.HumanoidRootPart
				if HiddenGoTo(backArea.Position + Vector3.new(0, 4, 0), 6) then
					HiddenHold(CFrame.new(backArea.Position + Vector3.new(0, 4, 0)))
					pcall(firetouchinterest, humanoidRootPart, backArea, 0)
					task.wait(0.2)
					pcall(firetouchinterest, humanoidRootPart, backArea, 1)
					task.wait(3)
				end
				return "Take the mine elevator"
			end,
		}
		tbl9[14] = {
			Island = "Frozen Village",
			Name = "Snowman",
			Run = function(arg)
				return BuildHiddenSnowman(arg)
			end,
		}
		tbl9[15] = {
			Island = "Marine Fortress",
			Name = "Battle Plans",
			RetryDelay = 300,
			Run = function(arg)
				ListenHiddenRaidChat()
				local v11 = GetHiddenState("Battle Plans", function(arg2, arg3)
					if arg3 == "RaidStart" then
						arg2.raid = tick()
						arg2.failed = nil
					elseif arg3 == "Failed" then
						arg2.raid = nil
						arg2.failed = tick()
					end
				end)
				local position = workspace.Map.MarineBase:GetPivot().Position
				local bonusMomentLocations = workspace.Map.MarineBase:FindFirstChild("BonusMoment_Locations")
				bonusMomentLocations = bonusMomentLocations and bonusMomentLocations:FindFirstChild("PirateShip_Spawn")
				bonusMomentLocations = bonusMomentLocations and bonusMomentLocations.Position or position
				local v12 = ListHiddenRaidShips(bonusMomentLocations)
				local battlePlans = (HiddenEvent.announced or {})["Battle Plans"]
				local raidWarn = HiddenEvent.raidWarn
				if raidWarn then
					local raidWarn2 = HiddenEvent.raidWarn
					raidWarn = tick() - raidWarn2 < 900
				end
				raidWarn = raidWarn or battlePlans and tick() - battlePlans < 900
				local raid = v11.raid
				if raid then
					local raid2 = v11.raid
					raid = tick() - raid2 < 900
				end
				if not arg.Active and not raid and not raidWarn and #v12 == 0 then
					LeaveHiddenCannon()
					return "Waiting for pirates to raid the Marine Fortress", true
				end
				HiddenEvent.stallGrace = tick() + 60
				local v13 = v12[1]
				if v13 and v13.model.Parent then
					local model = v13.model
					if not AimHiddenCannon(v13.pos) then
						return "Boarding the fortress cannon"
					end
					if ShootHiddenCannon(v13.pos) then
						return "Shelling " .. model.Name .. " (" .. #v12 .. " ships left)"
					end
					return "Aiming the cannon at " .. model.Name
				end
				if AimHiddenCannon(bonusMomentLocations + Vector3.new(0, 20, 0)) then
					return "Manning the cannon, waiting for the pirate fleet"
				end
				return "Go to the fortress cannon"
			end,
		}
		tbl9[16] = {
			Island = "Colosseum",
			Name = "Crowd Favorite",
			RetryDelay = 600,
			Run = function()
				local v11 = GetHiddenState("Crowd Favorite", function(arg, arg2, target, fill)
					if arg2 == "ShowTarget" then
						arg.target = target
					elseif arg2 == "Hit" then
						arg.fill = fill
					elseif arg2 == "SetActive" then
						arg.active = target == true
					end
				end)
				local target = v11.target or workspace:FindFirstChild("Ring")
				local v12 = ipairs
				local descendants = target and target.Parent and target:GetDescendants() or {}
				local v13 = nil
				for _, descendant in pairs(v12(descendants)) do
					if descendant:IsA("BasePart") and descendant:HasTag("M1HitRegistry") then
						v13 = descendant
						break
					else
						v13 = nil
					end
				end
				if not v13 then
					return "Waiting for a Colosseum target", true
				end
				HitHiddenPart(v13)
				if v11.active then
					return "Crowd show: " .. math.floor((tonumber(v11.fill) or 0) * 100) .. "%"
				end
				return "Hit the ring to start the show"
			end,
		}
		tbl9[17] = {
			Island = "SkyArea2",
			Name = "Temple Intel",
			Run = function(arg)
				return RunHiddenTempleIntel(arg)
			end,
		}
		tbl9[18] = {
			Island = "Pirate Village",
			Name = "Tavern Brawl",
			RetryDelay = 600,
			Run = function(arg)
				local v11 = GetHiddenState("Tavern Brawl", function(arg2, arg3, arg4)
					if arg3 == "SetAvailable" then
						arg2.available = arg4 == true
					elseif arg3 == "BreachStart" then
						arg2.stage = "breach"
					elseif arg3 == "DoorsBurst" then
						arg2.stage = "inside"
					elseif arg3 == "FightStart" then
						arg2.stage = "fight"
					elseif arg3 == "GangUpStart" then
						arg2.stage = "gang"
					elseif arg3 == "BrawlersDefeated" then
						arg2.stage = "defeated"
					elseif arg3 == "ResetProgress" then
						arg2.stage = nil
						arg2.sent = {}
					end
				end)
				local tavernNEW = workspace.Map.Pirate:FindFirstChild("TavernNEW", true)
				tavernNEW = tavernNEW and tavernNEW:FindFirstChild("TavernDoor", true)
				local position = tavernNEW and tavernNEW:GetPivot().Position or Vector3.new(-1121, 14, 4121)
				if v11.stage == "defeated" then
					local tavernOwner = workspace.Terrain:FindFirstChild("Tavern Owner")
					if HiddenSettle(tavernOwner and (tavernOwner:GetPivot() * CFrame.new(0, 0, -4)).Position or position, 6) then
						arg:FireServer("ClaimReward")
						arg:FireServer("ExitTavern")
						HiddenEvent.checked = 0
						task.wait(1.5)
					end
					return "Take the brew from the Bartender"
				end
				v11.sent = v11.sent or {}
				if v11.stage and not v11.sent[v11.stage] then
					v11.sent[v11.stage] = true
					if v11.stage == "gang" then
						arg:FireServer("BeginGangUp")
					elseif v11.stage == "fight" or v11.stage == "inside" then
						arg:FireServer("BeginFight")
					elseif v11.stage == "breach" then
						arg:FireServer("TakeBreachSpot")
						task.wait(0.6)
						arg:FireServer("DoorsKicked")
					end
					task.wait(1)
					return "Start the tavern brawl (" .. v11.stage .. ")"
				end
				for _, child in ipairs(workspace.Enemies:GetChildren()) do
					if IsHiddenTarget(child) and (child:GetPivot().Position - position).Magnitude < 120 and string.find(child.Name, "Tavern") then
						KillHiddenEnemy(child)
						return "Beat up the tavern punks"
					end
				end
				if v11.stage == "gang" or v11.stage == "fight" or v11.stage == "inside" or v11.stage == "breach" then
					if tick() - (v11.resent or 0) > 15 then
						v11.resent = tick()
						v11.sent[v11.stage] = nil
					end
					return "Waiting for the brawlers"
				end
				if not v11.available and not arg.Active then
					return "Waiting for the tavern brawl (strange winds)", true
				end
				if HiddenSettle(position + Vector3.new(0, 3, 6), 10) then
					arg:FireServer("Breach")
					task.wait(2)
				end
				return "Breach the shaking tavern door"
			end,
		}
		tbl9[19] = {
			Island = "Fountain",
			Name = "Sewer Gangs",
			RetryDelay = 600,
			Precheck = function()
				local clockTime = game:GetService("Lighting").ClockTime
				if clockTime >= 18 or clockTime < 6 then
					return true
				end
				return false, "waiting for night time"
			end,
			Run = function(arg)
				local v11 = GetHiddenState("Sewer Gangs", function(arg2, arg3, arg4)
					if arg3 == "TreasureReady" and typeof(arg4) == "CFrame" then
						arg2.chest = arg4.Position
					end
				end)
				if v11.chest then
					if HiddenSettle(v11.chest + Vector3.new(0, 3, 0), 5) then
						if arg:InvokeServer("ClaimTreasure") == true then
							v11.chest = nil
							HiddenEvent.checked = 0
						end
						task.wait(1)
					end
					return "Claim the gang's treasure"
				end
				local sewerSystem = workspace.Map:FindFirstChild("SewerSystem")
				if sewerSystem and (localPlayer:GetAttribute("CurrentLocation") == "Sewers" or localPlayer.Character:GetPivot().Position.Y < -300) then
					local position = localPlayer.Character:GetPivot().Position
					for _, child in ipairs(workspace.Enemies:GetChildren()) do
						if IsHiddenTarget(child) and (child:GetPivot().Position - position).Magnitude < 700 then
							KillHiddenEnemy(child)
							return "Fight Megalo's sewer gang"
						end
					end
					if HitHiddenTriggers({ sewerSystem:FindFirstChild("BreakableWalls", true) }) then
						return "Break through the sewer walls"
					end
					local sewerEnemyRooms = sewerSystem:FindFirstChild("SewerEnemyRooms", true)
					HiddenEvent.sewerRoom = (HiddenEvent.sewerRoom or 0) % math.max(#(sewerEnemyRooms and sewerEnemyRooms:GetChildren() or {}), 1) + 1
					local v12
					if sewerEnemyRooms then
						local sewerRoom = HiddenEvent.sewerRoom
						v12 = sewerEnemyRooms:GetChildren()[sewerRoom]
					else
						v12 = sewerEnemyRooms
					end
					if v12 then
						HiddenGoTo(v12:GetPivot().Position + Vector3.new(0, 5, 0), 20)
						task.wait(2)
					end
					return "Search the sewers"
				end
				local cranes = workspace.Map.Fountain:FindFirstChild("Cranes")
				local sewerEntrancePrompt = cranes and cranes:FindFirstChild("SewerEntrancePrompt", true)
				cranes = cranes and cranes:FindFirstChild("CraneBonus")
				local sewerEntrance = workspace.Map.Fountain:FindFirstChild("SewerEntrance")
				if cranes and sewerEntrance and cranes:GetAttribute("SewerEntranceLifted") then
					HiddenMove(CFrame.new(sewerEntrance.Position + Vector3.new(0, 1, 0)))
					local humanoidRootPart = localPlayer.Character.HumanoidRootPart
					pcall(function()
						firetouchinterest(humanoidRootPart, sewerEntrance, 0)
						firetouchinterest(humanoidRootPart, sewerEntrance, 1)
					end)
					task.wait(8)
					return "Drop into the sewer entrance"
				end
				if sewerEntrancePrompt and sewerEntrancePrompt.Enabled then
					if HiddenSettle(sewerEntrancePrompt.Parent.WorldPosition + Vector3.new(0, 3, 0), 6) then
						HoldHiddenPrompt(sewerEntrancePrompt)
						local now = tick()
						do local __brk15 = false while true do repeat
							task.wait(0.3)
							if not (cranes and cranes:GetAttribute("SewerEntranceLifted") or tick() - now > 5) then
								break
							end
							__brk15 = true break
						 until true if __brk15 then break end end end
						task.wait(2.6)
					end
					return "Lift the crane over the sewer"
				end
				return "The sewers only open at night", true
			end,
		}
		tbl9[20] = {
			Island = "Jungle",
			Name = "The Thieving Monkey",
			RetryDelay = 600,
			Run = function(arg)
				local v11 = GetHiddenState("The Thieving Monkey", function(arg2, arg3, footprints, arg4)
					if arg3 == "Footprints" then
						footprints = type(footprints) == "table" and footprints or nil
						arg2.footprints = footprints
					elseif arg3 == "HatState" then
						arg2.ownsHat = footprints == true
						if arg2.ownsHat then
							arg2.pickup = nil
						end
					elseif arg3 == "HatDropped" then
						local position = typeof(footprints) == "CFrame" and footprints.Position
						local flag
						if position then
							flag = position
						else
							flag = typeof(footprints) == "Vector3" and footprints
						end
						arg2.pickup = flag or typeof(arg4) == "CFrame" and arg4.Position or typeof(arg4) == "Vector3" and arg4 or nil
						arg2.dropped = tick()
					elseif arg3 == "ClearHatPickup" then
						arg2.pickup = nil
					elseif arg3 == "MonkeyFalling" then
						arg2.monkey = typeof(footprints) == "Instance" and footprints or arg2.monkey
						arg2.landed = tick()
					elseif arg3 == "MonkeyLanded" then
						arg2.landed = tick()
					elseif arg3 == "MonkeyRetreat" or arg3 == "MonkeyDefeated" then
						arg2.landed = nil
					end
				end)
				local flag = not v11.landed and not v11.pickup
				if flag then
					flag = tick() - (v11.initialized or 0) > 30
				end
				if flag then
					v11.initialized = tick()
					arg:FireServer("Initialize")
					task.wait(1)
				end
				if v11.ownsHat or localPlayer.Backpack:FindFirstChild("Adventurer's Hat") or localPlayer.Character:FindFirstChild("Adventurer's Hat") then
					v11.pickup = nil
					if HiddenSettle((GetNpcPosition("Adventurer") or Vector3.new(-1680, 48, 175)) + Vector3.new(0, 1.5, 4), 8) then
						arg:FireServer("ReturnHat")
						task.wait(1)
						if not arg.Completed then
							pcall(TalkHiddenNpc, "Adventurer", { "Return the hat", "You're welcome." })
						end
						HiddenEvent.checked = 0
						task.wait(1.5)
					end
					return "Return the hat to the Adventurer"
				end
				local adventurerSHat = workspace._WorldOrigin:FindFirstChild("Adventurer's Hat")
				local handle = adventurerSHat and adventurerSHat:FindFirstChild("Handle")
				if handle then
					v11.pickup = v11.pickup or handle.Position
				end
				if v11.pickup then
					local position = handle and handle.Position or v11.pickup
					if HiddenGoTo(position + Vector3.new(0, 2, 0), 8) then
						HiddenHold(CFrame.new(position + Vector3.new(0, 2, 0)))
						handle = handle and handle:FindFirstChildOfClass("ProximityPrompt")
						if handle and handle.Enabled then
							pcall(fireproximityprompt, handle)
						else
							arg:FireServer("ClaimHat")
						end
						task.wait(1)
					end
					local flag2 = not adventurerSHat
					if flag2 then
						flag2 = tick() - (v11.dropped or 0) > 20
					end
					if flag2 then
						v11.pickup = nil
					end
					return "Pick up the Adventurer's Hat"
				end
				local v12 = nil
				for _, child in ipairs(workspace.Enemies:GetChildren()) do
					local flag2 = child.Name == "Monkey"
					if flag2 then
						local name_ = localPlayer.Name
						flag2 = child:GetAttribute("LocalEnemy") == name_
					end
					if flag2 then
						v12 = child
						break
					else
						v12 = nil
					end
				end
				local humanoidRootPart = v12 and v12:FindFirstChild("HumanoidRootPart")
				if humanoidRootPart and v11.landed then
					HiddenEvent.stallGrace = tick() + 5
					if HiddenGoTo(humanoidRootPart.Position + Vector3.new(0, 2, 4), 12) then
						HiddenHold(humanoidRootPart.CFrame * CFrame.new(0, 2, 4))
						EquipHiddenWeapon("Melee")
						if os.clock() - (HiddenEvent.lastHit or 0) >= 0.4 then
							HiddenEvent.lastHit = os.clock()
							HiddenModules.RegisterAttack:FireServer(0.3)
							HiddenModules.RegisterHit:FireServer(humanoidRootPart, { { v12, humanoidRootPart } })
						end
					end
					return "Catch the thieving monkey"
				end
				if not v11.footprints then
					return "Waiting for the monkey to steal the hat", true
				end
				local vector = Vector3.zero
				local n = 0
				for _, footprint in pairs(v11.footprints) do
					if typeof(footprint) == "CFrame" then
						vector = vector + (footprint.Position)
						n = n + (1)
					end
				end
				local position = n > 0 and vector / n or localPlayer.Character:GetPivot().Position
				local v13 = nil
				local v14 = nil
				for _, v15 in ipairs(game:GetService("CollectionService"):GetTagged("ValidMonkeyTree")) do
					local magnitude = (v15:GetPivot().Position - position).Magnitude
					if not v13 or magnitude < v13 then
						v13 = magnitude
						v14 = v15
					end
				end
				local v15 = ipairs
				local descendants = v14 and v14:GetDescendants() or {}
				local v16 = nil
				for _, descendant in pairs(v15(descendants)) do
					if descendant.Name == "Leaves" and descendant:IsA("BasePart") and descendant:HasTag("M1HitRegistry") then
						if not v16 or (descendant.Position - position).Magnitude < (v16.Position - position).Magnitude then
							v16 = descendant
						end
					end
				end
				if v16 then
					if HiddenGoTo(v16.Position + Vector3.new(0, 0, 6), 10) then
						HiddenHold(CFrame.new(v16.Position + Vector3.new(0, 0, 6)))
						HitHiddenPart(v16)
					end
					return "Follow the footprints and shake the tree"
				end
				if v14 and HitHiddenTriggers({ v14 }) then
					return "Follow the footprints and shake the tree"
				end
				return "Follow the monkey footprints", true
			end,
		}
		tbl9[21] = {
			Island = "Underwater City",
			Name = "Fishman Karate",
			Run = function(arg)
				if arg:InvokeServer("Initialize") == true then
					arg:InvokeServer("Complete")
					HiddenEvent.checked = 0
					task.wait(2)
					return "Bend the light for the Water Kung Fu Teacher"
				end
				return "Waiting for the sealed door", true
			end,
		}
		tbl9[22] = {
			Island = "Underwater City",
			Name = "Beyond the Bubble",
			Run = function(arg)
				local v11 = FindHiddenEnemy({ "Evil Wraith" }, Vector3.new(61696, 532, -1420), 400)
				if v11 then
					KillHiddenEnemy(v11)
					return "Clear the evil from the cavern"
				end
				local v12 = game:GetService("CollectionService"):GetTagged("CursedChest")[1]
				if v12 then
					local isBasePart = v12:IsA("BasePart") and v12 or v12:FindFirstChildWhichIsA("BasePart", true)
					if isBasePart and HiddenSettle(isBasePart.Position + Vector3.new(0, 3, 0), 9) then
						arg:InvokeServer("OpenChest")
						HiddenEvent.checked = 0
						task.wait(2)
					end
					return "Open the cursed chest"
				end
				HiddenGoTo(Vector3.new(61696, 532, -1420), 30)
				return "Ride the bubble to the cavern", localPlayer:DistanceFromCharacter(Vector3.new(61696, 532, -1420)) < 40
			end,
		}
		tbl9[23] = {
			Island = "Magma Village",
			Name = "Evil Slimes",
			Run = function()
				local bonusMomentLocations = workspace.Map.Magma:FindFirstChild("BonusMoment_Locations")
				bonusMomentLocations = bonusMomentLocations and bonusMomentLocations:FindFirstChild("SlimeGeyser")
				if not bonusMomentLocations then
					return "Waiting for the slime geyser", true
				end
				local position = bonusMomentLocations:GetPivot().Position
				local v11 = nil
				for _, child in ipairs(workspace.Enemies:GetChildren()) do
					if string.find(child.Name, "Slime") and IsHiddenTarget(child) and (child:GetPivot().Position - position).Magnitude < 400 then
						v11 = child
						break
					else
						v11 = nil
					end
				end
				if v11 then
					KillHiddenEnemy(v11)
					return "Defeat the Evil Slimes"
				end
				local tbl10 = {}
				for _, descendant in ipairs(bonusMomentLocations:GetDescendants()) do
					if descendant:IsA("BasePart") and descendant:HasTag("M1HitRegistry") then
						table.insert(tbl10, descendant)
					end
				end
				if #tbl10 == 0 then
					return "Waiting for the slime geyser", true
				end
				table.sort(tbl10, function(arg, arg2)
					return localPlayer:DistanceFromCharacter(arg.Position) < localPlayer:DistanceFromCharacter(arg2.Position)
				end)
				HitHiddenPart(tbl10[1])
				return "Smash the strange geyser"
			end,
		}
		tbl9[24] = {
			Island = "Sky",
			Name = "Unexpected Guest",
			RetryDelay = 600,
			Run = function(arg)
				local v11 = GetHiddenState("Unexpected Guest", function(arg2, arg3)
					if arg3 == "Cleared" then
						arg2.cleared = true
					elseif arg3 == "VaultGuards" or arg3 == "ArchOpen" then
						arg2.guards = true
					elseif arg3 == "AmbushCleared" then
						arg2.ambushCleared = true
					elseif arg3 == "VaultOpened" then
						arg2.vaultOpened = true
					elseif arg3 == "DoorSealed" or arg3 == "Occupants" then
						arg2.cleared = nil
						arg2.guards = nil
						arg2.ambushCleared = nil
						arg2.vaultOpened = nil
					end
				end)
				local skyCastle = workspace.Map.Sky:FindFirstChild("SkyCastle")
				if not skyCastle or not arg.Active then
					return "Waiting for strangers at the castle", true
				end
				local skyInterior = skyCastle:FindFirstChild("SkyInterior")
				local vault = skyInterior and skyInterior:FindFirstChild("Vault")
				if v11.vaultOpened then
					local angelicVaultChest = workspace:FindFirstChild("AngelicVaultChest")
					angelicVaultChest = angelicVaultChest and angelicVaultChest:GetPivot().Position or vault and vault:GetPivot().Position
					if angelicVaultChest and HiddenSettle(angelicVaultChest + Vector3.new(0, 3, 5), 10) then
						arg:InvokeServer("TakeChest")
						HiddenEvent.checked = 0
						task.wait(1.5)
					end
					return "Take the vault treasure"
				end
				local position = skyCastle:GetPivot().Position
				for _, child in ipairs(workspace.Enemies:GetChildren()) do
					if IsHiddenTarget(child) and (child:GetPivot().Position - position).Magnitude < 350 then
						KillHiddenEnemy(child)
						return "Clear out the castle intruders"
					end
				end
				if v11.code and v11.ambushCleared and vault then
					if HiddenSettle(vault:GetPivot().Position + Vector3.new(0, 3, 6), 12) then
						arg:InvokeServer("VaultCodes")
						arg:InvokeServer("TryCode", v11.code)
						task.wait(1.5)
					end
					return "Open the Angelic Vault (" .. v11.code .. ")"
				end
				skyInterior = skyInterior and skyInterior:FindFirstChild("Letter")
				if skyInterior and not v11.code then
					if HiddenSettle(skyInterior.Position + Vector3.new(0, 3, 3), 8) then
						local response = arg:InvokeServer("ReadLetter")
						v11.code = type(response) == "string" and response or nil
						task.wait(1)
					end
					return "Read the crumpled letter"
				end
				if v11.code and not v11.guards then
					arg:FireServer("CutsceneDone")
					arg:FireServer("GuardsOut")
					task.wait(2)
					return "Wait for the vault guards"
				end
				local secretDoor = skyCastle:FindFirstChild("SecretDoor")
				if secretDoor and v11.cleared then
					local n = 0
					local v12 = nil
					for _, descendant in ipairs(secretDoor:GetDescendants()) do
						if descendant:IsA("BasePart") and descendant.Size.X * descendant.Size.Y * descendant.Size.Z > n then
							n = descendant.Size.X * descendant.Size.Y * descendant.Size.Z
							v12 = descendant
						end
					end
					if v12 and HiddenSettle(v12.Position + Vector3.new(0, 0, 4), 10) then
						arg:FireServer("BreakDoor")
						task.wait(1.5)
					end
					return "Break the secret door"
				end
				HiddenGoTo(position + Vector3.new(0, 20, 0), 60)
				return "Search the castle", true
			end,
		}
		tbl9[25] = {
			Island = "Sky",
			Name = "The Clown's Jewels",
			RetryDelay = 600,
			Run = function(arg)
				local v11 = GetHiddenState("The Clown's Jewels", function(arg2, arg3, arg4, arg5)
					if arg3 == "CloudStruck" then
						arg2.chest = typeof(arg5) == "CFrame" and arg5.Position or nil
						arg2.provoked = nil
						arg2.ready = nil
					elseif arg3 == "Restore" then
						arg2.chest = typeof(arg4) == "CFrame" and arg4.Position or arg2.chest
					elseif arg3 == "ChestReady" then
						arg2.ready = typeof(arg4) == "CFrame" and arg4.Position or nil
					elseif arg3 == "Reset" or arg3 == "Setup" then
						arg2.chest = nil
						arg2.ready = nil
						arg2.provoked = nil
					end
				end)
				if v11.ready then
					if HiddenGoTo(v11.ready + Vector3.new(0, 3, 0), 4) then
						arg:FireServer("Collect")
						v11.ready = nil
						HiddenEvent.checked = 0
						task.wait(1)
					end
					return "Collect the Skylands treasure"
				end
				for _, v12 in ipairs(game:GetService("CollectionService"):GetTagged("ClownJewelsGuard")) do
					local name_ = localPlayer.Name
					if v12:GetAttribute("LocalEnemy") == name_ and IsHiddenTarget(v12) then
						KillHiddenEnemy(v12)
						return "Defeat the Sky Bandits"
					end
				end
				if v11.chest and localPlayer:DistanceFromCharacter(v11.chest) <= 25 then
					if workspace:FindFirstChild("ClownJewelsLockedChest") or workspace:FindFirstChild("ClownJewelsChest") then
						v11.missing = nil
					else
						v11.missing = v11.missing or tick()
						local missing = v11.missing
						if tick() - missing > 8 then
							v11.chest = nil
							v11.missing = nil
							v11.provoked = nil
						end
					end
				end
				if v11.chest then
					local flag = HiddenSettle(v11.chest + Vector3.new(0, 3, 6), 12)
					if flag then
						flag = tick() - (v11.provoked or 0) > 15
					end
					if flag then
						v11.provoked = tick()
						arg:FireServer("Provoke")
						task.wait(1)
						arg:FireServer("BeginFight")
					end
					return "Claim the chained chest"
				end
				if not arg.Active then
					return "The treasure clouds are quiet", true
				end
				local persistentParts = workspace._WorldOrigin:FindFirstChild("PersistentParts")
				local v12 = FindTaggedPartIn(persistentParts and persistentParts:FindFirstChild("ClownJewelsClouds"))
				if v12 then
					HitHiddenPart(v12)
					return "Break the treasure cloud"
				end
				return "Waiting for the treasure cloud", true
			end,
		}
		tbl9[26] = {
			Island = "Sky",
			Name = "Electric Fighting Teacher",
			Run = function()
				local v11 = GetChargedClouds()
				local electro = HiddenEvent.electro
				local flag = not electro
				local flag2
				if flag then
					flag2 = flag
				else
					local time_ = electro.time
					flag2 = tick() - time_ > 5
				end
				if flag2 then
					electro = { time = tick(), state = CommF:InvokeServer("ElectroQuestState") }
					HiddenEvent.electro = electro
				end
				local vector = GetNpcPosition("Mad Scientist") or Vector3.new(-4628.9, 12, -355.7)
				if electro.state == 4 then
					if HiddenSettle(vector + Vector3.new(0, 1.5, 4), 8) then
						if CommF:InvokeServer("DeliverLightningBolt") ~= 1 then
							CommF:InvokeServer("BuyElectro")
						end
						HiddenEvent.electro = nil
						HiddenEvent.checked = 0
						task.wait(1.5)
					end
					return "Bring the Lightning Bolt to the Mad Scientist"
				end
				if electro.state ~= 1 and electro.state ~= 2 then
					if HiddenSettle(vector + Vector3.new(0, 1.5, 4), 8) then
						CommF:InvokeServer("AcceptElectroQuest")
						HiddenEvent.electro = nil
						task.wait(1)
					end
					return "Ask the Mad Scientist about Electric"
				end
				for k, v12 in pairs(v11) do
					local M1HitRegistry = nil
					for _, v13 in ipairs(v12) do
						if v13.Parent and v13:HasTag("M1HitRegistry") then
							M1HitRegistry = v13
							break
						else
							M1HitRegistry = nil
						end
					end
					M1HitRegistry = M1HitRegistry or k.Parent and k:HasTag("M1HitRegistry") and k
					if M1HitRegistry then
						HitHiddenPart(M1HitRegistry)
						HiddenEvent.electro.time = tick() - 4
						return "Strike the charged storm cloud"
					end
					v11[k] = nil
				end
				HiddenGoTo(Vector3.new(-5025, 820, -640), 200)
				return "Look for a charged storm cloud", true
			end,
		}
		tbl9[27] = {
			Island = "Fountain",
			Name = "Fountain Pipe Repair",
			Run = function(arg)
				local fountainPipeRepairState = arg.MiscData._fountainPipeRepairState
				local fountainPipeNodes = workspace._WorldOrigin:FindFirstChild("FountainPipeNodes")
				if not fountainPipeRepairState or not fountainPipeNodes or not fountainPipeRepairState.pipes then
					return "Waiting for the fountain pipes", true
				end
				if not fountainPipeRepairState.fullyRepaired then
					for _, child in ipairs(fountainPipeNodes:GetChildren()) do
						local attribute = child:GetAttribute("FountainPipeRepairId")
						local v11 = attribute and fountainPipeRepairState.pipes[attribute]
						if v11 and v11.currentSteps ~= 0 then
							HitHiddenPart(child)
							return "Rotate " .. attribute .. " (" .. fountainPipeRepairState.repairedCount .. "/" .. fountainPipeRepairState.totalPipes .. ")"
						end
					end
					return "Waiting for the water to flow", true
				end
				local boat = fountainPipeRepairState.boat
				boat = boat and boat:FindFirstChild("FakeVehicleSeat")
				if boat and HiddenSettle(boat.Position + Vector3.new(0, 3, 0), 5) then
					arg:InvokeServer("TurnIn")
					HiddenEvent.checked = 0
					task.wait(3)
				end
				return "Launch the stuck ship"
			end,
		}
		tbl9[28] = {
			Island = "Colosseum",
			Name = "King's Apprentice",
			Run = function(arg)
				local vector = GetNpcPosition("Colosseum Emperor") or Vector3.new(-1846.5, 90, -3333.6)
				local kingSApprentice = workspace:FindFirstChild("King's Apprentice")
				if arg.Progress == 1 then
					if HiddenSettle(vector + Vector3.new(0, 1.5, 4), 8) then
						arg:FireServer("Report")
						task.wait(1.5)
						HiddenEvent.checked = 0
					end
					return "Report to the Emperor"
				end
				local v11 = kingSApprentice and FindHiddenEnemy({ "Gladiator", "Upgraded Gladiator", "Supreme Gladiator" }, kingSApprentice.StartMatchHitbox.Position, 250)
				if v11 then
					KillHiddenEnemy(v11)
					return "Defeat the gladiator waves"
				end
				if not arg.Active then
					if HiddenSettle(vector + Vector3.new(0, 1.5, 4), 8) then
						arg:FireServer("Interact")
						task.wait(1.5)
					end
					return "Accept the Emperor's challenge"
				end
				if kingSApprentice and HiddenSettle(kingSApprentice.StartMatchHitbox.Position + Vector3.new(0, 3, 0), 6) then
					if tick() - (HiddenEvent.matchStarted or 0) > 20 then
						HiddenEvent.matchStarted = tick()
						arg:FireServer("StartMatch")
					end
				end
				return "Step into the arena"
			end,
		}
		tbl9[29] = {
			Island = "Colosseum",
			Name = "Legendary Creator Statues",
			RetryDelay = 1800,
			Precheck = function()
				if not GetHiddenFruitM1() then
					local v11, v12 = EnsureHiddenFruit("Legendary Creator Statues")
					if not v11 then
						NotifyHiddenFruitM1("Legendary Creator Statues")
						return false, v12 or "needs an eaten Blox Fruit with M1 for the Fruit statue"
					end
				end
				return true
			end,
			Run = function()
				local podiumModels = workspace.Map.Colosseum:FindFirstChild("PodiumModels")
				if not podiumModels then
					return "Waiting for the statues", true
				end
				local v11 = GetHiddenState("Legendary Creator Statues", function(arg, arg2, arg3)
					if typeof(arg3) == "Instance" then
						arg3 = arg3.Name
					end
					if arg2 == "PodiumLit" then
						arg[arg3] = true
					elseif arg2 == "PodiumHit" then
						arg.seen = arg.seen or {}
						arg.seen[arg3] = (arg.seen[arg3] or 0) + 1
					elseif arg2 == "PodiumWrong" or arg2 == "Loaded" or arg2 == "Completed" then
						for _, v11 in ipairs({ "Melee", "Sword", "Fruit", "Gun" }) do
							arg[v11] = nil
						end
						arg.seen = nil
						arg.tries = nil
					end
				end)
				for _, v12 in ipairs({ "Sword", "Fruit", "Melee", "Gun" }) do
					local podiumTouchBox = podiumModels:FindFirstChild(v12)
					podiumTouchBox = podiumTouchBox and podiumTouchBox:FindFirstChild("PodiumTouchBox")
					if podiumTouchBox and not v11[v12] then
						if localPlayer:DistanceFromCharacter(podiumTouchBox.Position) > 12 then
							HiddenMove(podiumTouchBox.CFrame * CFrame.new(0, 3, 9))
						else
							if not HiddenSettle((podiumTouchBox.CFrame * CFrame.new(0, 3, 6)).Position, 10) then
								return "Go to the " .. v12 .. " statue"
							end
							if v12 == "Fruit" then
								if not GetHiddenFruitM1() then
									EnsureHiddenFruit("the Fruit statue")
								end
								if not GetHiddenFruitM1() or not EquipHiddenWeapon("Blox Fruit") then
									NotifyHiddenFruitM1("the Fruit statue")
									HiddenEvent.skipped["Legendary Creator Statues"] = tick() + 1800
									return "Need a Blox Fruit with M1 for the Fruit statue", true
								end
								UseHiddenSkillAt(podiumTouchBox)
							elseif v12 == "Gun" then
								if not ShootHiddenGunAt(podiumTouchBox) then
									return "Getting a gun for the Gun statue"
								end
							else
								if not EquipHiddenWeapon(v12) then
									return "Need a " .. v12 .. " weapon", true
								end
								if os.clock() - (HiddenEvent.lastHit or 0) >= 0.6 then
									HiddenEvent.lastHit = os.clock()
									HiddenModules.RegisterAttack:FireServer(0.3)
									HiddenModules.RegisterHit:FireServer(podiumTouchBox)
									v11.tries = v11.tries or {}
									v11.tries[v12] = (v11.tries[v12] or 0) + 1
									local flag = v11.tries[v12] >= 10
									if flag then
										flag = not (v11.seen and v11.seen[v12])
									end
									if flag then
										v11[v12] = true
									end
								end
							end
						end
						return "Power the " .. v12 .. " statue"
					end
				end
				HiddenEvent.checked = 0
				return "Waiting for the statues to answer", true
			end,
		}
		tbl9[30] = {
			Island = "Marine Fortress",
			Name = "Fortress Flagpole",
			Run = function(arg)
				local v11 = GetHiddenState("Fortress Flagpole", function(arg2, arg3, arg4, arg5, arg6, arg7)
					if arg3 == "Setup" then
						arg2.flag = typeof(arg4) == "CFrame" and arg4.Position or arg2.flag
						arg2.rope = typeof(arg5) == "CFrame" and arg5.Position or arg2.rope
						arg2.hasRope = arg7 == true
						arg2.time = tick()
					elseif arg3 == "Started" then
						arg2.rope = typeof(arg4) == "CFrame" and arg4.Position or arg2.rope
					elseif arg3 == "RopeTaken" then
						arg2.hasRope = true
					end
				end)
				local flag = not v11.time
				if not flag then
					local time_ = v11.time
					flag = tick() - time_ > 20
				end
				if flag then
					v11.time = tick()
					arg:FireServer("Init")
					task.wait(1.5)
					return "Check the flagpole"
				end
				if v11.hasRope and v11.flag then
					if HiddenSettle(v11.flag + Vector3.new(0, 3, 0), 3) then
						SetHiddenStep("Raise the flag and dodge the cannons")
						HoistHiddenFlag(arg, v11.flag + Vector3.new(0, 3, 0))
						v11.time = nil
					end
					return "Raise the flag and dodge the cannons"
				end
				if not arg.Active or not v11.rope then
					local Parlus = GetNpcPosition("Parlus")
					if Parlus and HiddenSettle(Parlus + Vector3.new(0, 1.5, 3), 8) then
						arg:FireServer("Start")
						task.wait(1.5)
					end
					return "Talk to Parlus"
				end
				if HiddenSettle(v11.rope + Vector3.new(0, 3, 0), 6) then
					arg:FireServer("TakeRope")
					task.wait(1.5)
					v11.time = nil
				end
				return "Take the hidden rope"
			end,
		}
		tbl9[31] = {
			Island = "Frozen Village",
			Name = "Breaking the Ice",
			Run = function()
				local iceberg = workspace:FindFirstChild("Iceberg")
				iceberg = iceberg and iceberg:FindFirstChild("IceRock")
				if not iceberg then
					return "Waiting for the frozen teacher", true
				end
				HitHiddenPart(iceberg)
				return "Break the ice around the Ability Teacher"
			end,
		}
		tbl9[32] = {
			Island = "Middle Town",
			Name = "Early Access",
			RetryDelay = 600,
			Run = function(arg)
				local earlyAccess = HiddenEvent.earlyAccess
				local flag = not earlyAccess
				if not flag then
					local time_ = earlyAccess.time
					flag = tick() - time_ > 8
				end
				if flag then
					earlyAccess = {
						time = tick(),
						available = arg:InvokeServer("IsAvailable") == true,
						stage = arg:InvokeServer("GetState"),
					}
					HiddenEvent.earlyAccess = earlyAccess
				end
				local n = tonumber(earlyAccess.stage) or 0
				local function fn(arg2, ...)
					if not HiddenSettle(arg2, 8) then
						return
					end
					for _, v11 in ipairs({ ... }) do
						local response, v12 = arg:InvokeServer(v11)
						if type(v12) == "number" then
							earlyAccess.stage = v12
						end
						task.wait(0.5)
					end
					earlyAccess.time = 0
				end
				local robotmegaSuperfan = workspace.NPCs:FindFirstChild("robotmega superfan")
				robotmegaSuperfan = robotmegaSuperfan and robotmegaSuperfan:GetPivot().Position + Vector3.new(0, 1.5, 3) or Vector3.new(-1044.5, 26, 1683)
				if n == 0 then
					if not earlyAccess.available then
						return "DevBros are not visiting Middle Town now", true
					end
					fn(robotmegaSuperfan, "InteractQuestGiver", "AcceptQuest")
					return "Talk to robotmega superfan"
				end
				if n == 1 then
					local earlyAccessBonusMomentAssets = workspace._WorldOrigin:FindFirstChild("EarlyAccessBonusMomentAssets")
					earlyAccessBonusMomentAssets = earlyAccessBonusMomentAssets and earlyAccessBonusMomentAssets:FindFirstChild("KeySpot")
					fn(earlyAccessBonusMomentAssets and earlyAccessBonusMomentAssets.Position + Vector3.new(0, 3, 0) or Vector3.new(-1052, 13, 1781), "CollectKey")
					return "Find the Rear Door Key"
				end
				if n == 2 then
					fn(Vector3.new(-1091.8, 14, 1806), "InteractMansionDoor")
					return "Open the rear door"
				end
				if n == 3 then
					HiddenEvent.infiltration = HiddenEvent.infiltration or tick()
					local infiltration = HiddenEvent.infiltration
					if tick() - infiltration > 9 then
						HiddenEvent.infiltration = nil
						fn(localPlayer.Character:GetPivot().Position, "FinishInfiltration")
					end
					return "Sneak into the dev room"
				end
				if n == 4 then
					fn(robotmegaSuperfan, "InteractQuestGiver", "ClaimReward")
					return "Report to robotmega superfan"
				end
				return "Waiting for Early Access", true
			end,
		}
		tbl9[33] = {
			Island = "Middle Town",
			Name = "Lookout",
			RetryDelay = 1200,
			Run = function(arg)
				local lookout = HiddenEvent.lookout
				local flag = not lookout
				if not flag then
					local time_ = lookout.time
					flag = tick() - time_ > 10
				end
				if flag then
					local response = arg:InvokeServer("GetProgress")
					lookout = { time = tick(), progress = type(response) == "table" and response or nil }
					HiddenEvent.lookout = lookout
				end
				local progress = lookout.progress
				if not progress then
					return "Waiting for Experienced Captain", true
				end
				if progress.Unlocked then
					local experiencedCaptain = workspace.NPCs:FindFirstChild("Experienced Captain")
					if experiencedCaptain and HiddenSettle(experiencedCaptain:GetPivot().Position + Vector3.new(0, 1.5, 4), 10) then
						HiddenEvent.lookout = nil
						return RunHiddenLookout(arg)
					end
					return "Go to the Experienced Captain for lookout duty"
				end
				if (progress.SecondsRemaining or 0) > 0 then
					local time_ = lookout.time
					local n = progress.SecondsRemaining - tick() - time_
					if n > 300 then
						HiddenEvent.retryOverride = HiddenEvent.retryOverride or {}
						HiddenEvent.retryOverride.Lookout = n - 60
					end
					return "Captain needs time (" .. FormatMagnetTime(math.max(0, n)) .. ")", n > 300
				end
				local experiencedCaptain = workspace.NPCs:FindFirstChild("Experienced Captain")
				if experiencedCaptain and HiddenSettle(experiencedCaptain:GetPivot().Position + Vector3.new(0, 1.5, 4), 10) then
					arg:InvokeServer("AdvanceIntroduction")
					HiddenEvent.lookout = nil
					task.wait(1)
				end
				return "Talk to Experienced Captain (" .. (progress.IntroVisits or 0) .. "/3)"
			end,
		}
		tbl9[34] = {
			Island = "Middle Town",
			Name = "X Marks The Spot",
			Run = function(arg)
				local v11 = GetHiddenState("X Marks The Spot", function(arg2, arg3, stage, arg4, arg5, arg6, arg7)
					if arg3 == "State" then
						arg2.stage = stage
						arg2.target = typeof(arg4) == "CFrame" and arg4.Position or nil
						arg2.piece = typeof(arg7) == "CFrame" and arg7.Position or nil
					elseif arg3 == "Setup" or arg3 == "MapDropped" then
						stage = arg3 == "Setup" and stage or arg4
						arg2.pickup = typeof(stage) == "CFrame" and stage.Position or arg2.pickup
					end
				end)
				local flag = not v11.stage
				if not flag then
					flag = tick() - (v11.initialized or 0) > 60
				end
				if flag then
					v11.initialized = tick()
					arg:FireServer("Initialize")
					task.wait(1.5)
					return "Read treasure map state"
				end
				if v11.stage == "Tree" then
					local v12 = FindTaggedPartIn(workspace.Map:FindFirstChild("Town"))
					if v12 then
						HitHiddenPart(v12)
					end
					return "Shake the tree for the map"
				end
				if v11.stage == "Pickup" and v11.pickup then
					if HiddenSettle(v11.pickup + Vector3.new(0, 2, 0), 6) then
						arg:FireServer("PickupMap")
						task.wait(1.5)
					end
					return "Pick up Treasure Map"
				end
				if v11.stage == "Map" and v11.piece then
					if HiddenSettle(v11.piece + Vector3.new(0, 2, 0), 6) then
						arg:FireServer("CollectCheckpoint")
						task.wait(1.5)
					end
					return "Collect broken map piece"
				end
				if v11.stage == "Dig" and v11.target then
					local v12 = FindTaggedPartNear(v11.target, 4)
					if v12 then
						HitHiddenPart(v12)
					else
						HiddenGoTo(v11.target + Vector3.new(0, 3, 5), 6)
					end
					return "Dig at the X"
				end
				if v11.stage == "Chest" then
					local persistentParts = workspace._WorldOrigin:FindFirstChild("PersistentParts")
					persistentParts = persistentParts and persistentParts:FindFirstChild("Buried Treasure")
					local openPrompt = persistentParts and persistentParts:FindFirstChild("OpenPrompt", true)
					if openPrompt and HiddenSettle(openPrompt.Parent.Position + Vector3.new(0, 2, 3), 6) then
						fireproximityprompt(openPrompt)
						task.wait(1.5)
					end
					return "Open Buried Treasure"
				end
				if v11.stage == "Enemies" then
					local v12 = FindHiddenEnemy({ "Desert Skeleton" }, v11.target or localPlayer.Character:GetPivot().Position, 300)
					if v12 then
						KillHiddenEnemy(v12)
					end
					return "Defeat treasure guards"
				end
				return "Waiting for treasure", true
			end,
		}
		tbl9[35] = {
			Island = "Pirate Village",
			Name = "Windmill Maintenance",
			Run = function()
				local windmillRig = workspace.Map.Pirate:FindFirstChild("WindmillRig")
				windmillRig = windmillRig and windmillRig:FindFirstChild("Windmill_rig")
				if not windmillRig then
					return "Waiting for windmill", true
				end
				if not EquipHiddenWeapon("Sword") then
					return "Need a sword to cut the ropes", true
				end
				if not HiddenEvent.windmill then
					HiddenEvent.windmill = { cut = {} }
					HiddenEvent.windmill.connection = ListenHiddenMoment("Windmill Maintenance", function(arg, arg2)
						if arg == "RopeCut" then
							HiddenEvent.windmill.cut[arg2] = true
						end
					end)
				end
				for i_ = 1, 5 do
					local v11 = windmillRig:FindFirstChild("Rope" .. i_ .. "A")
					if v11 and not HiddenEvent.windmill.cut["Rope" .. i_] and v11.Transparency < 1 then
						if localPlayer:DistanceFromCharacter(v11.Position) > 12 then
							HiddenMove(v11.CFrame * CFrame.new(0, 0, 5))
						elseif os.clock() - (HiddenEvent.lastHit or 0) >= 0.6 then
							HiddenEvent.lastHit = os.clock()
							HiddenModules.RegisterAttack:FireServer(0.3)
							HiddenModules.RegisterHit:FireServer(v11)
						end
						return "Cut windmill rope " .. i_ .. "/5"
					end
				end
				return "Waiting for windmill to spin", true
			end,
		}
		tbl9[36] = {
			Island = "Jungle",
			Name = "Zipline Repair",
			Run = function(arg)
				local zipline = HiddenEvent.zipline
				local flag = not zipline
				if not flag then
					local time_ = zipline.time
					flag = tick() - time_ > 30
				end
				if flag then
					local v11 = nil
					v11 = ListenHiddenMoment("Zipline Repair", function(arg2, arg3, arg4, arg5, arg6, arg7, arg8)
						if arg2 == "Setup" and typeof(arg3) == "CFrame" then
							HiddenEvent.zipline = { time = tick(), pickup = arg3.Position, target = arg7, source = arg8 }
							v11:Disconnect()
						end
					end)
					arg:FireServer("Initialize")
					task.wait(2)
					if v11.Connected then
						v11:Disconnect()
					end
					return "Locate grappling hook"
				end
				local character = localPlayer.Character
				local grapplingHook = character:FindFirstChild("Grappling Hook") or localPlayer.Backpack:FindFirstChild("Grappling Hook")
				if not grapplingHook then
					if HiddenSettle(zipline.pickup + Vector3.new(0, 2, 0), 6) then
						arg:FireServer("PickupTool")
						task.wait(1.5)
					end
					return "Pick up grappling hook"
				end
				if HiddenSettle(zipline.source + Vector3.new(0, 4, 0), 6) then
					if grapplingHook.Parent ~= character then
						character.Humanoid:EquipTool(grapplingHook)
						task.wait(0.5)
					end
					local position = character.HumanoidRootPart.Position
					local target = zipline.target
					local v11 = require(ReplicatedStorage.Util.Trajectory).getArcAim(position, target)
					arg:InvokeServer("Throw", "Grappling Hook", v11)
					HiddenEvent.checked = 0
					task.wait(2)
				end
				return "Throw hook to the zipline"
			end,
		}
		tbl9[37] = {
			Island = "Desert",
			Name = "Archaeologist's Tablet",
			Run = function()
				local archaeologistSTablet = workspace:FindFirstChild("Archaeologist's Tablet")
				if not archaeologistSTablet then
					return "Waiting for tablet", true
				end
				for _, child in ipairs(archaeologistSTablet.Pillars:GetChildren()) do
					local attribute = child:GetAttribute("NumHits") or 0
					if attribute < 3 then
						HitHiddenPart(child:FindFirstChild("SandLayer" .. attribute + 1) or child.SandLayer3)
						return "Clear sand " .. child.Name .. " (" .. attribute .. "/3)"
					end
				end
				return "Waiting for completion", true
			end,
		}
		tbl9[38] = {
			Island = "Desert",
			Name = "Rescue Hasan",
			RetryDelay = 600,
			Run = function(arg)
				local hasan = workspace.NPCs:FindFirstChild("Hasan")
				local position = hasan and hasan:GetPivot().Position or Vector3.new(1308, 23, 4492)
				if (arg.Progress or 0) >= 1 then
					hasan = hasan and HiddenSettle(position + Vector3.new(0, 1.5, 4), 10)
					if hasan then
						arg:FireServer("Interact")
						HiddenEvent.checked = 0
						task.wait(1.5)
					end
					return "Talk to Hasan"
				end
				local v11 = FindHiddenEnemy({ "Desert Skeleton" }, Vector3.new(1300, 15, 4460), 250)
				if v11 then
					HiddenEvent.farmHeight = 25
					KillHiddenEnemy(v11)
					HiddenEvent.farmHeight = nil
					HiddenEvent.hasanTries = 0
					HiddenEvent.waveStarted = tick()
					return "Kill Desert Skeleton"
				end
				local rescueHasan = workspace:FindFirstChild("Rescue Hasan")
				rescueHasan = rescueHasan and rescueHasan:FindFirstChild("CutsceneTrigger")
				if not rescueHasan then
					return "Waiting for the pyramid scene", true
				end
				if tick() - (HiddenEvent.hasanHelped or 0) < 90 then
					HiddenEvent.stallGrace = tick() + 20
					return "Waiting for Hasan's skeletons to come out of the coffins"
				end
				local flag = (HiddenEvent.hasanTries or 0) >= 2
				local flag2
				if flag then
					flag2 = (HiddenEvent.hasanTries or 0) < 4
				else
					flag2 = flag
				end
				if flag2 and hasan then
					if HiddenSettle(position + Vector3.new(0, 1.5, 4), 10) then
						arg:FireServer("Interact")
						HiddenEvent.checked = 0
						HiddenEvent.hasanTries = (HiddenEvent.hasanTries or 0) + 1
						task.wait(1.5)
					end
					return "Talk to Hasan to claim the reward"
				end
				if (HiddenEvent.hasanTries or 0) >= 4 then
					HiddenEvent.hasanTries = 0
					HiddenEvent.skipped["Rescue Hasan"] = tick() + 600
					HiddenEvent.waiting["Rescue Hasan"] = "Hasan's intro did not start"
					HiddenEvent.current = nil
					return "Hasan's intro did not start, trying again later", true
				end
				if not HiddenEvent.hasanEntering then
					if not HiddenSettle(rescueHasan.Position + Vector3.new(0, 5, 38), 8) then
						return "Go to the pyramid entrance"
					end
					HiddenRelease()
					StopTweenNow()
					task.wait(1.5)
					HiddenEvent.hasanEntering = tick()
					localPlayer.Character.HumanoidRootPart.CFrame = CFrame.new(rescueHasan.Position + Vector3.new(0, 4, 0))
				end
				HiddenEvent.stallGrace = tick() + 30
				local v12 = RunHiddenDialogue({ "Help Hasan" }, 14)
				HiddenEvent.hasanEntering = nil
				if v12 then
					HiddenEvent.hasanHelped = tick()
					HiddenEvent.hasanTries = 0
					return "Help Hasan"
				end
				HiddenEvent.hasanTries = (HiddenEvent.hasanTries or 0) + 1
				return "Walk into the pyramid again"
			end,
		}
		tbl9[39] = {
			Island = "Desert",
			Name = "Prickly Harvest",
			Requires = "Sea1/Desert/Rescue Hasan",
			RetryDelay = 900,
			Run = function(arg)
				local desertMerchant = workspace.NPCs:FindFirstChild("Desert Merchant")
				local flag = arg:InvokeServer("TurnInReady") == true
				if flag or not HiddenEvent.cactusStarted then
					if desertMerchant and HiddenSettle(desertMerchant:GetPivot().Position + Vector3.new(0, 1.5, 4), 10) then
						local response = arg:InvokeServer("Interact")
						HiddenEvent.cactusStarted = response == "StartQuest" or response == "InProgress"
						if response == "Unavailable" then
							return "Cacti not blooming yet", true
						end
					end
					return flag and "Turn in Cactus Petals" or "Talk to Desert Merchant"
				end
				local huge = math.huge
				local v11 = nil
				for _, child in ipairs(workspace.Map.Desert.Cacti:GetChildren()) do
					local trunk = child:FindFirstChild("Trunk")
					if trunk and trunk:HasTag("M1HitRegistry") then
						local v12 = localPlayer:DistanceFromCharacter(trunk.Position)
						if v12 < huge then
							huge = v12
							v11 = trunk
						end
					end
				end
				if v11 then
					HitHiddenPart(v11)
					return "Harvest cactus"
				end
				return "Waiting for cacti", true
			end,
		}
		HiddenQuests = tbl9
	end
	HiddenAnnouncements = {
		{ "pirate sails", "Battle Plans" },
		{ "drilling", "Magma Ore Extraction" },
		{ "bananas", "Banana Tree" },
		{ "curious smell", "Chef's Kiss" },
		{ "rumbling echoes", "One Last Eruption" },
		{ "dark energy", "Frozen Defense" },
		{ "alarm has sounded", "Fortress Under Fire" },
		{ "bell shimmers", "Echoes Through the Clouds" },
		{ "skyland castle", "Unexpected Guest" },
		{ "sewer", "Sewer Gangs" },
		{ "clouds", "The Clown's Jewels" },
		{ "cell", "Lever Jailbreak" },
		{ "tavern", "Tavern Brawl" },
		{ "snow heavily", "Snowman" },
		{ "stands are filling", "Crowd Favorite" },
		{ "crowd wants a show", "Crowd Favorite" },
		{ "storm brews", "The Tyrant Awakens" },
		{ "invaded skylands", "Unexpected Guest" },
		{ "water is stirring", "Pearl of the Deep" },
		{ "fishman lord has risen", "Pearl of the Deep" },
		{ "junkyard", "Fountain Wire Repair" },
		{ "magnetized", "Fountain Wire Repair" },
		{ "military weaponry", "Fortress Under Fire" },
		{ "loud drilling", "Magma Ore Extraction" },
		{ "overflowing with bananas", "Banana Tree" },
		{ "pirate sails", "Battle Plans" },
		{ "fleet will be", "Battle Plans" },
		{ "lookouts have spotted", "Battle Plans" },
		{ "roar of excitement", "Crowd Favorite" },
		{ "light of a full moon", "Sewer Gangs" },
		{ "secret cloud", "The Clown's Jewels" },
		{ "skylands castle", "Unexpected Guest" },
	}
	HiddenAnnounceDriven = {}
	for _, v6 in ipairs(HiddenAnnouncements) do
		HiddenAnnounceDriven[v6[2]] = true
	end
	HiddenRemoteChecks = {
		["Crowd Favorite"] = function()
			return workspace:FindFirstChild("Ring") ~= nil
		end,
		["Archaeologist's Tablet"] = function()
			return workspace:FindFirstChild("Archaeologist's Tablet") ~= nil
		end,
		["Breaking the Ice"] = function()
			local iceberg = workspace:FindFirstChild("Iceberg")
			return iceberg ~= nil and iceberg:FindFirstChild("IceRock") ~= nil
		end,
		["Rescue Hasan"] = function()
			local rescueHasan = workspace:FindFirstChild("Rescue Hasan")
			return rescueHasan ~= nil and rescueHasan:FindFirstChild("CutsceneTrigger") ~= nil
		end,
		["Battle Plans"] = function()
			local v6 = GetHiddenIsland("Marine Fortress")
			return v6 ~= nil and #ListHiddenRaidShips(v6.World.Position) > 0
		end,
	}
	for _, v6 in ipairs(HiddenQuests) do
		if v6.BossNames and not HiddenRemoteChecks[v6.Name] then
			local bossNames = v6.BossNames
			HiddenRemoteChecks[v6.Name] = function()
				return FindAwakenedBoss(nil, bossNames) ~= nil
			end
		end
	end
	SweepHiddenRemote = function(arg)
		if tick() - (HiddenEvent.remoteSweep or 0) < 5 then
			return
		end
		HiddenEvent.remoteSweep = tick()
		HiddenEvent.remoteSeen = HiddenEvent.remoteSeen or {}
		for _, v6 in ipairs(HiddenQuests) do
			local v7 = HiddenRemoteChecks[v6.Name]
			if v7 and arg["Sea1/" .. v6.Island .. "/" .. v6.Name] ~= true then
				local ok, result = pcall(v7)
				if ok and result then
					if not HiddenEvent.remoteSeen[v6.Name] then
						HiddenEvent.remoteSeen[v6.Name] = true
						HiddenEvent.skipped[v6.Name] = nil
						HiddenEvent.announced = HiddenEvent.announced or {}
						HiddenEvent.announced[v6.Name] = tick()
						HiddenNotify(v6.Name .. " is up (seen from afar), heading there", v6.Name .. "remote", "found")
					end
				else
					HiddenEvent.remoteSeen[v6.Name] = nil
				end
			end
		end
	end
	HiddenPresenceQuests = {
		["Battle Plans"] = "Marine Fortress",
		["Magma Ore Extraction"] = "Magma Village",
		["Crowd Favorite"] = "Colosseum",
		["Unexpected Guest"] = "Sky",
		["The Clown's Jewels"] = "Sky",
		Snowman = "Frozen Village",
		["Prickly Harvest"] = "Desert",
		["The Thieving Monkey"] = "Jungle",
		["Tavern Brawl"] = "Pirate Village",
		["Sewer Gangs"] = "Fountain",
	}
	NearestHiddenSpawn = function(arg)
		local playerSpawns = workspace._WorldOrigin:FindFirstChild("PlayerSpawns")
		local v6, v7, v8 = ipairs(playerSpawns and playerSpawns:GetDescendants() or {})
		local v9 = nil
		local v10 = nil
		for _, v11 in pairs(v6, v7, v8) do
			if v11:IsA("BasePart") then
				local magnitude = (v11.Position - arg).Magnitude
				if not v9 or magnitude < v9 then
					v9 = magnitude
					v10 = v11
				end
			end
		end
		return v10 and v10.Position + Vector3.new(0, 4, 0), v9
	end
	PickHiddenParkSpot = function(arg)
		local tbl9 = {}
		for _, v6 in ipairs(HiddenQuests) do
			local island = HiddenPresenceQuests[v6.Name] and v6.Island
			if island and arg["Sea1/" .. v6.Island .. "/" .. v6.Name] ~= true and (not v6.Requires or arg[v6.Requires] == true) and not table.find(tbl9, island) then
				table.insert(tbl9, island)
			end
		end
		local park = HiddenEvent.park
		local flag
		if park then
			flag = not table.find(tbl9, park.island)
			if not flag then
				local since = park.since
				flag = tick() - since > 900
			end
		else
			flag = park
		end
		if flag then
			local n = (table.find(tbl9, park.island) or 0) % math.max(#tbl9, 1) + 1
			park = tbl9[n] and { island = tbl9[n], since = tick() } or nil
		elseif not park and #tbl9 > 0 then
			park = { island = tbl9[1], since = tick() }
		end
		HiddenEvent.park = park
		if park then
			local v6 = GetHiddenIsland(park.island)
			if v6 then
				local v7, v8 = NearestHiddenSpawn(v6.World.Position)
				if v7 and v8 < 2500 then
					return v7
				end
				return v6.TeleportPoints[1].Position + Vector3.new(0, 4, 0)
			end
		end
		return NearestHiddenSpawn(localPlayer.Character:GetPivot().Position) or Vector3.new(-826, 30, 1613)
	end
	HiddenSkipFile = "Vxeze Hub/hidden_skip.json"
	SaveHiddenSkip = function()
		if type(writefile) ~= "function" then
			return
		end
		local tbl9 = { user = localPlayer.UserId, skips = {} }
		for k, v6 in pairs(HiddenEvent.skipped) do
			if type(k) == "string" and not k:find("^Reward:") and v6 > tick() then
				local floor = math.floor
				tbl9.skips[k] = os.time() + floor(v6 - tick())
			end
		end
		pcall(function()
			writefile(HiddenSkipFile, game:GetService("HttpService"):JSONEncode(tbl9))
		end)
	end
	LoadHiddenSkip = function()
		if HiddenEvent.skipLoaded then
			return
		end
		HiddenEvent.skipLoaded = true
		pcall(function()
			if type(isfile) == "function" and isfile(HiddenSkipFile) then
				local data = game:GetService("HttpService"):JSONDecode(readfile(HiddenSkipFile))
				if data.user == localPlayer.UserId then
					local v6 = pairs
					local skips = data.skips or {}
					for k, skip in pairs(v6(skips)) do
						local n = skip - os.time()
						if n > 0 and not HiddenEvent.skipped[k] then
							HiddenEvent.skipped[k] = tick() + n
						end
					end
				end
			end
		end)
	end
	HiddenRetryDelay = function(arg)
		local retryOverride = HiddenEvent.retryOverride and HiddenEvent.retryOverride[arg.Name]
		if retryOverride then
			HiddenEvent.retryOverride[arg.Name] = nil
			return math.max(retryOverride, 120)
		end
		local retryDelay = arg.RetryDelay or 420
		if HiddenAnnounceDriven[arg.Name] then
			return math.max(retryDelay, 3600)
		end
		return retryDelay
	end
	OnHiddenAnnouncement = function(arg)
		local v6 = string.lower(tostring(arg))
		for _, v7 in ipairs(HiddenAnnouncements) do
			if string.find(v6, v7[1], 1, true) then
				HiddenEvent.announced = HiddenEvent.announced or {}
				HiddenEvent.announced[v7[2]] = tick()
				HiddenEvent.skipped[v7[2]] = nil
			end
		end
	end
	WatchHiddenAnnouncements = function()
		if HiddenEvent.watching then
			return
		end
		HiddenEvent.watching = true
		HiddenEvent.momentEvent = {}
		ReplicatedStorage.Remotes.BonusMomentsRemoteEvent.OnClientEvent:Connect(function(arg)
			HiddenEvent.momentEvent[tostring(arg)] = tick()
		end)
		local notifications = localPlayer.PlayerGui:WaitForChild("Notifications", 10)
		if notifications then
			notifications.DescendantAdded:Connect(function(descendant)
				if descendant:IsA("TextLabel") then
					task.wait(0.1)
					OnHiddenAnnouncement(descendant.Text)
				end
			end)
		end
		pcall(function()
			game:GetService("TextChatService").MessageReceived:Connect(function(arg)
				if not arg.TextSource then
					OnHiddenAnnouncement(arg.Text)
				end
			end)
		end)
	end
	CheckHiddenStall = function()
		local current = HiddenEvent.current
		local humanoidRootPart = localPlayer.Character and localPlayer.Character:FindFirstChild("HumanoidRootPart")
		if not current or not humanoidRootPart then
			HiddenEvent.stall = nil
			return
		end
		local stall = HiddenEvent.stall
		local position = humanoidRootPart.Position
		local parent = not stall or stall.quest ~= current or stall.step ~= HiddenEvent.step or (position - stall.position).Magnitude > 25 or HiddenEvent.fighting and HiddenEvent.fighting.Parent
		if not parent then
			parent = tick() < (HiddenEvent.stallGrace or 0)
		end
		local flag
		if parent then
			flag = parent
		else
			flag = tick() - (HiddenEvent.momentEvent and HiddenEvent.momentEvent[current] or 0) < 20
		end
		local flag2
		if flag then
			flag2 = flag
		else
			flag2 = tick() - (HiddenEvent.announced and HiddenEvent.announced[current] or 0) < 420
		end
		if flag2 then
			HiddenEvent.stall = { quest = current, step = HiddenEvent.step, position = position, time = tick() }
			return
		end
		if os.date("!*t").min < 8 and string.find(tostring(HiddenEvent.step), "awaken", 1, true) then
			return
		end
		local time_ = stall.time
		if tick() - time_ < 60 then
			return
		end
		HiddenEvent.stall = nil
		HiddenEvent.skipped[current] = tick() + 120
		HiddenEvent.current = nil
		HiddenEvent.arrived = nil
		HiddenEvent.islandArrived = nil
		HiddenEvent.waitingSince = nil
		LeaveHiddenCannon()
		pcall(require(ReplicatedStorage.DialogueController).close)
		HiddenNotify(current .. " got stuck on \"" .. tostring(stall.step) .. "\", trying another quest", current .. "stall", "warning")
	end
	AutoHiddenEvent = function()
		WatchHiddenAnnouncements()
		LoadHiddenSkip()
		local v6 = GetHiddenProgress()
		SweepHiddenRemote(v6)
		if ClaimHiddenReward() then
			return
		end
		local v7 = GetHiddenRaidHint()
		local flag = v7.State == "Arming" or v7.State == "Armed" or v7.State == "Triggered"
		if not flag then
			flag = (tonumber(v7.Seconds) or math.huge) < 300
		end
		local flag2 = v7.State ~= "Triggered"
		if flag2 then
			flag2 = (tonumber(v7.Seconds) or 0) > 180
		end
		local tbl9 = {}
		local tbl10 = {}
		local tbl11 = {}
		for k, v8 in pairs(v6) do
			local flag3 = v8 == true and string.match(k, "^Sea1/([^/]+)/")
			if flag3 then
				tbl11[flag3] = (tbl11[flag3] or 0) + 1
			end
		end
		for _, v8 in ipairs(HiddenQuests) do
			local active = GetHiddenMoment(v8.Name)
			local flag3 = v8.Name == "Rescue Hasan" and active
			if flag3 then
				flag3 = tick() - (HiddenEvent.hasanHelped or 0) < 150
			end
			if flag3 then
				tbl10[v8] = -2
				HiddenEvent.skipped[v8.Name] = nil
			else
				local hintIsland = v8.HintIsland
				if hintIsland then
					active = active and active.Active
					if active then
						local name_ = v8.Name
						hintIsland = not GetHiddenBossHour().checked[name_]
					else
						hintIsland = active
					end
					hintIsland = hintIsland or flag and not flag2 and IsHiddenBossHinted(v7, v8.HintIsland, v8.BossNames)
				end
				if hintIsland then
					tbl10[v8] = -1
					HiddenEvent.skipped[v8.Name] = nil
				elseif tick() - ((HiddenEvent.announced or {})[v8.Name] or 0) < 600 then
					tbl10[v8] = -0.5
				elseif v8.Name == HiddenEvent.current then
					tbl10[v8] = 0
				else
					local n = GetHiddenIsland(v8.Island)
					n = n and localPlayer:DistanceFromCharacter(n.World.Position) or 1000000
					if v8.Island == HiddenEvent.currentIsland then
						n = n * (0.0001)
					end
					tbl10[v8] = 1 + math.max(n - (tbl11[v8.Island] or 0) * 4000, 0)
				end
			end
			table.insert(tbl9, v8)
		end
		table.sort(tbl9, function(arg, arg2)
			return tbl10[arg] < tbl10[arg2]
		end)
		HiddenEvent.waiting = HiddenEvent.waiting or {}
		local n = 0
		for _, v8 in ipairs(tbl9) do repeat
			local str2 = "Sea1/" .. v8.Island .. "/" .. v8.Name
			if v6[str2] ~= true then
				n = n + (1)
			end
			local flag3 = v6[str2] ~= true and (not v8.Requires or v6[v8.Requires] == true)
			if flag3 then
				flag3 = tick() >= (HiddenEvent.skipped[v8.Name] or 0)
			end
			if flag3 then
				flag3 = not (tick() < (HiddenEvent.prepUntil or 0) and tbl10[v8] >= 1)
			end
			if flag3 then
				local v9 = GetHiddenMoment(v8.Name)
				local v10 = HiddenRemoteChecks[v8.Name]
				local flag4 = v10 and HiddenPresenceQuests[v8.Name] and not v8.HintIsland and not v9
				if flag4 then
					flag4 = tick() - ((HiddenEvent.announced or {})[v8.Name] or 0) > 900
				end
				if flag4 then
					local flag5 = v8.Name == "Rescue Hasan"
					if flag5 then
						flag5 = tick() - (HiddenEvent.hasanHelped or 0) < 150
					end
					flag4 = not flag5
				end
				local flag5 = true
				local awakenedBossQuests = nil
				if flag4 then
					local ok, result = pcall(v10)
					ok = ok and not result
					awakenedBossQuests = nil
					if ok then
						flag5 = false
						awakenedBossQuests = "not up yet (checked from afar)"
					end
				end
				if flag5 and v8.Precheck and (not v9 or v8.HintIsland and not v9.Active) then
					flag5, awakenedBossQuests = v8.Precheck(v7)
				end
				if not flag5 then
					if HiddenEvent.waiting[v8.Name] ~= awakenedBossQuests then
						if v8.HintIsland then
							HiddenNotify("Awakened boss quests: " .. awakenedBossQuests, "bosshint", "found")
						else
							HiddenNotify(v8.Name .. ": " .. awakenedBossQuests, v8.Name .. awakenedBossQuests)
						end
					end
					HiddenEvent.waiting[v8.Name] = awakenedBossQuests
					HiddenEvent.skipped[v8.Name] = tick() + 30
					break
				end
				if HiddenEvent.current ~= v8.Name then
					HiddenEvent.current = v8.Name
					HiddenEvent.currentIsland = v8.Island
					HiddenEvent.waitingSince = nil
					HiddenEvent.arrived = nil
					HiddenEvent.islandArrived = nil
					HiddenNotify("Start " .. v8.Name .. " (" .. v8.Island .. ")", v8.Name, "start")
				end
				HiddenEvent.idleSince = nil
				local flag6 = not v9
				if flag6 and v8.BossNames then
					for _, child in ipairs(workspace.Enemies:GetChildren()) do
						if child:GetAttribute("BossIndicatorAwakened") and IsHiddenTarget(child) then
							for _, bossName in ipairs(v8.BossNames) do
								if string.find(child.Name, bossName, 1, true) and localPlayer:DistanceFromCharacter(child:GetPivot().Position) < 2500 then
									SetHiddenStep("Defeat the awakened " .. child.Name)
									KillHiddenEnemy(child)
									HiddenEvent.checked = 0
									return
								end
							end
						end
					end
				end
				if flag6 and v8.NoMoment then
					local v11 = v8.NoMoment()
					if v11 then
						SetHiddenStep(v11)
						return
					end
				end
				if flag6 then
					if HiddenGoToIsland(v8.Island) then
						HiddenEvent.islandArrived = HiddenEvent.islandArrived or tick()
						local islandArrived = HiddenEvent.islandArrived
						if tick() - islandArrived > 8 then
							HiddenEvent.islandArrived = nil
							if v8.HintIsland then
								local name_ = v8.Name
								GetHiddenBossHour().checked[name_] = true
							end
							HiddenEvent.skipped[v8.Name] = math.max(HiddenEvent.skipped[v8.Name] or 0, tick() + HiddenRetryDelay(v8))
							SaveHiddenSkip()
							HiddenEvent.waiting[v8.Name] = v8.Name .. " is not happening on " .. v8.Island
							HiddenEvent.current = nil
							HiddenNotify(HiddenEvent.waiting[v8.Name] .. " yet, checking again later", v8.Name .. "notloaded", "warning")
						end
					else
						HiddenEvent.islandArrived = nil
					end
					return
				end
				HiddenEvent.islandArrived = nil
				local v11, v12 = v8.Run(v9)
				SetHiddenStep(v11 or "Working")
				if v12 then
					HiddenEvent.waitingSince = HiddenEvent.waitingSince or tick()
					local announced = HiddenEvent.announced and HiddenEvent.announced[v8.Name]
					local waitingSince = HiddenEvent.waitingSince
					local n3 = tick() - waitingSince
					announced = announced and tick() - announced < 420
					if announced then
						announced = v9 and v9.Active and 420 or 60
					end
					if (announced or 6) < n3 then
						HiddenEvent.waiting[v8.Name] = v11
						HiddenEvent.skipped[v8.Name] = math.max(HiddenEvent.skipped[v8.Name] or 0, tick() + HiddenRetryDelay(v8))
						SaveHiddenSkip()
						HiddenEvent.current = nil
						local name_ = v8.Name
						HiddenNotify(v8.Name .. ": " .. tostring(v11) .. ", switching to another quest", name_ .. tostring(v11), "warning")
					end
				else
					HiddenEvent.waiting[v8.Name] = nil
					HiddenEvent.waitingSince = nil
				end
				return
			end
		 until true end
		HiddenEvent.current = nil
		if n == 0 then
			SetHiddenStep("All 39 secrets are complete")
			SaveSettings("Auto Secret Quest", false)
			if getgenv().ToggleSecretQuest and getgenv().ToggleSecretQuest.SetStage then
				getgenv().ToggleSecretQuest:SetStage(false)
			end
			HiddenNotify("All 39 secret quests are done, turning off", "secretalldone", "success")
			return
		end
		HiddenEvent.idleSince = HiddenEvent.idleSince or tick()
		if tick() - (HiddenEvent.idleNotified or 0) > 300 then
			HiddenEvent.idleNotified = tick()
			HiddenNotify("No secret quest is available right now (" .. n .. " left), checking again soon", "idle", "warning")
		end
		local tbl12 = {}
		for k in pairs(HiddenEvent.waiting) do
			local str2 = nil
			for _, v8 in ipairs(HiddenQuests) do
				if v8.Name == k then
					str2 = "Sea1/" .. v8.Island .. "/" .. v8.Name
				end
			end
			if str2 and v6[str2] ~= true then
				table.insert(tbl12, k)
			end
		end
		local v8 = nil
		for _, v9 in pairs(HiddenEvent.skipped) do
			if v9 > tick() and (not v8 or v9 < v8) then
				v8 = v9
			end
		end
		if PrepareHiddenChef(v6) then
			return
		end
		local min = os.date("!*t").min
		local flag3 = SQSettings["Hidden Hop Dead Hour"] ~= false and min >= 50 and min <= 58
		if flag3 then
			flag3 = tick() - (HiddenEvent.hopAt or 0) > 100
		end
		if flag3 and not IsHiddenHourUseful(v6) then
			HiddenEvent.hopAt = tick()
			if HopHiddenServer() then
				SetHiddenStep("Next awakened boss is not needed here, switching server")
				return
			end
		end
		local park = HiddenEvent.park
		local flag4 = SQSettings["Hidden Hop Dead Hour"] ~= false and park
		local flag5
		if flag4 then
			flag5 = tick() - (HiddenEvent.idleSince or tick()) > 1200
		else
			flag5 = flag4
		end
		flag5 = flag5 and min >= 5 and min < 45
		if flag5 then
			flag5 = tick() - (HiddenEvent.hopAt or 0) > 1200
		end
		if flag5 then
			HiddenEvent.hopAt = tick()
			if HopHiddenServer() then
				SetHiddenStep("Nothing triggered on " .. park.island .. " for 20 min, switching server")
				return
			end
		end
		local farmedIdle = false
		if localPlayer.Character and localPlayer.Character:FindFirstChild("HumanoidRootPart") then
			local okM, mob = pcall(function()
				local best, bd
				for _, e in ipairs(workspace.Enemies:GetChildren()) do
					local eh, er = e:FindFirstChild("Humanoid"), e:FindFirstChild("HumanoidRootPart")
					if eh and er and eh.Health > 0 and not e:GetAttribute("BossIndicatorAwakened")
						and not (IsHiddenTarget and IsHiddenTarget(e)) then
						local d = localPlayer:DistanceFromCharacter(er.Position)
						if not bd or d < bd then best, bd = e, d end
					end
				end
				return best
			end)
			local mhrp = okM and mob and mob:FindFirstChild("HumanoidRootPart")
			local mhum = okM and mob and mob:FindFirstChild("Humanoid")
			if mhrp and mhum and mhum.Health > 0 and localPlayer:DistanceFromCharacter(mhrp.Position) < 1500 then
				HiddenRelease()
				SetHiddenStep("Waiting " .. n .. " quests - farm " .. tostring(mob.Name))
				pcall(CombatController.Attack, {mob.Name}, true, 1500)
				farmedIdle = true
			end
		end
		if farmedIdle then return end
		if localPlayer.Character and localPlayer.Character:FindFirstChild("HumanoidRootPart") then
			local v9 = PickHiddenParkSpot(v6)
			HiddenEvent.idlePark = v9
			if HiddenGoTo(v9, 60) then
				HiddenHold(CFrame.new(v9))
			end
		end
		SetHiddenStep("Waiting " .. n .. " quests" .. (v8 and " (next check in " .. math.ceil(v8 - tick()) .. "s)" or "") .. ": " .. table.concat(tbl12, ", "))
	end
        _G.__SQ_API = {
            HitChargedCloud = HitChargedCloud, GetChargedClouds = GetChargedClouds,
            HiddenRelease = HiddenRelease, GetHiddenMoment = GetHiddenMoment,
            HiddenGoToIsland = HiddenGoToIsland, HitHiddenPart = HitHiddenPart, EquipHiddenWeapon = EquipHiddenWeapon,
            GetHiddenQuests = function() return HiddenQuests end,
        }
    end
    function EnsureSQLoaded()
        if _G.__SQ_LOADED then return true end
        local ok, err = pcall(__LoadSecretQuest)
        if ok then _G.__SQ_LOADED = true else print("[SecretQuest] load lỗi:", err) end
        return ok
    end
    FunctionsHandler.SecretQuest:Register()
    local SQLoaded = false
    FunctionsHandler.SecretQuest:RegisterMethod("Refresh", function()
        if Config.Items.AutoSecretQuest == false then return nil end
        if Storage:Get("SecretQuestDone") then return nil end
        local lv = ScriptStorage.PlayerData.Level or 0
        if lv < (Config.Items.SecretQuestStartLevel or 2800) then return nil end
        if lv >= 3000 then return nil end
        return true
    end)
    FunctionsHandler.SecretQuest:RegisterMethod("Start", function()
        if SeaIndex ~= 1 then
            SetTask('MainTask', 'Secret Quest - Đang về Sea 1')
            SetTask('SubTask', 'TravelMain (script cần chạy lại sau khi teleport)')
            pcall(function() Remotes.CommF_:InvokeServer("TravelMain") end)
            task.wait(10)
            return
        end
        if not SQLoaded then
            SQLoaded = true
            if not EnsureSQLoaded() then SQLoaded = false; task.wait(3); return end
        end
        if not SQSettings["Auto Secret Quest"] then
            SQSettings["Auto Secret Quest"] = true
            pcall(function() Remotes.CommF_:InvokeServer("BuyHaki", "Geppo") end)
            if type(HiddenDialogueLoop) == "function" then task.spawn(HiddenDialogueLoop) end
        end
        local ok, err = pcall(AutoHiddenEvent)
        if not ok then
            HiddenEvent.errors = (HiddenEvent.errors or 0) + 1
            if HiddenEvent.errors % 20 == 1 then print("[SecretQuest]", err) end
            pcall(SetTask, 'SubTask', "Secret Quest lỗi: " .. tostring(err):sub(1, 90))
            task.wait(1)
        end
        pcall(function() if CheckHiddenStall then CheckHiddenStall() end end)
        local anchored = HiddenEvent.anchored
        if anchored and tick() - (HiddenEvent.holdTime or 0) > 0.6 and HiddenRelease then pcall(HiddenRelease) end
        pcall(function() GetHiddenProgress() end)
        SetTask('MainTask', string.format("Secret Quest %d/39", HiddenEvent.done or 0))
        SetTask('SubTask', tostring(HiddenEvent.current and (HiddenEvent.current .. " | ") or "") .. tostring(HiddenEvent.step or ""))
        if HiddenEvent.step == "All 39 secrets are complete" then
            Storage:Set("SecretQuestDone", true)
            pcall(function() Storage:Save() end)
        end
        local s = tostring(HiddenEvent.step or "")
        if s:find("^Waiting") or s:find(" stirs on ") or s == "Idle" then task.wait(0.6) else task.wait(0.15) end
    end)
    local EXP_CODES = {"SUB2GAMERROBOT_EXP1", "Sub2Fer999", "Enyu_is_Pro", "Magicbus", "JCWK", "Starcodeheo",
        "Bluxxy", "Axiore", "kittgaming", "TheGreatAce", "Sub2OfficialNoobie", "Sub2CaptainMaui",
        "StrawHatMaine", "Sub2Daigrock", "Sub2NoobMaster123", "TantaiGaming", "1lostadmin ", "LIGHTNINGABUSE"}
    task.spawn(function()
        while task.wait(5) do
            local ok = pcall(function()
                if _G.Stop then error("stop") end
                if (Config.Items or {}).AutoRedeemExp == false then return end
                if (ScriptStorage.PlayerData.Level or 0) <= 0 then error("chưa load") end
                local rem = game:GetService("ReplicatedStorage"):FindFirstChild("Remotes")
                rem = rem and rem:FindFirstChild("Redeem")
                if not rem then return end
                for _, code in ipairs(EXP_CODES) do
                    local key = "ExpCode_" .. code
                    if not Storage:Get(key) then
                        local okc, res = pcall(function() return rem:InvokeServer(code) end)
                        if okc then
                            Storage:Set(key, true)
                            print("[RedeemExp]", code, tostring(res))
                        end
                        task.wait(1.5)
                    end
                end
                pcall(function() Storage:Save() end)
                _G.__ExpCodesDone = true
            end)
            if ok and (_G.__ExpCodesDone or (Config.Items or {}).AutoRedeemExp == false) then break end
        end
    end)
    while task.wait() do
        if Config.Configuration.HopWhenIdle and LastIdling and os.time() - LastIdling > 300.0 then
            SetTask('MainTask', "Rejoining due idle in 10 min!")
            task.wait(1)
            while task.wait() do game:GetService('TeleportService'):Teleport(game.PlaceId) end
        end
        if not AnimationDelay or os.time() - AnimationDelay > 60 then
            AnimationDelay = os.time()
        end
        if ScriptStorage.PlayerData.Level and ScriptStorage.PlayerData.Level > 0 then
            local J, r = xpcall(RefreshTasksData, debug.traceback)
            if not J then
                print('[ Error ]', r)
                task.wait(1)
            end
        else
            task.wait(1)
            pcall(RefreshPlayerData)
        end
    end
end
hoangtuveu()
