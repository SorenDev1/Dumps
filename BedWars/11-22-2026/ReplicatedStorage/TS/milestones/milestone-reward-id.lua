-- https://lua.expert

local t1 = {}
local self = setmetatable({}, {
    __index = t1
})

self.GoldLuckyCrate = "GoldLuckyCrate"
t1.GoldLuckyCrate = "GoldLuckyCrate"
self.OwlKit = "OwlKit"
t1.OwlKit = "OwlKit"
self.TaliyahKit = "TaliyahKit"
t1.TaliyahKit = "TaliyahKit"
self.FreeKitSlot = "FreeKitSlot"
t1.FreeKitSlot = "FreeKitSlot"
self.ExtraBPDailyMission = "ExtraBPDailyMission"
t1.ExtraBPDailyMission = "ExtraBPDailyMission"
self.DiamondLuckyCrate_0 = "DiamondLuckyCrate_0"
t1.DiamondLuckyCrate_0 = "DiamondLuckyCrate_0"
self.DiamondLuckyCrate_1 = "DiamondLuckyCrate_1"
t1.DiamondLuckyCrate_1 = "DiamondLuckyCrate_1"
self.MythicDaggerLobbyGadget = "MythicDaggerLobbyGadget"
t1.MythicDaggerLobbyGadget = "MythicDaggerLobbyGadget"
self.HeroTitle = "HeroTitle"
t1.HeroTitle = "HeroTitle"
self.InfernalWhisper = "InfernalWhisper"
t1.InfernalWhisper = "InfernalWhisper"
self.AngelWings = "AngelWings"
t1.AngelWings = "AngelWings"
self.AngelWingWinEffect = "AngelWingWinEffect"
t1.AngelWingWinEffect = "AngelWingWinEffect"
self.AngelWingWinEffect2 = "AngelWingWinEffect"
t1.AngelWingWinEffect = "AngelWingWinEffect2"
self.AngelWingWinEffect3 = "AngelWingWinEffect3"
t1.AngelWingWinEffect3 = "AngelWingWinEffect3"
self.CyanAngelWings = "CyanAngelWings"
t1.CyanAngelWings = "CyanAngelWings"

return {
    MilestoneRewardId = self
}
